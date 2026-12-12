package ui.preventIndulge
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class PanelNotRegister extends F_window
   {
      
      private var m_btnClose:F_button;
      
      private var m_btnRegister:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_btnDescribe:F_button;
      
      public function PanelNotRegister()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_preventIndulge_Hint") as MovieClip;
         super();
         this.hasMask = true;
         this.layer = 9;
         m_btnRegister = new F_button(m_mainView["fla_btnRegister"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         m_btnDescribe = new F_button(m_mainView["fla_btnDescribe"] as SimpleButton);
         m_btnDescribe.addEventListener("click",this.onOpenInformation);
         m_btnCancel.addEventListener("click",this.onClose);
         m_btnRegister.addEventListener("click",this.onOpenRegisterPanel);
      }
      
      private function initName() : void
      {
         m_btnRegister = new F_button(m_mainView["fla_btnRegister"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         m_btnDescribe = new F_button(m_mainView["fla_btnDescribe"] as SimpleButton);
         this.setToDefaultPosition();
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.m_mainView.width;
         measuredHeight = this.m_mainView.height;
      }
      
      public function setToDefaultPosition() : void
      {
         this.x = 400;
         this.y = 150;
      }
      
      private function onOpenInformation(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().openInformationPanel();
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().closeNotRegisterPanel();
      }
      
      private function onOpenRegisterPanel(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().openRegisterPanel();
         PreventIndulgeControl.getInstance().closeNotRegisterPanel();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.onClose(null);
      }
   }
}

