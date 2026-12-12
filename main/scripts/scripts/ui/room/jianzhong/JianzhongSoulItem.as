package ui.room.jianzhong
{
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.soul.SoulControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class JianzhongSoulItem extends CommonSubUI
   {
      
      private static const BUFF_ARR:Array = [0,30,50,70,100,130,160,200,230,260,300];
      
      private var m_grid:F_absGrid;
      
      private var m_mcWeaponSoul:MovieClip;
      
      private var m_mcWeaponLevel:MovieClip;
      
      private var m_txtEffect:F_label;
      
      private var m_mcLevelLimit:MovieClip;
      
      public function JianzhongSoulItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_mcWeaponLevel = m_content["fla_mcWeaponLevel"];
         m_mcWeaponSoul = m_content["fla_mcWeaponSoul"];
         m_mcWeaponSoul.buttonMode = true;
         m_mcWeaponSoul.addEventListener("click",onMouseClick);
         m_txtEffect = new F_label(m_content["fla_txtEffect"]);
         m_mcLevelLimit = m_content["fla_mcLevel"];
         m_mcLevelLimit.mouseChildren = false;
         m_mcLevelLimit.mouseEnabled = false;
         m_txtEffect.bold = true;
         m_mcWeaponLevel.stop();
         m_mcWeaponSoul.stop();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         SoulModel.getInstance().curShowSoul = SoulModel.getInstance().getSoul(m_uiIndex);
         SoulControl.getInstance().openPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         var _loc1_:SoulSlotData = null;
         var _loc2_:PropBaseData = null;
         super.abs_update();
         _loc1_ = SoulModel.getInstance().getSoul(m_uiIndex);
         if(_loc1_ && _loc1_.ball)
         {
            m_content.visible = true;
            _loc2_ = _loc1_.ball;
            m_grid.addOrUpdateIcon(_loc2_);
            m_mcWeaponSoul.gotoAndStop(_loc2_.weaponSoulType);
            m_mcWeaponLevel.gotoAndStop(_loc2_.weaponSoulLevel);
            if(_loc2_.soulBallLv < 80)
            {
               m_mcLevelLimit.visible = false;
               m_txtEffect.htmlText = StringUtil.format("<font color=\'#ffff00\'>等级不足</font>");
            }
            else
            {
               m_mcLevelLimit.visible = false;
               m_txtEffect.htmlText = StringUtil.format("<p><font color=\'#ffff00\'>战力提升</font></p><p><font color=\'#ffff00\'>{0}%</font></p>",BUFF_ARR[_loc2_.weaponSoulLevel]);
            }
            if(_loc2_.weaponSoulLevel <= 0)
            {
               m_mcWeaponLevel.gotoAndStop(11);
               m_mcWeaponSoul.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_mcWeaponSoul.filters = null;
            }
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

