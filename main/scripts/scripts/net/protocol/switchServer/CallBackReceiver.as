package net.protocol.switchServer
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.compete.CompeteModule;
   import control.net.NetGameControl;
   import control.net.SwitchServerDelayControl;
   import control.prompt.PromptWindowControl;
   import control.room.PK2SwitchServerControl;
   import control.room.RoomControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import event.GameEvent;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.StringUtil;
   
   public class CallBackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.switchServer.CallbackReceiver";
      
      public function CallBackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(292,receiveSwitchSvr);
         Gateway.register(294,onSwitchFightServerFromRoom);
         Gateway.register(303,onSwitchFightServerFromHuntSoul);
         Gateway.register(28727,onMatchCrossPk);
         Gateway.register(28729,onLoginPk);
         Gateway.register(28733,onBackToGS);
         Gateway.register(28731,onNTFToGS);
         Gateway.register(3368,onFriendListReady);
         Gateway.register(5928,onGroupSwitchCalculate);
         Gateway.register(5920,onGroupSwitchBegin);
         Gateway.register(5931,onGroupSwitchEnd);
      }
      
      public static function receiveSwitchSvr(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1.readInt();
         if(_loc2_)
         {
            _loc3_ = int(param1.readUnsignedInt());
            ServerList.gameserToken = param1.readUTF();
            ServerList.isSwitchSvr = true;
            _loc5_ = ServerList.getServerInfo(_loc3_)["gameIp"];
            _loc4_ = int(ServerList.getServerInfo(_loc3_)["gamePort"]);
            ServerList.cacheChatAddr();
            ServerList.chatIp = ServerList.getServerInfo(_loc3_)["chatIp"];
            ServerList.chatPort = ServerList.getServerInfo(_loc3_)["chatPort"];
            NetGameControl.getInstance().newConnect(_loc5_,_loc4_,1);
            staticCFG.GameArea = 1;
            return;
         }
         _loc6_ = new PromptMsgCanCallBack("线路已满，无法进入","提示",3,null);
         PromptWindowControl.getInstance().prompt(_loc6_);
         ServerList.revertChatAddr();
      }
      
      public static function onSwitchFightServerFromRoom(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc7_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1.readInt();
         if(_loc2_)
         {
            _loc4_ = int(param1.readUnsignedInt());
            _loc6_ = param1.readUTF();
            trace("收到房间中跳转战斗服务器的协议:服务器ID[",_loc4_,"]token[",_loc6_,"]");
            ServerList.gameserToken = _loc6_;
            ServerList.isSwitchSvr = true;
            _loc5_ = ServerList.getServerInfo(_loc4_)["gameIp"];
            _loc3_ = int(ServerList.getServerInfo(_loc4_)["gamePort"]);
            ServerList.cacheChatAddr();
            ServerList.chatIp = ServerList.getServerInfo(_loc4_)["chatIp"];
            ServerList.chatPort = ServerList.getServerInfo(_loc4_)["chatPort"];
            NetGameControl.getInstance().newConnect(_loc5_,_loc3_,2);
            RoomControl.getInstance().receiveSwitchFightServer();
            return;
         }
         _loc7_ = new PromptMsgCanCallBack("跳转战斗服务器失败","提示",3,null);
         PromptWindowControl.getInstance().prompt(_loc7_);
         ServerList.revertChatAddr();
      }
      
      public static function onSwitchFightServerFromHuntSoul(param1:ByteArray) : void
      {
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc7_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1.readInt();
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc6_:String = param1.readUTF();
         trace("收到猎魂模式中跳转战斗服务器的协议:服务器ID[",_loc4_,"]token[",_loc6_,"]");
         if(_loc2_)
         {
            ServerList.gameserToken = _loc6_;
            ServerList.isSwitchSvr = true;
            _loc5_ = ServerList.getServerInfo(_loc4_)["gameIp"];
            _loc3_ = int(ServerList.getServerInfo(_loc4_)["gamePort"]);
            ServerList.cacheChatAddr();
            ServerList.chatIp = ServerList.getServerInfo(_loc4_)["chatIp"];
            ServerList.chatPort = ServerList.getServerInfo(_loc4_)["chatPort"];
            NetGameControl.getInstance().newConnect(_loc5_,_loc3_,3);
            return;
         }
         _loc7_ = new PromptMsgCanCallBack("猎魂跳转战斗服务器失败","提示",3,null);
         PromptWindowControl.getInstance().prompt(_loc7_);
         ServerList.revertChatAddr();
      }
      
      public static function onSwitchFightServerMatch1V1(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc20_:int = 0;
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc18_:int = 0;
         var _loc5_:int = 0;
         var _loc16_:int = 0;
         var _loc12_:String = null;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc14_:int = 0;
         var _loc17_:int = 0;
         var _loc21_:int = 0;
         var _loc13_:int = 0;
         var _loc22_:int = 0;
         var _loc19_:int = 0;
         var _loc15_:PlayerData = null;
         var _loc3_:Array = null;
         var _loc23_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1.readInt();
         trace("收到1V1匹配成功的协议，下面开始跳转服务器：result[",_loc2_,"]");
         if(_loc2_)
         {
            _loc4_ = int(param1.readUnsignedInt());
            _loc20_ = param1.readInt();
            _loc8_ = param1.readUTF();
            trace("收到1V1匹配中跳转战斗服务器的协议:服务器ID[",_loc4_,"]token[",_loc8_,"]战斗Id[",_loc20_,"]");
            ServerList.gameserToken = _loc8_;
            ServerList.isSwitchSvr = true;
            _loc7_ = ServerList.getServerInfo(_loc4_)["gameIp"];
            _loc18_ = int(ServerList.getServerInfo(_loc4_)["gamePort"]);
            ServerList.cacheChatAddr();
            ServerList.chatIp = ServerList.getServerInfo(_loc4_)["chatIp"];
            ServerList.chatPort = ServerList.getServerInfo(_loc4_)["chatPort"];
            NetGameControl.getInstance().newConnect(_loc7_,_loc18_,4,_loc4_);
            _loc5_ = param1.readInt();
            _loc16_ = param1.readInt();
            _loc12_ = param1.readUTF();
            _loc11_ = param1.readByte();
            _loc10_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc14_ = param1.readInt();
            _loc17_ = param1.readInt();
            _loc21_ = param1.readInt();
            _loc13_ = param1.readInt();
            _loc22_ = param1.readInt();
            _loc19_ = param1.readInt();
            _loc15_ = new PlayerData();
            _loc15_.id = _loc16_;
            _loc15_.name = _loc12_;
            _loc15_.sex = _loc11_;
            _loc15_.updateAttr(21,_loc10_);
            _loc15_.updateAttr(22,_loc9_);
            _loc15_.updateAttr(23,_loc6_);
            _loc15_.updateAttr(24,_loc14_);
            _loc15_.updateAttr(40,_loc17_);
            _loc15_.vipLevel = _loc22_;
            _loc15_.vipStatus = _loc19_;
            _loc15_.soulID = _loc13_;
            _loc15_.level = _loc21_;
            _loc3_ = [];
            _loc3_[0] = _loc15_;
            RoomControl.getInstance().receiveStart1V1Loading(_loc20_,_loc5_,_loc3_);
            return;
         }
         _loc23_ = new PromptMsgCanCallBack("猎魂跳转战斗服务器失败","提示",3,null);
         PromptWindowControl.getInstance().prompt(_loc23_);
         ServerList.revertChatAddr();
      }
      
      public static function onMatchCrossPk(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         var _loc4_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc9_:int = param1.readByte();
         var _loc3_:Array = [];
         _loc7_ = _loc9_;
         while(_loc7_ > 0)
         {
            _loc10_ = param1.readInt();
            _loc7_--;
         }
         var _loc8_:int = param1.readInt();
         RoomControl.getInstance().isAudience = _loc8_;
         var _loc11_:Object = ServerList.getServerInfo(_loc2_);
         if(!_loc11_)
         {
            RoomControl.getInstance().receiveCancelMatch();
         }
         CompeteModule.getInstance().startChangeServer(_loc13_);
         trace("收到1V1匹配中跳转战斗服务器的协议:服务器ID[",_loc2_,"]token[",_loc6_,"]");
         ServerList.gameserToken = _loc6_;
         ServerList.isSwitchSvr = true;
         ServerList.pkLineId = _loc2_;
         var _loc5_:String = ServerList.getServerInfo(_loc2_)["gameIp"];
         var _loc12_:int = int(ServerList.getServerInfo(_loc2_)["gamePort"]);
         ServerList.cacheChatAddr();
         ServerList.chatIp = ServerList.getServerInfo(_loc2_)["chatIp"];
         ServerList.chatPort = ServerList.getServerInfo(_loc2_)["chatPort"];
         SwitchServerDelayControl.getInstance().delayLinkCompeteServer(_loc5_,_loc12_,_loc2_);
         KingdomModule.getInstance().resetReceiveData();
         PromptControl.getInstance().debugText(StringUtil.format("切服，pk服:{0}，ip:{1},port:{2}",_loc2_,_loc5_,_loc12_),1);
      }
      
      public static function onLoginPk(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         GameData.me.isDead = false;
         if(_loc2_ != 0)
         {
         }
      }
      
      public static function onBackToGS(param1:ByteArray) : void
      {
         if(!PK2SwitchServerControl.getInstance().isPK2Switch)
         {
            Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_PK_TO_CITY_SUCCESS"));
            CompeteModule.getInstance().onLoadingFail();
            RoomControl.getInstance().errorCancelMatch();
            GameData.me.isDead = false;
         }
         else
         {
            PK2SwitchServerControl.getInstance().switchSuccess();
         }
         ServerList.pkLineId = 0;
      }
      
      public static function onNTFToGS(param1:ByteArray) : void
      {
         var _loc5_:String = param1.readUTF();
         var _loc4_:int = param1.readInt();
         ServerList.gameserToken = _loc5_;
         ServerList.isSwitchSvr = true;
         var _loc3_:String = ServerList.getServerInfo(_loc4_)["gameIp"];
         var _loc2_:int = int(ServerList.getServerInfo(_loc4_)["gamePort"]);
         ServerList.cacheChatAddr();
         ServerList.chatIp = ServerList.getServerInfo(_loc4_)["chatIp"];
         ServerList.chatPort = ServerList.getServerInfo(_loc4_)["chatPort"];
         SwitchServerDelayControl.getInstance().delayLinkGameServer(_loc3_,_loc2_);
      }
      
      public static function onFriendListReady(param1:ByteArray) : void
      {
         SocialControl.getInstance().requestAllData();
      }
      
      public static function onGroupSwitchBegin(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("开始切服");
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         PK2SwitchServerControl.getInstance().startSwitchServer();
         startSwitchServer(_loc3_,_loc2_,6);
         trace("切服log：游戏服id，",_loc3_);
      }
      
      public static function onGroupSwitchEnd(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         PromptControl.getInstance().debugText("收到切服成功协议");
         if(_loc5_ == 1)
         {
            PromptControl.getInstance().debugText("个人切服成功");
            PK2SwitchServerControl.getInstance().receiveOneSwitchSuccess();
            trace("切服log：个人切服成功");
         }
         else if(_loc5_ == 2)
         {
            PromptControl.getInstance().debugText("组团切服成功");
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = 0;
            while(_loc6_ < _loc9_)
            {
               _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc6_++;
            }
            PK2SwitchServerControl.getInstance().receiveGroupSwitchSuccess();
            trace("切服log：组队切服成功");
         }
      }
      
      public static function onGroupSwitchCalculate(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PK2SwitchServerControl.getInstance().receiveCalculate(_loc2_);
         PromptControl.getInstance().debugText("收到切服信息，需要前往服务器:" + _loc2_);
         trace("切服log：收到切服信息，需要前往服务器:" + _loc2_);
      }
      
      private static function startSwitchServer(param1:int, param2:String, param3:int) : void
      {
         ServerList.gameserToken = param2;
         ServerList.isSwitchSvr = true;
         ServerList.targetSvr = param1;
         var _loc5_:String = ServerList.getServerInfo(param1)["gameIp"];
         var _loc4_:int = int(ServerList.getServerInfo(param1)["gamePort"]);
         ServerList.cacheChatAddr();
         ServerList.chatIp = ServerList.getServerInfo(param1)["chatIp"];
         ServerList.chatPort = ServerList.getServerInfo(param1)["chatPort"];
         NetGameControl.getInstance().newConnect(_loc5_,_loc4_,param3);
      }
   }
}

