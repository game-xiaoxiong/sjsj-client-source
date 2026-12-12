package func.horoscope
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   
   public class horoscopeCardItem extends F_displayPlugin
   {
      
      private var m_status:int;
      
      private var m_mcTurnOn:MovieClip;
      
      private var m_mcTurnOff:MovieClip;
      
      private var m_mcBackOn:MovieClip;
      
      private var m_mcBackOff:MovieClip;
      
      private var m_content:MovieClip;
      
      public function horoscopeCardItem(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcTurnOn = m_displayObject["fla_mcTurnOn"] as MovieClip;
         m_mcBackOn = m_mcTurnOn["fla_mcBack"];
         m_mcTurnOff = m_displayObject["fla_mcTurnOff"] as MovieClip;
         m_mcBackOff = m_mcTurnOn["fla_mcBack"];
         (m_mcTurnOn["fla_mcHolder"] as MovieClip).stop();
         (m_mcTurnOff["fla_mcHolder"] as MovieClip).stop();
         m_mcTurnOn.visible = false;
         m_mcTurnOff.visible = false;
         m_mcTurnOn.stop();
         m_mcTurnOff.stop();
         m_mcTurnOn.addEventListener("complete",onComplete);
         m_mcTurnOff.addEventListener("complete",onComplete);
         m_content.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         HoroscopeControl.getInstance().closeCard();
      }
      
      private function onComplete(param1:Event) : void
      {
      }
      
      public function flipUp() : void
      {
         if(m_status == 1)
         {
            m_status = 0;
            m_mcTurnOff.visible = false;
            m_mcTurnOn.visible = true;
            this.AnimationStart();
         }
      }
      
      private function AnimationStart() : void
      {
         m_mcBackOn.visible = true;
         (m_mcTurnOn["fla_mcHolder"] as MovieClip).visible = false;
         m_mcTurnOn.addEventListener("enterFrame",onEnterFrame);
         m_mcTurnOn.gotoAndPlay(1);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(m_mcTurnOn.currentFrame == 6)
         {
            m_mcBackOn.visible = false;
            (m_mcTurnOn["fla_mcHolder"] as MovieClip).visible = true;
         }
         if(m_mcTurnOn.currentFrame == m_mcTurnOn.totalFrames)
         {
            m_mcTurnOn.gotoAndStop(m_mcTurnOn.totalFrames);
            m_mcTurnOn.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      public function set cardValue(param1:int) : void
      {
         (m_mcTurnOn["fla_mcHolder"] as MovieClip).gotoAndStop(param1);
         (m_mcTurnOff["fla_mcHolder"] as MovieClip).gotoAndStop(param1);
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
      }
   }
}

