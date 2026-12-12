package control
{
   import control.BiliBili.BiliBiliControl;
   import control.player.RolePlayerControl;
   import control.room.RoomControl;
   import data.DataChatMsg;
   import data.PlayerData;
   import render.role.Player;
   
   public class SceneTalkControl
   {
      
      private static var g_instance:SceneTalkControl;
      
      public function SceneTalkControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : SceneTalkControl
      {
         if(g_instance == null)
         {
            g_instance = new SceneTalkControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
      }
      
      public function addPlayerTalk(param1:DataChatMsg) : void
      {
         var _loc2_:PlayerData = null;
         if(param1.shareId > 3 && param1.shareId != 14)
         {
            return;
         }
         _loc2_ = RolePlayerControl.getInstance().getPlayerFromAll(param1.playerID) as PlayerData;
         BiliBiliControl.getInstance().addPlayerBili(_loc2_,param1);
         var _loc3_:Player = RolePlayerControl.getInstance().getPlayer(param1.playerID) as Player;
         if(_loc3_)
         {
            _loc3_.addTalk(param1);
         }
         if(RoomControl.getInstance().nowIsInRoom)
         {
            RoomControl.getInstance().addChatMsgToPlayer(param1.playerID,param1);
            RoomControl.getInstance().addChatMsgToAudience(param1.playerID,param1);
         }
      }
   }
}

