package ui.godSelected.panel.exchange
{
   import animation.ITween;
   import control.TweenControl;
   import control.mall.MallData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.qiHunPass.data.QiHunPassSend;
   import ui.commonComponent.CommonWindow;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.handbook.DictItem;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   
   public class QiHunExchangePanel extends CommonWindow implements ITween
   {
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_txtDesc:TextField;
      
      private var m_itemList:Vector.<DictItem>;
      
      private var m_srcIndex:int;
      
      private var m_srcProp:WeaponGhostData;
      
      private var m_exchangeMallData:MallData;
      
      private var m_exchangeProp:PropBaseData;
      
      private var m_exchangeCount:int;
      
      public function QiHunExchangePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:DictItem = null;
         super.abs_initChildrenName();
         m_mainView.x = 320;
         m_mainView.y = 120;
         m_btnSure = m_mainView["fla_btnSure"] as SimpleButton;
         m_btnSure.addEventListener("click",onSure);
         m_btnCancle = m_mainView["fla_btnCancle"] as SimpleButton;
         m_btnCancle.addEventListener("click",onCancle);
         m_itemList = new Vector.<DictItem>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            _loc2_ = new DictItem(m_mainView["fla_mcGrid" + (_loc1_ + 1)]["fla_mcItem"] as MovieClip,1);
            m_itemList.push(_loc2_);
            _loc1_++;
         }
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_txtDesc.text = "";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeaponGhostSearch";
         mainViewClass = "SJ_WeaponGhost_Exchange";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         TweenControl.getInstance().addTween(this);
         update();
      }
      
      override public function hide() : void
      {
         TweenControl.getInstance().removeTween(this);
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:String = null;
         if(!m_mainView)
         {
            return;
         }
         m_exchangeMallData = null;
         m_exchangeProp = null;
         m_exchangeCount = 0;
         if(m_srcProp)
         {
            m_itemList[0].updateItemData(m_srcProp);
            m_exchangeMallData = GodSelectedControl.getInstance().getQiHunExchangeMallData(m_srcProp.soulId);
            resolveExchangeProp();
            m_itemList[1].updatePropData(m_exchangeProp,5,m_exchangeCount);
            _loc1_ = "【" + TypeSetting.getFontColor(m_srcProp.quality) + m_srcProp.name + getSoulSuffix(m_srcProp) + "</font>】";
            if(m_exchangeProp)
            {
               m_txtDesc.htmlText = _loc1_ + "将兑换为【" + TypeSetting.getFontColor(5) + m_exchangeProp.name + "</font>】*" + m_exchangeCount + "，是否确认兑换？";
            }
            else
            {
               m_txtDesc.text = "未找到对应的专属碎片配置";
            }
         }
         else
         {
            m_itemList[0].updateItemData(null);
            m_itemList[1].updatePropData(null);
            m_txtDesc.text = "";
         }
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(!m_srcProp)
         {
            return;
         }
         if(!m_exchangeProp)
         {
            PromptControl.getInstance().autoDestroyText("未找到对应的专属碎片");
            return;
         }
         var _loc2_:int = int(m_srcProp.index);
         if(_loc2_ <= 0)
         {
            _loc2_ = m_srcIndex;
         }
         QiHunPassSend.requestExchange(_loc2_);
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:DictItem in m_itemList)
         {
            _loc2_.grid.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function resetData(param1:int, param2:WeaponGhostData) : void
      {
         m_srcIndex = param1;
         m_srcProp = param2;
         update();
      }
      
      private function resolveExchangeProp() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         if(!m_exchangeMallData || !(m_exchangeMallData.prop is PropFitData))
         {
            return;
         }
         _loc2_ = PropFitData(m_exchangeMallData.prop).descString;
         if(!_loc2_ || _loc2_.length == 0)
         {
            return;
         }
         _loc1_ = String(_loc2_[0]).split(",");
         if(!_loc1_ || _loc1_.length == 0)
         {
            return;
         }
         m_exchangeProp = GameData.g_propList.getProp(int(_loc1_[0]));
         m_exchangeCount = m_srcProp ? m_srcProp.level * 90 : 0;
      }
      
      private function getSoulSuffix(param1:WeaponGhostData) : String
      {
         var _loc2_:String = null;
         var _loc3_:PropBaseData = null;
         if(!param1)
         {
            return "";
         }
         if(param1.soulId == 0)
         {
            return "·通用";
         }
         _loc3_ = GameData.g_propList.getProp(param1.soulId);
         if(!_loc3_)
         {
            return "";
         }
         _loc2_ = _loc3_.name ? _loc3_.name : "";
         if(_loc2_.length >= 2)
         {
            _loc2_ = _loc2_.substr(0,_loc2_.length - 2);
         }
         if(!_loc2_)
         {
            return "";
         }
         return "·" + _loc2_;
      }
   }
}

