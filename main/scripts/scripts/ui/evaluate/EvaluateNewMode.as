package ui.evaluate
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class EvaluateNewMode extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAllHolder:MovieClip;
      
      private var m_mcNew:MovieClip;
      
      private var m_textModeDiscribe:F_label;
      
      public function EvaluateNewMode()
      {
         super();
         initName();
         this.m_content.x = -123;
         this.m_content.y = -105;
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_EvaluateModeOpen") as MovieClip;
         m_mcAllHolder = m_content["fla_mcAllHolder"] as MovieClip;
         m_textModeDiscribe = new F_label(m_content["fla_mcAllHolder"]["fla_textModeDiscribe"] as TextField);
         m_mcNew = m_content["fla_mcAllHolder"]["fla_mcNew"] as MovieClip;
         m_mcNew.stop();
      }
      
      public function toEnd() : void
      {
         this.getData();
         this.m_content.gotoAndStop(this.m_content.totalFrames - 1);
         m_mcNew.play();
      }
      
      public function toBegin() : void
      {
         this.m_content.gotoAndStop(1);
         m_mcNew.stop();
      }
      
      private function getData() : void
      {
         this.m_textModeDiscribe.htmlText = EvaluateControl.getInstance().data.modeDescribe;
      }
      
      public function playValue() : void
      {
         this.getData();
         this.m_content.gotoAndPlay(1);
         m_mcNew.play();
         this.m_content.addEventListener("STOP",onStop);
      }
      
      private function onStop(param1:Event) : void
      {
         this.dispatchEvent(new Event("complete"));
         this.m_content.removeEventListener("STOP",onStop);
      }
   }
}

