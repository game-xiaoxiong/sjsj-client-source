package ui.soul.godSelected
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.godSelected.Send;
   import ui.commonComponent.CommonWindow;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.handbook.DictItem;
   import ui.properties.TypeSetting;
   import ui.shop.ShopControl;
   
   public class QiHunSwapPanel extends CommonWindow implements ITween
   {
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_txtDesc:TextField;
      
      private var m_txtCost:TextField;
      
      private var m_itemList:Vector.<DictItem>;
      
      private var m_srcProp:WeaponGhostData;
      
      private var m_dstInfo:Array = [];
      
      private var m_srcIndex:int;
      
      private var m_dstIndex:int;
      
      private var m_iBuyNum:int;
      
      private const m_ITEMID:int = 12162;
      
      private const m_arrNum:Array = [0,0,1,2,4,8];
      
      private var m_mallData:MallData;
      
      public function QiHunSwapPanel()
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
         m_txtCost = m_mainView["fla_txtCost"];
         m_txtCost.text = "0";
         Global.g_LocalEvents.addEventListener("updatePackNum",updateMoney);
      }
      
      private function updateMoney(param1:LocalEvent) : void
      {
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodSelectedWeapon";
         mainViewClass = "SJ_GodSelected_Weapon_Replace";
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
         var _loc2_:WeaponGhostData = null;
         var _loc5_:WeaponGhostData = null;
         var _loc1_:String = null;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:String = null;
         if(!m_mainView)
         {
            return;
         }
         if(m_srcProp && m_dstInfo && m_dstInfo.length >= 3)
         {
            _loc2_ = createPreviewPropByData(m_srcProp,m_srcProp.level,m_srcIndex);
            _loc5_ = createPreviewProp();
            _loc1_ = "";
            if(_loc5_)
            {
               _loc1_ = "【" + TypeSetting.getFontColor(m_srcProp.quality) + m_srcProp.name + "Lv" + m_srcProp.level + "</font>】";
            }
            _loc3_ = int(GodSelectedControl.getInstance().UnequipItemCost[_loc5_.quality]);
            _loc6_ = int(GameData.g_goodsList.getCountByItemId(12162));
            _loc4_ = "【" + TypeSetting.getFontColor(_loc5_.quality) + _loc5_.name + "Lv" + _loc5_.level + "</font>】";
            _loc4_ = _loc4_ + ("将替换为" + _loc1_);
            _loc4_ = _loc4_ + ("，并消耗<font color=\'#FFFF00\'>" + _loc3_ + "</font>张解魂符");
            m_txtDesc.htmlText = _loc4_;
            if(_loc3_ <= _loc6_)
            {
               m_txtCost.htmlText = _loc3_ + "/<font color=\'#00FF00\'>" + _loc6_ + "</font>";
            }
            else
            {
               m_txtCost.htmlText = _loc3_ + "/<font color=\'#FF0000\'>" + _loc6_ + "</font>";
            }
            m_iBuyNum = _loc3_ - _loc6_;
         }
         m_itemList[1].updateItemData(_loc2_);
         m_itemList[0].updateItemData(_loc5_);
      }
      
      private function createPreviewPropByData(param1:WeaponGhostData, param2:int, param3:int) : WeaponGhostData
      {
         var _loc4_:WeaponGhostData = null;
         if(!param1)
         {
            return null;
         }
         _loc4_ = GameData.g_weaponGhostList.getProp(param1.id);
         if(_loc4_)
         {
            _loc4_.soulId = param1.soulId;
            _loc4_.level = param2;
            _loc4_.index = param3;
         }
         return _loc4_;
      }
      
      private function createPreviewProp() : WeaponGhostData
      {
         var _loc1_:WeaponGhostData = null;
         if(!m_dstInfo || m_dstInfo.length < 3)
         {
            return null;
         }
         _loc1_ = GameData.g_weaponGhostList.getProp(int(m_dstInfo[0]));
         if(_loc1_)
         {
            _loc1_.soulId = int(m_dstInfo[1]);
            _loc1_.level = int(m_dstInfo[2]);
            _loc1_.index = m_dstIndex;
         }
         return _loc1_;
      }
      
      public function resetData(param1:int, param2:int, param3:WeaponGhostData, param4:Array) : void
      {
         m_srcIndex = param1;
         m_dstIndex = param2;
         m_srcProp = param3;
         m_dstInfo = param4;
         this.update();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(m_iBuyNum > 0)
         {
            onBuy(param1);
            return;
         }
         Send.requestWeaponGhostEquip(SoulModel.getInstance().curShowSoul.slotId,m_srcIndex,m_dstIndex);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         m_mallData = MallDataControl.getInstance().getMallDataById(12162);
         if(m_mallData == null)
         {
            return;
         }
         var _loc2_:PropBaseData = m_mallData.prop;
         ShopControl.getInstance().openBuyWindow(_loc2_,2,0,m_mallData,true,-1,m_iBuyNum);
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
   }
}

