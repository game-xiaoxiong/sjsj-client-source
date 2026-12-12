package utils.baseAnimation.event
{
   import flash.events.Event;
   
   public class AnimationEvent extends Event
   {
      
      public static const STOP:String = "STOP";
      
      public static const CHANGE:String = "CHANGE";
      
      public static const START:String = "START";
      
      private var m_changeCount:int;
      
      public function AnimationEvent(param1:String, param2:int = 0)
      {
         this.m_changeCount = param2;
         super(param1,false,false);
      }
      
      public function get changeCount() : int
      {
         return this.m_changeCount;
      }
   }
}

