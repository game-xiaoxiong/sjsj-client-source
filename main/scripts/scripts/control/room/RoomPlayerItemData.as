package control.room
{
   import data.PlayerData;
   
   public class RoomPlayerItemData
   {
      
      private var m_playerData:PlayerData;
      
      private var m_state:int;
      
      private var m_seat:int;
      
      public function RoomPlayerItemData()
      {
         super();
      }
      
      public function get playerData() : PlayerData
      {
         return this.m_playerData;
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         this.m_playerData = param1;
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
      
      public function set state(param1:int) : void
      {
         this.m_state = param1;
      }
      
      public function get seat() : int
      {
         return this.m_seat;
      }
      
      public function set seat(param1:int) : void
      {
         this.m_seat = param1;
      }
   }
}

