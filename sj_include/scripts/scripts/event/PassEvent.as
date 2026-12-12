package event
{
   import flash.events.Event;
   
   public class PassEvent extends ParameterEvent
   {
      
      public static const Pass_Loading_Prepare:String = "Pass_Loading_Prepare";
      
      public static const Pass_Loading_Failure:String = "Pass_Loading_Failure";
      
      public static const Pass_Loading_AllCompleted:String = "Pass_Loading_AllCompleted";
      
      public function PassEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function clone() : Event
      {
         return new PassEvent(type);
      }
   }
}

