package ui.soul.godSelected
{
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.godSelected.Send;
   import ui.commonComponent.CommonWindow;
   import ui.godSelected.GodSelectedControl;
   import ui.properties.TypeSetting;
   
   public class QiHunSwapTongYongPanel extends CommonWindow
   {
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_txtDesc:TextField;
      
      private var m_srcProp:WeaponGhostData;
      
      private var m_srcIndex:int;
      
      private var m_dstIndex:int;
      
      public function QiHunSwapTongYongPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 320;
         m_mainView.y = 120;
         m_btnSure = m_mainView["fla_btnSure"] as SimpleButton;
         m_btnSure.addEventListener("click",onSure);
         m_btnCancle = m_mainView["fla_btnCancle"] as SimpleButton;
         m_btnCancle.addEventListener("click",onCancle);
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_txtDesc.text = "";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodSelectedWeapon";
         mainViewClass = "SJ_GodSelected_Weapon_ReplaceTongYong";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      public function resetData(param1:int, param2:int, param3:WeaponGhostData) : void
      {
         m_srcIndex = param1;
         m_dstIndex = param2;
         m_srcProp = param3;
         update();
      }
      
      public function update() : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:PropBaseData = SoulModel.getInstance().curShowSoul ? SoulModel.getInstance().curShowSoul.ball : null;
         var _loc1_:String = "";
         if(!m_mainView || !m_srcProp)
         {
            return;
         }
         if(_loc2_)
         {
            _loc1_ = _loc2_.name;
         }
         _loc3_ = "装备通用器魂【" + TypeSetting.getFontColor(m_srcProp.quality) + m_srcProp.name + "Lv";
         _loc4_ = _loc3_ + m_srcProp.level + "</font>】后将变为<font color=\'#FFFF00\'>" + _loc1_ + "</font>的专属器魂，是否确认装备？";
         m_txtDesc.htmlText = _loc4_;
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = SoulModel.getInstance().curShowSoul ? SoulModel.getInstance().curShowSoul.ball : null;
         var _loc3_:Array = _loc2_ && _loc2_.weaponGhost && m_dstIndex < _loc2_.weaponGhost.length ? _loc2_.weaponGhost[m_dstIndex] : null;
         if(_loc3_)
         {
            GodSelectedControl.getInstance().openGoldSelectSoulSwapPanel(m_srcIndex,m_dstIndex);
         }
         else
         {
            Send.requestWeaponGhostEquip(SoulModel.getInstance().curShowSoul.slotId,m_srcIndex,m_dstIndex);
         }
         this.hide();
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
   }
}

