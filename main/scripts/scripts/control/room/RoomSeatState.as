package control.room
{
   public class RoomSeatState
   {
      
      private var m_isOpen:Boolean;
      
      private var m_isLock:Boolean;
      
      public function RoomSeatState()
      {
         super();
         m_isOpen = true;
         m_isLock = false;
      }
      
      public function set isOpen(param1:Boolean) : void
      {
         this.m_isOpen = param1;
      }
      
      public function get isOpen() : Boolean
      {
         return this.m_isOpen;
      }
      
      public function set isLock(param1:Boolean) : void
      {
         this.m_isLock = param1;
      }
      
      public function get isLock() : Boolean
      {
         return this.m_isLock;
      }
   }
}

