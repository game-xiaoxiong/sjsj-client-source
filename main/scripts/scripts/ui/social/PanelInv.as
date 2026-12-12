package ui.social
{
   import cfg.Global;
   import control.ui.SocialControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.system.System;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class PanelInv extends F_window
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_frame:MovieClip;
      
      private var m_close:F_button;
      
      private var m_text:F_label;
      
      private var m_add:F_button;
      
      public function PanelInv()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Inv") as MovieClip;
         }
         m_add = new F_button(m_mainView["fla_btnCopy"]);
         m_close = new F_button(m_mainView["fla_btnClose"]);
         m_text = new F_label(m_mainView["fla_textName"]);
         addElement(m_mainView);
      }
      
      public function openInit() : void
      {
         initListerner();
      }
      
      private function onNex(param1:MouseEvent) : void
      {
         System.setClipboard(m_text.text);
         PromptControl.getInstance().autoDestroyText("复制成功！");
      }
      
      private function onPre(param1:MouseEvent) : void
      {
      }
      
      private function initListerner() : void
      {
         m_close.addDisObjectEventListener("click",onClose);
         m_add.addDisObjectEventListener("click",onNex);
      }
      
      public function onClose(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openOrCloseInvPandel(0);
      }
      
      private function removeListerner() : void
      {
         m_add.removeDisObjectEventListener("click",onNex);
         m_close.removeDisObjectEventListener("click",onClose);
      }
      
      override protected function createChildren() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Inv") as MovieClip;
         }
         super.createChildren();
      }
      
      override protected function measure() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Inv") as MovieClip;
         }
         super.measure();
         measuredHeight = m_mainView.height;
         measuredWidth = m_mainView.width;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

