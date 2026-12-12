package func.yecha.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.yecha.YechaControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class YechaCityPoint extends CommonSubUI
   {
      
      private var m_btn:SimpleButton;
      
      public function YechaCityPoint(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btn = m_content["fla_btn"];
         m_btn.scaleX = 0.8;
         m_btn.scaleY = 0.8;
         m_btn.addEventListener("click",onMouseClick);
         pushMovingObject(m_btn);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         YechaControl.getInstance().doWhenFuncClick(m_uiIndex);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

