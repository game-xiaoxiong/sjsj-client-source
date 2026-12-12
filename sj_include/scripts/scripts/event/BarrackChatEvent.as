package event
{
   import data.friendData.ReceiveChatMsgData;
   import flash.events.Event;
   
   public class BarrackChatEvent extends Event
   {
      
      public static const RECV_MSG:String = "BarrackChatEvent_RECV_MSG";
      
      private var m_receiveChatMsg:ReceiveChatMsgData;
      
      public function BarrackChatEvent(param1:String, param2:ReceiveChatMsgData, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.m_receiveChatMsg = param2;
      }
      
      public function get receiveChatMsg() : ReceiveChatMsgData
      {
         return this.m_receiveChatMsg;
      }
   }
}

