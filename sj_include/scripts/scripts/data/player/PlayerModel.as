package data.player
{
   import data.PlayerData;
   import data.PlayerList;
   
   public class PlayerModel
   {
      
      public static var m_id:int;
      
      public static var m_playerList:PlayerList = new PlayerList();
      
      public static var m_audienceList:PlayerList = new PlayerList();
      
      public static var colorObj:Object = new Object();
      
      public static const NO_COLOR:uint = 0;
      
      public static const RED_COLOR:uint = 16711680;
      
      public static const GREED_COLOR:uint = 65280;
      
      public function PlayerModel()
      {
         super();
      }
      
      public static function get me() : PlayerData
      {
         return m_playerList.getPlayer(m_id);
      }
      
      public static function set me(param1:PlayerData) : void
      {
         m_id = param1.id;
         m_playerList.addPlayer(m_id,param1);
      }
   }
}

