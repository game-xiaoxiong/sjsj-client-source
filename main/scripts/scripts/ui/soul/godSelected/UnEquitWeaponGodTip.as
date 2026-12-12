package ui.soul.godSelected
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.godSelected.GodSelectedControl;
   import ui.properties.TypeSetting;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class UnEquitWeaponGodTip extends F_window
   {
      
      private const m_ITEMID:int = 12162;
      
      private const m_arrNum:Array = [0,0,1,2,4,8];
      
      private var m_funCallBack:Function;
      
      private var m_btnSure:F_button;
      
      private var m_btnCancle:F_button;
      
      private var m_txtNum:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_weaponGodId:int;
      
      private var m_weaponGodIndex:int;
      
      private var m_iBuyNum:int;
      
      private var m_mallData:MallData;
      
      public function UnEquitWeaponGodTip()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["GodSelectedWeapon"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_GodSelected_Weapon_Delete") as MovieClip;
         m_mainView.x = 320;
         m_mainView.y = 120;
         initPanel();
         super.createChildren();
         updateData(null);
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData(null);
         addEvent();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeEvent();
      }
      
      private function initPanel() : void
      {
         m_btnSure = new F_button(m_mainView["fla_btnSure"]);
         m_btnCancle = new F_button(m_mainView["fla_btnCancle"]);
         m_txtNum = new F_label(m_mainView["fla_txtNum"]);
         m_txtNum.text = "";
         m_txtDesc = new F_label(m_mainView["fla_txtDesc"]);
         m_txtDesc.text = "";
         var _loc1_:PropBaseData = GameData.g_propList.getProp(12162);
         _loc1_.curHeapNum = 1;
         addEvent();
      }
      
      private function addEvent() : void
      {
         m_btnSure.addEventListener("click",onSure);
         m_btnCancle.addEventListener("click",onCancle);
         Global.g_LocalEvents.addEventListener("updatePackNum",updateData);
      }
      
      private function removeEvent() : void
      {
         m_btnSure.removeEventListener("click",onSure);
         m_btnCancle.removeEventListener("click",onCancle);
         Global.g_LocalEvents.removeEventListener("updatePackNum",updateData);
      }
      
      public function updateData(param1:LocalEvent) : void
      {
         var _loc2_:WeaponGhostData = null;
         var _loc3_:Array = null;
         if(m_txtNum == null)
         {
            return;
         }
         var _loc5_:PropBaseData = SoulModel.getInstance().curShowSoul ? SoulModel.getInstance().curShowSoul.ball : null;
         if(_loc5_ && _loc5_.weaponGhost && m_weaponGodIndex > 0 && m_weaponGodIndex < _loc5_.weaponGhost.length)
         {
            _loc3_ = _loc5_.weaponGhost[m_weaponGodIndex];
         }
         if(_loc3_)
         {
            _loc2_ = GameData.g_weaponGhostList.getProp(_loc3_[0]);
            if(_loc2_)
            {
               _loc2_.soulId = _loc3_[1];
               _loc2_.level = _loc3_[2];
            }
         }
         if(_loc2_ == null)
         {
            _loc2_ = GameData.g_weaponGhostList.getProp(m_weaponGodId);
         }
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = int(GodSelectedControl.getInstance().UnequipItemCost[_loc2_.quality]);
         var _loc6_:int = int(GameData.g_goodsList.getCountByItemId(12162));
         if(_loc4_ <= _loc6_)
         {
            m_txtNum.htmlText = _loc4_ + "/<font color=\'#00FF00\'>" + _loc6_ + "</font>";
         }
         else
         {
            m_txtNum.htmlText = _loc4_ + "/<font color=\'#FF0000\'>" + _loc6_ + "</font>";
         }
         m_txtDesc.htmlText = "卸下器魂【" + TypeSetting.getFontColor(_loc2_.quality) + _loc2_.name + "Lv" + _loc2_.level + "</font>】需要<font color=\'#FFFF00\'>" + _loc4_ + "</font>张解魂符，是否确认卸下？";
         m_iBuyNum = _loc4_ - _loc6_;
      }
      
      public function set funCallBack(param1:Function) : void
      {
         m_funCallBack = param1;
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(m_iBuyNum > 0)
         {
            onBuy(param1);
            return;
         }
         m_funCallBack();
         this.hide();
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function set weaponGodId(param1:int) : void
      {
         m_weaponGodId = param1;
      }
      
      public function set weaponGodIndex(param1:int) : void
      {
         m_weaponGodIndex = param1;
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
   }
}

