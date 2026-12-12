package ui.mainUI
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.window.F_window;
   
   public class SOTipsWnd extends F_window
   {
      
      public function SOTipsWnd()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         layer = 10;
         m_resourceList = ["SharedObject_Tips"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SharedObject_Tips") as MovieClip;
         super.createChildren();
         m_mainView.addEventListener("click",onMouseClicked);
      }
      
      private function onMouseClicked(param1:MouseEvent) : void
      {
         MainUIContorl.getInstance().closeSOTipPanel();
      }
   }
}

