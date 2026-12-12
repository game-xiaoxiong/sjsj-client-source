package func.awakeWeaponSystem.ui
{
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class StepGrid extends CommonSubUI
   {
      
      private var m_grid:F_absGrid;
      
      private var m_prop:PropBaseData;
      
      public function StepGrid(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.content.buttonMode = true;
         m_grid.content.addEventListener("click",onGridClick);
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         (m_parentPanel as MaterialInfoPanel).dumpOrPush(m_prop);
      }
      
      public function set prop(param1:PropBaseData) : void
      {
         m_prop = param1;
         m_grid.addOrUpdateIcon(m_prop);
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
   }
}

