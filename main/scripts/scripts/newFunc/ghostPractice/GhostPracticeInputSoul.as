package newFunc.ghostPractice
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class GhostPracticeInputSoul extends UIComponent
   {
      
      private const ITEM_NUM:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_btnSelect:F_button;
      
      private var m_txtSoulDesc:F_label;
      
      private var m_txtTips:F_label;
      
      private var m_soulId:int;
      
      private var m_prop:PropBaseData;
      
      private var m_mcAlert:MovieClip;
      
      private var m_btnSure:F_button;
      
      private var m_grid:F_absGrid;
      
      private var m_type:int;
      
      private var m_quality:int;
      
      public function GhostPracticeInputSoul()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_GhostPractice_SoulInput") as MovieClip;
         this.addElementAt(m_content,0);
         this.m_content.x = 230;
         m_txtTips = new F_label(m_content["fla_txtTips"] as TextField);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onClose);
         m_btnSelect = new F_button(m_content["fla_btnSelectSoul"] as SimpleButton);
         m_btnSelect.addEventListener("click",onSelect);
         m_btnSure = new F_button(m_content["fla_btnActive"] as SimpleButton);
         m_btnSure.addEventListener("click",onActiveSure);
         m_grid = new F_absGrid(1,m_content["fla_mcSoulItem"]);
      }
      
      private function onActiveSure(param1:MouseEvent) : void
      {
         if(!this.m_prop)
         {
            PromptControl.getInstance().autoDestroyText("请先选择武魂");
            return;
         }
         doActive();
      }
      
      private function doActive() : void
      {
         GhostPracticeSend.sendSoulSelect(this.m_type,this.m_prop.index);
      }
      
      private function onActiveCancel(param1:MouseEvent) : void
      {
         this.m_mcAlert.visible = false;
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.m_prop = null;
         this.hide();
      }
      
      private function onCloseAlert(param1:MouseEvent) : void
      {
         this.m_mcAlert.visible = false;
      }
      
      private function checkSoulIsWar(param1:PropBaseData) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:SoulSlotData = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
            if(_loc3_ && _loc3_.ball)
            {
               if(_loc3_.ball.specId == param1.specId)
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc3_:Array = GameData.g_goodsList.getAllItemsByItemId(m_soulId);
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_)
            {
               if(_loc4_.quality == m_quality && !checkSoulIsWar(_loc4_))
               {
                  _loc2_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         if(this.m_prop)
         {
            ChooseSoulPanel.getInstance().resetData(_loc2_,m_prop.specId);
         }
         else
         {
            ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         }
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         m_prop = param1;
         if(param1)
         {
            m_grid.addOrUpdateIcon(m_prop);
         }
         ChooseSoulPanel.getInstance().hide();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      private function updateSoul(param1:int, param2:int) : void
      {
         var _loc4_:SoulSlotXmlData = null;
         var _loc6_:String = null;
         var _loc3_:String = null;
         m_quality = 3;
         m_soulId = param1;
         m_type = param2;
         this.m_grid.addOrUpdateIcon(null);
         var _loc5_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc5_)
         {
            if(param2 == 1)
            {
               _loc6_ = "执念";
               _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(param1);
               if(_loc4_.isGhost == 1)
               {
                  _loc6_ = "机缘";
               }
               this.m_txtTips.htmlText = "1、选择<font color=\'#00AAFF\'>【" + _loc5_.name + "】</font>放入" + _loc6_ + "槽；" + "\n2、放入后该<font color=\'#00AAFF\'>" + _loc5_.name + "</font>" + "将被锁定，不能出战使用；";
            }
            else
            {
               _loc3_ = "蜕变";
               _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(GhostPracticeControl.getInstance().ghostSoulId);
               if(_loc4_.isGhost == 1)
               {
                  _loc3_ = "顿悟";
               }
               m_quality = 4;
               this.m_txtTips.htmlText = "1、选择<font color=\'#CC00FF\'>【极" + _loc5_.name + "】</font>放入极武魂槽，该武魂将会被锁定；" + "\n2、开启" + _loc3_ + "后该<font color=\'#CC00FF\'>极" + _loc5_.name + "</font>" + "将被消耗；\n3、确认武魂的星魂石是否已经全部卸下；\n4、神器、封印珠将返还到背包中，器灵，\n铭文，魂解将被销毁;";
            }
         }
      }
      
      public function updatePanel(param1:int, param2:int) : void
      {
         updateSoul(param1,param2);
      }
   }
}

