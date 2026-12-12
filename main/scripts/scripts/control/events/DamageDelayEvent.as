package control.events
{
   import flash.events.Event;
   
   public class DamageDelayEvent extends Event
   {
      
      public static var START_HURTSTOP:String = "startHurtStop";
      
      public static var HAS_MISS:String = "HAS_MISS";
      
      public static var COMPLETE:String = "complete";
      
      public static var TIME_OUT:String = "timeOut";
      
      public function DamageDelayEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

