package func.roomInvite
{
   public class RoomInviteOnePlayer
   {
      
      private var m_playerId:int;
      
      private var m_playerName:String;
      
      private var m_sex:int;
      
      private var m_vipStatus:int;
      
      private var m_vipLevel:int;
      
      private var m_soulId:int;
      
      private var m_soulLevel:int;
      
      private var m_hasInvited:Boolean;
      
      public function RoomInviteOnePlayer(param1:int, param2:String, param3:int, param4:int, param5:int, param6:int, param7:int)
      {
         super();
         m_playerId = param1;
         m_playerName = param2;
         m_sex = param3;
         m_vipStatus = param4;
         m_vipLevel = param5;
         m_soulId = param6;
         m_soulLevel = param7;
      }
      
      public function get playerName() : String
      {
         return m_playerName;
      }
      
      public function get playerId() : int
      {
         return m_playerId;
      }
      
      public function get sex() : int
      {
         return m_sex;
      }
      
      public function get vipStatus() : int
      {
         return m_vipStatus;
      }
      
      public function get vipLevel() : int
      {
         return m_vipLevel;
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function get soulLevel() : int
      {
         return m_soulLevel;
      }
      
      public function get hasInvited() : Boolean
      {
         return m_hasInvited;
      }
      
      public function set hasInvited(param1:Boolean) : void
      {
         m_hasInvited = param1;
      }
   }
}

