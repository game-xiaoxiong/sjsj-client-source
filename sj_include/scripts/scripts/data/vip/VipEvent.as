package data.vip
{
   import event.ParameterEvent;
   
   public class VipEvent extends ParameterEvent
   {
      
      public static const DaysUpdate:String = "DaysUpdate";
      
      public static const BroodingUpdate:String = "BroodingUpdate";
      
      public static const HasBrooding:String = "HasBrooding";
      
      public static const StatusUpdate:String = "StatusUpdate";
      
      public static const PowerUpdate:String = "PowerUpdate";
      
      public static const LevelUpdate:String = "LevelUpdate";
      
      public static const TO_BECOME_GP_EVENT:String = "TO_BECOME_GP_EVENT";
      
      public static const TO_QUICK_LEVEL_UP:String = "TO_QUICK_LEVEL_UP";
      
      public static const TO_SHOW_MY_RIGHT:String = "TO_SHOW_MY_RIGHT";
      
      public static const CLOSE_QUICK_PAY_PANEL:String = "CLOSE_QUICK_PAY_PANEL";
      
      public static const CLOSE_QUICK_LEVEL_UP_PANEL:String = "CLOSE_QUICK_LEVEL_UP_PANEL";
      
      public static const CLICK_GP_TALK:String = "CLICK_GP_TALK";
      
      public static const CLICK_BUY:String = "CLICK_BUY";
      
      public static const GET_WEEK_REWARD:String = "GET_WEEK_REWARD";
      
      public static const GET_DAY_REWARD:String = "GET_DAY_REWARD";
      
      public function VipEvent(param1:String, param2:* = null)
      {
         super(param1,param2);
      }
   }
}

