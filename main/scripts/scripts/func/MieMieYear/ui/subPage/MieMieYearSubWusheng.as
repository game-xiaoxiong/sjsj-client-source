package func.MieMieYear.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class MieMieYearSubWusheng extends CommonSubUI
   {
      
      private var m_btn:SimpleButton;
      
      public function MieMieYearSubWusheng(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btn = m_content["fla_btn1"];
         m_btn.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         MieMieYearControl.getInstance().openPanel(1,{"PARAM_SHOW_INDEX":4});
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "MieMieYearSub_1";
         m_className = "MieMieYearSub_1_Mc";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

