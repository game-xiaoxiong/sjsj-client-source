package control.pass.normalPass
{
   import cfg.Global;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import event.GameEvent;
   
   public class NormalPassData
   {
      
      private static var m_memberCount:int;
      
      private static var m_deathCount:int;
      
      public function NormalPassData()
      {
         super();
      }
      
      public static function get gamePoint() : int
      {
         return GameData.me.gamePoint + GameData.me.vipReward;
      }
      
      public static function set gamePoint(param1:int) : void
      {
         GameData.me.gamePoint = param1;
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GAME_POINT_CHANGE",param1));
      }
      
      public static function get memberCount() : int
      {
         return m_memberCount;
      }
      
      public static function set memberCount(param1:int) : void
      {
         m_memberCount = param1;
      }
      
      public static function getDeathCount() : int
      {
         return m_deathCount;
      }
      
      public static function setDeathCount(param1:int) : void
      {
         m_deathCount = param1;
      }
      
      public static function memberLeave(param1:int) : void
      {
         var _loc2_:DataChatMsg = null;
         var _loc3_:PlayerData = GameData.g_playerList.getPlayer(param1);
         if(_loc3_ == null)
         {
            trace("NormalPassData:有玩家离去.但是找不到对象 " + param1.toString());
         }
         else
         {
            _loc2_ = new DataChatMsg();
            _loc2_.channelId = 5;
            _loc2_.msgStr = "玩家 " + _loc3_.name + " 离开关卡";
            ChatControl.getInstance().addChatMsg(_loc2_);
         }
         m_memberCount = m_memberCount - 1;
      }
   }
}

