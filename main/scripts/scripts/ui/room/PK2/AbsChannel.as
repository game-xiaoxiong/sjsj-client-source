package ui.room.PK2
{
   import flash.events.EventDispatcher;
   
   public class AbsChannel extends EventDispatcher implements IChannel
   {
      
      private static const STATE_CLOSE:int = 0;
      
      private static const STATE_OPEN:int = 1;
      
      protected var m_channel:int;
      
      private var m_curState:int = -1;
      
      public function AbsChannel()
      {
         super();
      }
      
      public function get myChannel() : int
      {
         return m_channel;
      }
      
      public function set myChannel(param1:int) : void
      {
         m_channel = param1;
      }
      
      public function toChannel(param1:int) : void
      {
         if(m_channel == param1)
         {
            if(m_curState != 1)
            {
               this.channelOpen();
            }
         }
         else if(m_curState != 0)
         {
            this.channelClose();
         }
      }
      
      protected function channelOpen() : void
      {
         m_curState = 1;
      }
      
      protected function channelClose() : void
      {
         m_curState = 0;
      }
      
      public function update() : void
      {
      }
   }
}

