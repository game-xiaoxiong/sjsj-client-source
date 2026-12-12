package control.events
{
   import flash.events.Event;
   
   public class SkillEvent extends Event
   {
      
      public static const START_HITTEST:String = "startHistest";
      
      public function SkillEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

