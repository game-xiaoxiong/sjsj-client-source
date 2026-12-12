package control.net
{
   import cfg.Global;
   import com.unicom.UnicomRateCount;
   import control.GameStateControl;
   import control.map.MapSwitchControl;
   import control.ui.UIEnableControl;
   import data.GameData;
   import data.LogOnData;
   import data.PlayerData;
   import data.ServerList;
   import event.GameEvent;
   import flash.utils.ByteArray;
   import net.protocol.logon.Send;
   import ui.evaluate.EvaluateControl;
   import ui.newReward.RewardControl;
   import ui.prompt.PromptControl;
   
   public class ReconnectStateData
   {
      
      public static var isReconnect:Boolean = false;
      
      public function ReconnectStateData()
      {
         super();
      }
      
      public static function receiveGameSerKey(param1:ByteArray) : void
      {
         ServerList.gameserToken = param1.readUTF();
         NetGameControl.getInstance().connectDefaultServer();
         PromptControl.getInstance().autoDestroyText("正在重连游戏服务器");
      }
      
      public static function receiveSelectSvr(param1:ByteArray) : void
      {
         trace("向服务器发送登录消息");
         Send.sendSelectSvr(ServerList.gameIp,ServerList.gamePort,ServerList.lineId);
         GameStateControl.getInstance().resetStateWhenReconnect();
      }
      
      public static function gameStart(param1:ByteArray) : void
      {
         var _loc6_:PlayerData = null;
         UnicomRateCount.GetInstance().StopTimerByErrorCode(312);
         NetGameControl.getInstance().isInGame = true;
         if(GameData.me)
         {
            _loc6_ = GameData.me;
         }
         else
         {
            _loc6_ = new PlayerData();
         }
         _loc6_.id = param1.readInt();
         _loc6_.mapID = param1.readInt();
         _loc6_.x = param1.readInt();
         _loc6_.y = param1.readInt();
         _loc6_.name = param1.readUTF();
         _loc6_.oldName = param1.readUTF();
         var _loc5_:int = param1.readInt();
         _loc6_.level = param1.readUnsignedByte();
         _loc6_.sex = param1.readUnsignedByte();
         _loc6_.HP = 1;
         _loc6_.maxHP = 1;
         var _loc4_:Date = new Date();
         var _loc2_:int = param1.readInt();
         _loc6_.preventIndulgeTime = _loc4_.time / 1000 + _loc2_;
         trace("playerData.preventIndulgeTime",_loc6_.preventIndulgeTime,"restTime",_loc2_);
         LogOnData.roleLogonKey = [];
         LogOnData.rID = 1;
         LogOnData.gID = _loc6_.id;
         GameData.me = _loc6_;
         LogOnData.serverVer = param1.readInt();
         LogOnData.serverType = param1.readInt();
         GameData.me.guideStep = param1.readInt();
         trace("收到GuideStep:",GameData.me.guideStep);
         var _loc3_:GameEvent = new GameEvent("gameStart",_loc6_.mapID);
         if(ServerList.isReInGame == false)
         {
            GameStateControl.getInstance().switchState(2);
         }
         else
         {
            GameStateControl.getInstance().switchState(6);
         }
         ServerList.isReInGame = true;
         Global.g_NetEvents.dispatchEvent(_loc3_);
         NetGameControl.getInstance().addTimerPing();
         isReconnect = false;
         ServerList.keyReconnect = param1.readInt();
         LogOnData.reconnectToken = param1.readUTF();
         trace("收到断线重连Token");
         GameData.g_createTime = param1.readInt();
         _loc6_.account = param1.readUTF();
         resetPanel();
         PromptControl.getInstance().autoDestroyText("重连游戏服务器成功");
      }
      
      public static function resetPanel() : void
      {
         EvaluateControl.getInstance().closePanel();
         RewardControl.getInstance().closePanel();
         MapSwitchControl.getInstance().reconnectToCity();
         UIEnableControl.resetAllByMap();
      }
      
      public static function cacheReconnectData() : void
      {
      }
   }
}

