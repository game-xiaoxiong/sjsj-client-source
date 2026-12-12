package ui.newGuide
{
   import cfg.Global;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class OneGuideMc
   {
      
      private var m_content:MovieClip;
      
      private var m_mcCatGuide:MovieClip;
      
      private var m_textGuideText:F_label;
      
      private var m_textGuideHint:F_label;
      
      private var m_mcInnerFrame:MovieClip;
      
      private var m_btnCloseGuide:F_button;
      
      private var m_id:int;
      
      public function OneGuideMc(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcCatGuide = m_content["fla_mcCatGuide"] as MovieClip;
         m_textGuideText = new F_label(m_content["fla_textGuideText"] as TextField);
         m_textGuideHint = new F_label(m_content["fla_textGuideHint"] as TextField);
         m_mcInnerFrame = m_content["fla_mcInnerFrame"] as MovieClip;
         m_btnCloseGuide = new F_button(m_content["fla_btnCloseGuide"]);
         m_content.visible = false;
         m_content.gotoAndStop(1);
         m_btnCloseGuide.addEventListener("click",onClose);
      }
      
      public function get content() : MovieClip
      {
         return this.m_content;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function showGuide(param1:int) : void
      {
         if(param1 <= 0)
         {
            m_content.gotoAndStop(1);
            m_content.visible = false;
         }
         else
         {
            this.m_content.gotoAndStop(param1);
            m_content.visible = true;
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_MC_CLOSE",m_id));
      }
   }
}

