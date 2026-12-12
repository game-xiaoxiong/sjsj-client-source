package ui.preventIndulge
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class PanelInformation extends F_window
   {
      
      private var m_btnConfirm:F_button;
      
      public function PanelInformation()
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_preventIndulge_Describe") as MovieClip;
         super();
         this.hasMask = true;
         initName();
         this.m_btnConfirm.addEventListener("click",onClose);
         this.layer = 9;
      }
      
      private function initName() : void
      {
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.m_mainView.width;
         measuredHeight = this.m_mainView.height;
      }
      
      public function setToDefaultPosition() : void
      {
         this.x = 400;
         this.y = 100;
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().closeInformationPanel();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.onClose(null);
      }
   }
}

