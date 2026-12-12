package event
{
   import flash.events.Event;
   
   public class MainUseEvent extends Event
   {
      
      public static const OPEN_TO_MAIN:String = "openToMain";
      
      public static const OPEN_TYPE_ADVENTURE:int = 1;
      
      public static const OPEN_TYPE_UNIFY:int = 2;
      
      public static const OPEN_TYPE_QIXI_ANNIMATION:int = 3;
      
      public static const OPEN_TYPE_CLOSE_TASK:int = 4;
      
      public static const OPEN_TYPE_MYCITY:int = 5;
      
      public static const OPEN_HUNTER_ROOM:int = 6;
      
      public static const OPEN_FORBIDDEN_SKILLLIST:int = 7;
      
      public static const SHOW_SOUL_TALK:int = 8;
      
      public static const OPEN_MUDHORSE_EXCHANGE:int = 9;
      
      public static const OPEN_SPEED:int = 10;
      
      public static const OPEN_HELL:int = 11;
      
      public static const OPEN_SOULLIST_SOULFORCE:int = 14;
      
      public static const OPEN_ORBMENT:int = 15;
      
      public static const OPEN_SOULLIST_WEAPONGHOST:int = 12;
      
      public static const OPEN_WEAPONGHOST:int = 13;
      
      public static const OPEN_SOUL_TRAIN:int = 16;
      
      public static const OPEN_MENTAL_METHOD:int = 17;
      
      private var m_parameter:*;
      
      private var m_type:int;
      
      public function MainUseEvent(param1:String, param2:int, param3:* = null, param4:Boolean = false, param5:Boolean = false)
      {
         this.m_parameter = param3;
         this.m_type = param2;
         super(param1,param4,param5);
      }
      
      public function get parameter() : *
      {
         return this.m_parameter;
      }
      
      public function get openType() : int
      {
         return this.m_type;
      }
   }
}

