package event
{
   public class ActivityEvent extends ParameterEvent
   {
      
      public static const ActivityPrepare:String = "ActivityPrepare";
      
      public static const ActivityStart:String = "ActivityStart";
      
      public static const ActivityEnd:String = "ActivityEnd";
      
      public function ActivityEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

