package event
{
   public class RewardEvent extends ParameterEvent
   {
      
      public static var openRewardBox:String = "openRewardBox";
      
      public function RewardEvent(param1:String, param2:* = null, param3:Boolean = true, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

