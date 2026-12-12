package uiComponent.text
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   
   public class F_textTimer extends F_label
   {
      
      private var m_timer:Timer;
      
      private var m_count:int;
      
      public function F_textTimer(param1:TextField)
      {
         super(param1);
      }
      
      override protected function initText() : void
      {
         super.initText();
         m_text.text = "";
         this.m_timer = new Timer(1000,10);
         this.m_timer.addEventListener(TimerEvent.TIMER,this.updateText);
         this.m_timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerOut);
      }
      
      public function start(param1:int) : void
      {
         this.m_timer.reset();
         this.m_count = param1;
         this.m_timer.repeatCount = param1;
         this.m_timer.start();
         this.updateText();
      }
      
      public function stop() : void
      {
         this.m_timer.stop();
      }
      
      private function updateText(param1:Event = null) : void
      {
         m_text.text = (this.m_count - this.m_timer.currentCount).toString();
      }
      
      private function onTimerOut(param1:Event = null) : void
      {
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

