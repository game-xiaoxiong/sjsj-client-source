package utils.baseAnimation.event
{
   import flash.events.Event;
   
   public class FlowEvent extends Event
   {
      
      public static const COMPLETE:String = "COMPLETE";
      
      public function FlowEvent(param1:String)
      {
         super(param1);
      }
   }
}

