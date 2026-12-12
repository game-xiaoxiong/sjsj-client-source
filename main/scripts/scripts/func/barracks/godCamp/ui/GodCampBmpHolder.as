package func.barracks.godCamp.ui
{
   import data.AbsIconData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampIconData;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class GodCampBmpHolder extends CommonSubUI
   {
      
      private var m_absGrid:F_absGrid;
      
      private var m_mcLock:MovieClip;
      
      private var m_data:GodCampIconConfigDataItem;
      
      private var m_iconData:GodCampIconData;
      
      public function GodCampBmpHolder(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_absGrid = new F_absGrid(0,m_content as MovieClip);
         m_mcLock = m_content["fla_mcLock"];
         m_mcLock.visible = false;
         (m_content as MovieClip).buttonMode = true;
         (m_content as MovieClip).addEventListener("click",onMouseClick);
         m_iconData = GodCampControl.getInstance().myGodCampIconData;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         switch(m_iconData.checkCanUse(m_data))
         {
            case 0:
               (m_parentPanel as GodCampIconPanel).iconHolder.setIcon(m_data.iconType,m_data);
               break;
            case 1:
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("该象征未开启，点击[保存]可兑换并拥有");
               (m_parentPanel as GodCampIconPanel).iconHolder.setIcon(m_data.iconType,m_data);
         }
      }
      
      override public function abs_update() : void
      {
         var _loc1_:AbsIconData = null;
         super.abs_update();
         m_mcLock.visible = false;
         var _loc2_:int = GodCampControl.getInstance().myGodCampIconData.selectedIconType;
         var _loc3_:Array = GodCampIconConfigData.getInstance().getIconType(_loc2_);
         m_data = _loc3_[m_cfgIndex - 1];
         if(m_data)
         {
            _loc1_ = new AbsIconData();
            _loc1_.actId = 0;
            _loc1_.icon = m_data.res;
            m_absGrid.addOrUpdateIcon(_loc1_);
            m_absGrid.getGridIcon().showQualityEff = false;
            if(m_iconData.checkCanUse(m_data) != 0)
            {
               m_mcLock.visible = true;
            }
         }
         else
         {
            m_absGrid.removeIcon();
         }
      }
   }
}

