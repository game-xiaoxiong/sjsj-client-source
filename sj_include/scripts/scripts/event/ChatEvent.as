package event
{
   import flash.events.Event;
   
   public class ChatEvent extends ParameterEvent
   {
      
      public static const M_MSG:String = "chatEvent";
      
      public static const CHAT_FACE:String = "chat_face";
      
      public static const CHAT_NAME:String = "chat_name";
      
      public static const CHAT_ID:String = "chat_id";
      
      public function ChatEvent(param1:String, param2:* = null, param3:Boolean = true, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function clone() : Event
      {
         return new ChatEvent(M_MSG,this.Parameter);
      }
   }
}

