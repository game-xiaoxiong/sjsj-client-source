package utils.baseAnimation.animationItem
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class AbsAnimationItem extends EventDispatcher implements IAnimation
   {
      
      protected var m_container:DisplayObjectContainer;
      
      private var m_changeCount:int;
      
      private var m_complete:Boolean;
      
      public function AbsAnimationItem(param1:DisplayObjectContainer)
      {
         super();
         this.m_container = param1;
      }
      
      protected function onStop(param1:Event) : void
      {
         this.m_complete = true;
         this.dispatchEvent(new AnimationEvent(AnimationEvent.STOP));
      }
      
      protected function onChange(param1:Event) : void
      {
         ++this.m_changeCount;
         this.dispatchEvent(new AnimationEvent(AnimationEvent.CHANGE,this.m_changeCount));
      }
      
      public function start() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function destroy() : void
      {
         this.m_container = null;
         this.m_complete = true;
      }
   }
}

