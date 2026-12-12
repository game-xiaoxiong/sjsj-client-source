package event
{
   public class BigBossEvent extends ParameterEvent
   {
      
      public static const AnimationEnd:String = "AnimationEnd";
      
      public static const BossDead:String = "BossDead";
      
      public static const BossPartDead:String = "BossPartDead";
      
      public function BigBossEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,cancelable);
      }
   }
}

