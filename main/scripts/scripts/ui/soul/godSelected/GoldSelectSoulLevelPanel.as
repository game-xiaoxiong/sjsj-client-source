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
   
   public class GoldSelectSoulLevelPanel extends CommonWindow implements ITween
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
      
      private var m_mergeSoulSlotId:int = -1;
      
      private const m_ITEMID:int = 12162;
      
      private const m_arrNum:Array = [0,0,1,2,4,8];
      
      private var _isNum:Boolean;
      
      public function GoldSelectSoulLevelPanel()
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
         while(_loc1_ < 3)
         {
            _loc2_ = new DictItem(m_mainView["fla_mcGrid" + (_loc1_ + 1)]["fla_mcItem"] as MovieClip,1);
            m_itemList.push(_loc2_);
            _loc1_++;
         }
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_txtDesc.text = "";
         m_txtCost = m_mainView["fla_txtCost"];
         m_txtCost.text = "0";
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodSelectedWeapon";
         mainViewClass = "SJ_GodSelected_Weapon_Up";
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
         var _loc4_:WeaponGhostData = null;
         var _loc5_:WeaponGhostData = null;
         var _loc7_:WeaponGhostData = null;
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc6_:String = null;
         if(!m_mainView)
         {
            return;
         }
         if(m_srcProp && m_dstInfo && m_dstInfo.length >= 3)
         {
            _loc8_ = GodSelectedControl.getInstance().m_sand;
            _loc4_ = createPreviewPropByData(m_srcProp,m_srcProp.level,m_srcIndex);
            _loc5_ = createPreviewProp(int(m_dstInfo[2]));
            _loc1_ = m_srcProp.level + int(m_dstInfo[2]);
            _loc1_ = int(_loc1_ > 10 ? 10 : _loc1_);
            _loc7_ = createPreviewProp(_loc1_);
            _loc3_ = GodSelectedControl.getInstance().getLevelUpPowerByIdAndQuq(_loc1_,_loc7_.quality);
            m_txtCost.text = _loc3_ + "/" + _loc8_;
            if(m_srcProp.level < 10 && int(m_dstInfo[2]) < 10)
            {
               _loc2_ = "【" + TypeSetting.getFontColor(m_srcProp.quality) + m_srcProp.name + "Lv";
               _loc6_ = _loc2_ + int(m_dstInfo[2]) + getSoulSuffix(_loc5_) + "</font>】";
               _loc6_ = _loc6_ + ("将吸收" + _loc2_ + m_srcProp.level + getSoulSuffix(_loc4_) + "</font>】");
               _loc6_ = _loc6_ + ("，升级为" + _loc2_ + _loc1_ + getSoulSuffix(_loc7_) + "</font>】");
               m_txtDesc.htmlText = _loc6_;
            }
            _isNum = _loc3_ <= _loc8_;
         }
         m_itemList[0].updateItemData(_loc4_);
         m_itemList[1].updateItemData(_loc5_);
         m_itemList[2].updateItemData(_loc7_);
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
      
      private function createPreviewProp(param1:int) : WeaponGhostData
      {
         var _loc2_:WeaponGhostData = null;
         if(!m_dstInfo || m_dstInfo.length < 3)
         {
            return null;
         }
         _loc2_ = GameData.g_weaponGhostList.getProp(int(m_dstInfo[0]));
         if(_loc2_)
         {
            _loc2_.soulId = int(m_dstInfo[1]);
            _loc2_.level = param1;
            _loc2_.index = m_dstIndex;
         }
         return _loc2_;
      }
      
      private function getSoulSuffix(param1:WeaponGhostData) : String
      {
         var _loc2_:String = null;
         if(!param1)
         {
            return "";
         }
         if(param1.soulId == 0)
         {
            return "·通用";
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1.soulId);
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
      
      public function resetData(param1:int, param2:int, param3:WeaponGhostData, param4:Array, param5:int = -1) : void
      {
         m_srcIndex = param1;
         m_dstIndex = param2;
         m_srcProp = param3;
         m_dstInfo = param4;
         m_mergeSoulSlotId = param5;
         this.update();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         var _loc4_:PropBaseData = null;
         if(_isNum == false)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataByPropId(100007);
            if(_loc2_)
            {
               _loc4_ = GameData.g_propList.getProp(_loc2_.prop.itemId);
               ShopControl.getInstance().openBuyWindow(_loc4_,2,0,_loc2_,true);
            }
            return;
         }
         var _loc3_:int = m_mergeSoulSlotId >= 0 ? m_mergeSoulSlotId : int(SoulModel.getInstance().curShowSoul.slotId);
         Send.requestWeaponGhostMerge(m_srcIndex,_loc3_,m_dstIndex);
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

