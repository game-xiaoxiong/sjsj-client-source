package ui.newTower.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class FloorFlagUI extends CommonSubUI
   {
      
      private var m_mcBigFloor:MovieClip;
      
      private var m_txtSubFloor:F_label;
      
      public function FloorFlagUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_mcBigFloor = m_content["fla_mcBigFloor"];
         m_txtSubFloor = new F_label(m_content["fla_txtSubFloor"]);
         m_txtSubFloor.bold = true;
      }
      
      public function update(param1:int) : void
      {
         var _loc3_:int = (param1 - 1) / 10 + 1;
         var _loc2_:int = (param1 - 1) % 10 + 1;
         m_mcBigFloor.gotoAndStop(_loc3_);
         m_txtSubFloor.text = _loc2_.toString();
      }
   }
}

