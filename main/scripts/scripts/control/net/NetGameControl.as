package control.net
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import com.unicom.UnicomRateCount;
   import control.HintTextControl;
   import control.TimeManage;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.player.RolePlayerControl;
   import control.ui.UILoginControl;
   import data.GameData;
   import data.HintTextData;
   import data.LogOnData;
   import data.ServerData;
   import data.ServerList;
   import event.GameEvent;
   import event.LocalEvent;
   import event.SocketEvent;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   import net.AbsNetControl;
   import net.BufferFactory;
   import net.FlSocket;
   import net.SendData;
   import net.SocketsBuffControl;
   import net.protocol.logon.Send;
   import net.protocol.switchServer.Send;
   import secondLoading.SecLoadingControl;
   import signal.SignalManager;
   import ui.log.LogManager;
   import ui.pk.PKInviteWindowControl;
   import ui.prompt.PromptControl;
   import utils.ConnectLog;
   import utils.DateManage;
   import utils.DisplayTool;
   
   public class NetGameControl extends AbsNetControl implements ITween
   {
      
      public static const CONNECT_TYPE_CHANGE_LINE:int = 1;
      
      public static const CONNECT_TYPE_BATTLE:int = 2;
      
      public static const CONNECT_TYPE_HUNTERSOUL:int = 3;
      
      public static const CONNECT_TYPE_1V1:int = 4;
      
      public static const CONNECT_TYPE_RETURN:int = 5;
      
      public static const CONNECT_TYPE_2V2:int = 6;
      
      private static const LOGIN_TIME_OUT:int = 15000;
      
      private static const SOCKET_RECONNECT_COUNT:int = 3;
      
      private static const SOCKET2_RECONNECT_COUNT:int = 1;
      
      private static const SERVER_TYPE_NORMAL:int = 0;
      
      private static const SERVER_TYPE_COMPETE:int = 1;
      
      private static var g_instance:NetGameControl;
      
      public static var delay_const:int = 0;
      
      private static const PACKAGE_STR:String = getQualifiedClassName(NetGameControl);
      
      private var g_gameSocketDisconnectRight:Boolean;
      
      private var m_linkSocket:FlSocket = null;
      
      private var m_gameSocket:FlSocket = null;
      
      private var m_gameSocket2:FlSocket = null;
      
      private var m_isForceLogin:Boolean;
      
      private var m_currentLoginServerData:ServerData;
      
      public var startPingTime:int;
      
      public var isInGame:Boolean = false;
      
      private var m_isDisconect:Boolean = false;
      
      public var reConnect:int = 0;
      
      private var m_newConnectType:int;
      
      private var m_reconnectTime:int = 0;
      
      private var m_socket2Reconnect:int = 0;
      
      private var m_fightServerSN:int = 0;
      
      private var m_preModule:int;
      
      private var m_currentServer:int;
      
      private var m_dataList:Dictionary;
      
      private var m_counter:int;
      
      private var m_hasSend:int;
      
      private var m_isConnected:Boolean = true;
      
      private var m_delayArr:Array = [];
      
      public function NetGameControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : NetGameControl
      {
         if(g_instance == null)
         {
            g_instance = new NetGameControl();
            SendData.g_netGame = g_instance;
         }
         return g_instance;
      }
      
      public function get isDisconect() : Boolean
      {
         return m_isDisconect;
      }
      
      public function get isConnected() : Boolean
      {
         return m_isConnected;
      }
      
      private function init() : void
      {
         SignalManager.siSendToGame.add(sendGameData);
      }
      
      private function initSock() : void
      {
         releaseSock();
         m_gameSocket = new FlSocket();
         m_gameSocket.timeout = 15000;
         m_gameSocket.addEventListener("socketConnSuccess",onSuccess);
         m_gameSocket.addEventListener("socketReadData",onReadData);
         m_gameSocket.addEventListener("socketClose",onClose);
         m_gameSocket.addEventListener("socketIoError",onIOError);
         m_gameSocket.addEventListener("socketSecurityError",onSecurityError);
         m_gameSocket.addEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
      }
      
      private function releaseSock() : void
      {
         if(m_gameSocket == null)
         {
            return;
         }
         if(m_gameSocket.connected)
         {
            m_gameSocket.close();
         }
         m_gameSocket.removeEventListener("socketConnSuccess",onSuccess);
         m_gameSocket.removeEventListener("socketReadData",onReadData);
         m_gameSocket.removeEventListener("socketClose",onClose);
         m_gameSocket.removeEventListener("socketIoError",onIOError);
         m_gameSocket.removeEventListener("socketSecurityError",onSecurityError);
         m_gameSocket.removeEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         m_gameSocket = null;
      }
      
      private function releaseSock2() : void
      {
         if(m_gameSocket2 == null)
         {
            return;
         }
         if(m_gameSocket2.connected)
         {
            m_gameSocket2.close();
         }
         m_gameSocket2.removeEventListener("socketConnSuccess",onSuccess);
         m_gameSocket2.removeEventListener("socketReadData",onReadData);
         m_gameSocket2.removeEventListener("socketClose",onClose);
         m_gameSocket2.removeEventListener("socketIoError",onIOError);
         m_gameSocket2.removeEventListener("socketSecurityError",onSecurityError);
         m_gameSocket2.removeEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         m_gameSocket2 = null;
      }
      
      public function isGameConnected() : Boolean
      {
         if(!m_gameSocket)
         {
            return false;
         }
         return m_gameSocket.connected;
      }
      
      public function connectDefaultServer() : void
      {
         var _loc1_:ServerData = null;
         _loc1_ = new ServerData();
         _loc1_.ip = ServerList.gameIp;
         _loc1_.port = ServerList.gamePort;
         connect(_loc1_);
      }
      
      public function set currentLoginServerData(param1:ServerData) : void
      {
         m_currentLoginServerData = param1;
      }
      
      private function addLoginDisconnectListeners() : void
      {
         Global.g_NetEvents.addEventListener("gameDisconnectNormally",loginNormallyDisconnect);
      }
      
      private function removeLoginDisconnectListeners() : void
      {
         Global.g_NetEvents.removeEventListener("gameDisconnectNormally",loginNormallyDisconnect);
      }
      
      private function loginNormallyDisconnect(param1:GameEvent) : void
      {
         g_gameSocketDisconnectRight = true;
      }
      
      public function newConnect(param1:String, param2:int, param3:int, param4:int = 0) : void
      {
         if(m_gameSocket2 != null)
         {
            throw Error("重复连接");
         }
         if(param4 != 0)
         {
            m_fightServerSN = param4;
         }
         this.releaseSock();
         m_newConnectType = param3;
         m_gameSocket2 = new FlSocket();
         m_gameSocket2.timeout = 15000;
         m_gameSocket2.addEventListener("socketConnSuccess",onSuccess);
         m_gameSocket2.addEventListener("socketReadData",onReadData);
         m_gameSocket2.addEventListener("socketClose",onClose);
         m_gameSocket2.addEventListener("socketIoError",onIOError);
         m_gameSocket2.addEventListener("socketSecurityError",onSecurityError);
         m_gameSocket2.addEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         m_gameSocket2.connect(param1,param2);
         trace("建立双连接，type[",param3,"]ip[",param1,"]port[",param2,"]");
         ConnectLog.getInstance().clearLog();
         ConnectLog.getInstance().writeLog("连接战斗服:" + param1 + " port:" + param2);
      }
      
      public function connect(param1:ServerData) : void
      {
         if(param1 != null && m_currentLoginServerData == null)
         {
            m_currentLoginServerData = param1;
         }
         initSock();
         UnicomRateCount.GetInstance().SetTimerToSendError(311);
         m_gameSocket.connect(m_currentLoginServerData.ip,m_currentLoginServerData.port);
      }
      
      public function closeConnect() : void
      {
         if(m_gameSocket.connected)
         {
            m_gameSocket.flush();
            m_gameSocket.close();
            g_gameSocketDisconnectRight = true;
         }
      }
      
      public function forceClose() : void
      {
         if(!m_gameSocket.connected)
         {
            ReconnectStateData.isReconnect = true;
            NetLoginControl.getInstance().autoConnect();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("Socket未断开，无法重连！！现在强制断开先。");
            m_gameSocket.flush();
            m_gameSocket.close();
         }
      }
      
      public function close() : void
      {
         if(m_gameSocket.connected)
         {
            m_gameSocket.close();
         }
      }
      
      public function set isForceLogin(param1:Boolean) : void
      {
         m_isForceLogin = param1;
      }
      
      public function getGameHost() : String
      {
         if(m_gameSocket.connected)
         {
            return m_gameSocket.HOST;
         }
         return "查无此服务器！";
      }
      
      private function genSendSn() : int
      {
         this.m_gameSocket.sendSN += 1;
         if(this.m_gameSocket.sendSN > 30000)
         {
            this.m_gameSocket.sendSN = 1;
         }
         return this.m_gameSocket.sendSN;
      }
      
      private function genKey(param1:int, param2:int) : int
      {
         return param2 - param1 * 5;
      }
      
      private function genSendCheck() : ByteArray
      {
         var _loc2_:int = genSendSn();
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = "littleEndian";
         var _loc3_:int = getTimer();
         _loc1_.writeInt(_loc2_);
         _loc1_.writeInt(_loc3_);
         _loc1_.writeInt(genKey(_loc2_,_loc3_));
         return _loc1_;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Object = null;
         for(var _loc3_ in m_dataList)
         {
            _loc2_ = m_dataList[_loc3_];
            if(_loc2_)
            {
               _loc2_.time -= param1;
               if(_loc2_.time < 0)
               {
                  m_hasSend = m_hasSend + 1;
                  trace("发送协议" + m_counter + "条，实际发送协议" + m_hasSend + "条");
                  realSendGameData(_loc2_.data);
                  delete m_dataList[_loc3_];
               }
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      override public function sendGameData(param1:ByteArray) : void
      {
         if(!LoadingConf.g_releaseVer || Boolean(LoadingConf.g_insideVer))
         {
            if(!m_dataList)
            {
               m_dataList = new Dictionary();
               TweenControl.getInstance().addTween(this);
            }
            if(delay_const <= 0)
            {
               realSendGameData(param1);
            }
            else
            {
               m_counter = m_counter + 1;
               m_dataList[m_counter.toString()] = {
                  "time":delay_const,
                  "data":param1
               };
            }
         }
         else
         {
            realSendGameData(param1);
         }
      }
      
      private function realSendGameData(param1:ByteArray) : void
      {
         if(!m_gameSocket)
         {
            return;
         }
         var _loc8_:String = "shabicaikaigua-tongtongsiquanjia";
         var _loc10_:int = _loc8_.length;
         var _loc6_:int = 0;
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = "littleEndian";
         var _loc5_:int = 0;
         var _loc4_:int = int(param1.position);
         param1.position = 0;
         var _loc7_:int = int(param1.readUnsignedShort());
         param1.position = _loc4_;
         _loc2_.writeShort(_loc7_);
         var _loc3_:ByteArray = genSendCheck();
         var _loc9_:int = 1;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc9_ = _loc3_[_loc6_] - _loc8_.charCodeAt(_loc6_ % _loc10_) ^ _loc9_;
            _loc2_.writeByte(_loc9_);
            _loc5_ ^= _loc9_;
            _loc6_++;
         }
         _loc6_ = 2;
         while(_loc6_ < param1.length)
         {
            _loc9_ = param1[_loc6_] - _loc8_.charCodeAt((_loc6_ + _loc3_.length - 2) % _loc10_) ^ _loc9_;
            _loc2_.writeByte(_loc9_);
            _loc5_ ^= _loc9_;
            _loc6_++;
         }
         _loc2_.writeByte(_loc5_);
         if(m_gameSocket.connected)
         {
            m_gameSocket.sendData(_loc2_,_loc7_);
         }
      }
      
      public function encrypt(param1:ByteArray) : void
      {
      }
      
      public function decrypt(param1:ByteArray) : void
      {
      }
      
      private function onSuccess(param1:SocketEvent) : void
      {
         var _loc2_:Date = new Date();
         trace("+++++++++++++++++++++++++++++++++++");
         trace(_loc2_.getTime());
         m_linkSocket = null;
         m_reconnectTime = 0;
         this.m_socket2Reconnect = 0;
         NetChatControl.getInstance().close();
         if(ReconnectStateData.isReconnect)
         {
            net.protocol.logon.Send.logonServerRconnnect(LogOnData.userName,LogOnData.passWord);
            ServerList.isReInGame = true;
            RolePlayerControl.getInstance().clearAllRole();
            return;
         }
         if(m_gameSocket2 && param1.target == m_gameSocket2)
         {
            SwitchServerDelayControl.getInstance().onLinkSuccess();
            if(m_newConnectType == 1)
            {
               ServerList.isReInGame = true;
               BuffControl.getInstance().removeRoleBuffContainer(GameData.me);
               RolePlayerControl.getInstance().clearAllRole();
               UILoginControl.getInstance().closeBtn_clickHandler(null);
               net.protocol.switchServer.Send.confirmSwitch();
               ServerList.lastLoginSvr = ServerList.lineId;
               releaseSock();
               m_gameSocket = m_gameSocket2;
               m_gameSocket2 = null;
               PKInviteWindowControl.getInstance().closeAllWindowPKInvite();
               SignalManager.getLoaclSignal(1329).dispatch();
               switch(this.m_preModule - 2)
               {
                  case 0:
                  case 2:
                     Global.g_LocalEvents.dispatchEvent(new LocalEvent("ROOM_RETURN_GAME_SERVER"));
                     break;
                  case 1:
                     Global.g_LocalEvents.dispatchEvent(new LocalEvent("HUNT_SOUL_RETURN_GAME_SERVER"));
               }
               this.m_preModule = 0;
            }
            else
            {
               if(m_newConnectType == 2)
               {
                  this.m_preModule = 2;
                  trace("房间连接上战斗服务器了！");
                  ServerList.isReInGame = true;
                  net.protocol.switchServer.Send.confirmSwitch();
                  releaseSock();
                  m_gameSocket = m_gameSocket2;
                  m_gameSocket2 = null;
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("ROOM_LINK_FIGHTSERVER_SUCCESS",[LogOnData.userName,ServerList.gameserToken]));
                  UnicomRateCount.GetInstance().StopTimerByErrorCode(311);
                  addLoginDisconnectListeners();
                  ConnectLog.getInstance().writeLog("连接战斗服成功");
                  return;
               }
               if(m_newConnectType == 3)
               {
                  this.m_preModule = 3;
                  trace("猎魂连接上战斗服务器了！");
                  ServerList.isReInGame = true;
                  net.protocol.switchServer.Send.confirmSwitch();
                  releaseSock();
                  m_gameSocket = m_gameSocket2;
                  m_gameSocket2 = null;
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("HUNT_SOUL_LINK_FIGHTSERVER_SUCCESS",[LogOnData.userName,ServerList.gameserToken]));
                  UnicomRateCount.GetInstance().StopTimerByErrorCode(311);
                  addLoginDisconnectListeners();
                  return;
               }
               if(m_newConnectType == 4)
               {
                  this.m_currentServer = 1;
                  this.m_preModule = 4;
                  PromptControl.getInstance().debugText("1V1匹配连接上战斗服务器了！");
                  ServerList.isReInGame = true;
                  releaseSock();
                  m_gameSocket = m_gameSocket2;
                  m_gameSocket2 = null;
                  linkRemoveListener();
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("ROOM_MATCH_LINK_FIGHTSERVER_SUCCESS",[LogOnData.userName,ServerList.gameserToken]));
                  UnicomRateCount.GetInstance().StopTimerByErrorCode(311);
                  addLoginDisconnectListeners();
                  return;
               }
               if(m_newConnectType == 5)
               {
                  this.m_currentServer = 0;
                  ServerList.isReInGame = true;
                  net.protocol.switchServer.Send.confirmSwitch();
                  ServerList.lastLoginSvr = ServerList.lineId;
                  releaseSock();
                  m_gameSocket = m_gameSocket2;
                  m_gameSocket2 = null;
                  UnicomRateCount.GetInstance().StopTimerByErrorCode(311);
                  addLoginDisconnectListeners();
                  this.sendBackToGameServer(LogOnData.userName,ServerList.gameserToken);
                  return;
               }
               if(m_newConnectType == 6)
               {
                  ServerList.isReInGame = true;
                  net.protocol.switchServer.Send.confirmSwitch();
                  ServerList.lastLoginSvr = ServerList.lineId;
                  if(ServerList.targetSvr != 0)
                  {
                     ServerList.lineId = ServerList.targetSvr;
                     ServerList.targetSvr = 0;
                  }
                  releaseSock();
                  m_gameSocket = m_gameSocket2;
                  m_gameSocket2 = null;
                  UnicomRateCount.GetInstance().StopTimerByErrorCode(311);
                  addLoginDisconnectListeners();
                  this.sendBackToGameServer(LogOnData.userName,ServerList.gameserToken,1);
                  return;
               }
            }
         }
         UnicomRateCount.GetInstance().StopTimerByErrorCode(311);
         LogManager.logTrace(PACKAGE_STR,"登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 成功");
         if(m_isForceLogin)
         {
            requestForceLogin();
            m_isForceLogin = false;
         }
         else
         {
            requestCommonLogin();
         }
         addLoginDisconnectListeners();
      }
      
      public function addTimerPing() : void
      {
         var _loc1_:int = 60;
         LogOnData.startPingTest();
         pingTime();
         TimeManage.getInstance().add(15000,pingTime);
         TimeManage.getInstance().add(15000,pingStep);
         startPingTime = getTimer();
         LogOnData.serverPingArriveTime = startPingTime;
         LogOnData.pingCnt = 0;
      }
      
      public function addPKTimerPing() : void
      {
         TimeManage.getInstance().add(5000,pkpingStep);
      }
      
      private function pingTime() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(36878);
         SendData.sendGameData(_loc1_);
      }
      
      private function pingStep() : void
      {
         LogOnData.pingStartTime = getTimer();
         var _loc1_:ByteArray = BufferFactory.createBufferEx(36874);
         _loc1_.writeInt(LogOnData.pingStartTime - startPingTime);
         _loc1_.writeInt(LogOnData.pingStartTime - LogOnData.serverPingArriveTime);
         _loc1_.writeInt(LogOnData.pingCnt);
         _loc1_.writeInt(int(DateManage.getInstance().getTime().time % 10000000));
         sendGameData(_loc1_);
         LogOnData.cheatType = 0;
      }
      
      private function pkpingStep() : void
      {
         LogOnData.pkpingStartTime = getTimer();
         var _loc1_:ByteArray = BufferFactory.createBufferEx(36877);
         sendGameData(_loc1_);
      }
      
      private function onReadData(param1:SocketEvent) : void
      {
         SocketsBuffControl.getInstance().addData(param1.Parameter);
      }
      
      private function onClose(param1:SocketEvent) : void
      {
         var _loc2_:HintTextData = null;
         m_isConnected = false;
         var _loc3_:FlSocket = param1.target as FlSocket;
         if(param1.target == m_gameSocket2)
         {
            UnicomRateCount.GetInstance().SendNetErrorLog(401,LogOnData.uid,"0",_loc3_.HOST,_loc3_.PORT);
            _loc2_ = HintTextControl.getInstance().getHintTextById(12);
            if(_loc2_ != null)
            {
               PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1300,1,""),_loc2_.text);
            }
            return;
         }
         TimeManage.getInstance().remove(pingTime);
         TimeManage.getInstance().remove(pingStep);
         TimeManage.getInstance().remove(pkpingStep);
         NetChatControl.getInstance().close();
         if(SwitchServerDelayControl.getInstance().waitClose)
         {
            SwitchServerDelayControl.getInstance().onLinkClose();
            return;
         }
         UnicomRateCount.GetInstance().SendNetErrorLog(401,LogOnData.uid,"0",_loc3_.HOST,_loc3_.PORT);
         if(g_gameSocketDisconnectRight)
         {
            g_gameSocketDisconnectRight = false;
            LogManager.logTrace(PACKAGE_STR,"登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 断开");
         }
         else
         {
            m_isDisconect = true;
            _loc2_ = HintTextControl.getInstance().getHintTextById(12);
            if(_loc2_ != null)
            {
               PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1300,1,""),_loc2_.text);
            }
            if(SecLoadingControl.hasInstance())
            {
               SecLoadingControl.getInstance().removeProgressBar();
            }
         }
         removeLoginDisconnectListeners();
      }
      
      private function callBackReConnect() : void
      {
         ReconnectStateData.isReconnect = true;
         connect(null);
      }
      
      private function ReConnect() : Boolean
      {
         var _loc1_:ServerData = null;
         m_reconnectTime += 1;
         if(m_reconnectTime < 3)
         {
            this.connect(null);
            return true;
         }
         if(m_reconnectTime == 3)
         {
            _loc1_ = this.genBGPAddr();
            m_currentLoginServerData = _loc1_;
            this.connect(_loc1_);
            return true;
         }
         return false;
      }
      
      private function ReConnectSocket2() : Boolean
      {
         var _loc1_:String = null;
         var _loc3_:int = 0;
         var _loc2_:ServerData = null;
         this.m_socket2Reconnect++;
         if(m_socket2Reconnect < 1)
         {
            _loc1_ = this.m_gameSocket2.HOST;
            _loc3_ = int(this.m_gameSocket2.PORT);
            this.releaseSock2();
            this.newConnect(_loc1_,_loc3_,this.m_newConnectType);
            return true;
         }
         if(m_socket2Reconnect == 1)
         {
            _loc2_ = this.getSocket2BGPAddr();
            this.releaseSock2();
            this.newConnect(_loc2_.ip,_loc2_.port,this.m_newConnectType);
            return true;
         }
         return false;
      }
      
      private function genBGPAddr() : ServerData
      {
         var _loc1_:ServerData = new ServerData();
         _loc1_.ip = "115.182.52.226";
         _loc1_.port = 15000 + ServerList.gamePort % 1000;
         trace("连接BGP:port[",_loc1_.port,"]");
         UnicomRateCount.GetInstance().SendNetErrorLog(601,0,"0","115.182.52.226",_loc1_.port);
         return _loc1_;
      }
      
      private function getSocket2BGPAddr() : ServerData
      {
         var _loc1_:ServerData = new ServerData();
         _loc1_.ip = "115.182.52.226";
         _loc1_.port = m_fightServerSN + 15000;
         UnicomRateCount.GetInstance().SendNetErrorLog(601,0,"0","115.182.52.226",_loc1_.port);
         return _loc1_;
      }
      
      private function onSecurityError(param1:SocketEvent) : void
      {
         UnicomRateCount.GetInstance().SendNetErrorLog(301);
         if(!isInGame && reConnect < 3)
         {
            reConnect += 1;
            ConnectLog.getInstance().writeLog("重连游戏服务器[Security]: " + reConnect.toString());
            ReConnect();
            return;
         }
         if(param1.target == this.m_gameSocket2 && m_socket2Reconnect < 1 && ReConnectSocket2())
         {
            return;
         }
         LogManager.logTrace(PACKAGE_STR,"登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 错误!!!");
         NetChatControl.getInstance().close();
         PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1301,1,"游戏服务器不能连接！"),"");
         if(SecLoadingControl.hasInstance())
         {
            SecLoadingControl.getInstance().removeProgressBar();
         }
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_hintLoginConnect);
         if(!GameData.g_isNewPlayer)
         {
            UILoginControl.getInstance().removeSelectServerView();
         }
      }
      
      private function onIOError(param1:SocketEvent) : void
      {
         UnicomRateCount.GetInstance().SendNetErrorLog(301);
         if(param1.target == this.m_gameSocket && !isInGame && reConnect < 3)
         {
            reConnect += 1;
            ConnectLog.getInstance().writeLog("重连游戏服务器[IO]: " + reConnect.toString());
            ReConnect();
            return;
         }
         if(param1.target == this.m_gameSocket2 && m_socket2Reconnect < 1 && ReConnectSocket2())
         {
            return;
         }
         LogManager.logTrace(PACKAGE_STR,"登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 错误!!!");
         NetChatControl.getInstance().close();
         PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1301,1,"游戏服务器不能连接！"),"");
         if(SecLoadingControl.hasInstance())
         {
            SecLoadingControl.getInstance().removeProgressBar();
         }
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_hintLoginConnect);
         if(!GameData.g_isNewPlayer)
         {
            UILoginControl.getInstance().removeSelectServerView();
         }
      }
      
      private function onTimeOut(param1:SocketEvent) : void
      {
         UnicomRateCount.GetInstance().SendNetErrorLog(301);
         LogManager.logTrace(PACKAGE_STR,"登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 超时");
         if(param1.target == this.m_gameSocket && param1.target == this.m_gameSocket && this.ReConnect())
         {
            return;
         }
         if(param1.target == this.m_gameSocket2 && m_socket2Reconnect < 1 && ReConnectSocket2())
         {
            return;
         }
         NetChatControl.getInstance().close();
         PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1306,1,"socket连接超时！"),"sId:id=" + FlSocket(param1.currentTarget).id + " HOST=" + FlSocket(param1.currentTarget).HOST);
         if(SecLoadingControl.hasInstance())
         {
            SecLoadingControl.getInstance().removeProgressBar();
         }
      }
      
      private function requestCommonLogin() : void
      {
         net.protocol.logon.Send.logonServer(LogOnData.userName,LogOnData.passWord);
      }
      
      private function requestForceLogin() : void
      {
         net.protocol.logon.Send.forceLoginServer(LogOnData.userName,LogOnData.passWord);
      }
      
      public function linkRemoveListener() : void
      {
         if(!m_linkSocket)
         {
            return;
         }
         m_linkSocket.removeEventListener("socketConnSuccess",onSuccess);
         m_linkSocket.removeEventListener("socketReadData",onReadData);
         m_linkSocket.removeEventListener("socketClose",onClose);
         m_linkSocket.removeEventListener("socketIoError",onIOError);
         m_linkSocket.removeEventListener("socketSecurityError",onSecurityError);
         m_linkSocket.removeEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         m_linkSocket.addEventListener("socketConnSuccess",linkOnSuccess);
         m_linkSocket.addEventListener("socketReadData",linkOnReadData);
         m_linkSocket.addEventListener("socketClose",linkOnClose);
         m_linkSocket.addEventListener("socketIoError",linkOnIOError);
         m_linkSocket.addEventListener("socketSecurityError",linkOnSecurityError);
         m_linkSocket.addEventListener("SOCKET_OVER_TIME_CLOSE",linkOnTimeOut);
      }
      
      public function linkResetListener() : void
      {
         if(!m_linkSocket)
         {
            return;
         }
         m_linkSocket.addEventListener("socketConnSuccess",onSuccess);
         m_linkSocket.addEventListener("socketReadData",onReadData);
         m_linkSocket.addEventListener("socketClose",onClose);
         m_linkSocket.addEventListener("socketIoError",onIOError);
         m_linkSocket.addEventListener("socketSecurityError",onSecurityError);
         m_linkSocket.addEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         m_linkSocket.removeEventListener("socketConnSuccess",linkOnSuccess);
         m_linkSocket.removeEventListener("socketReadData",linkOnReadData);
         m_linkSocket.removeEventListener("socketClose",linkOnClose);
         m_linkSocket.removeEventListener("socketIoError",linkOnIOError);
         m_linkSocket.removeEventListener("socketSecurityError",linkOnSecurityError);
         m_linkSocket.removeEventListener("SOCKET_OVER_TIME_CLOSE",linkOnTimeOut);
      }
      
      private function linkOnSuccess(param1:SocketEvent) : void
      {
      }
      
      private function linkOnReadData(param1:SocketEvent) : void
      {
      }
      
      private function linkOnClose(param1:SocketEvent) : void
      {
      }
      
      private function linkOnSecurityError(param1:SocketEvent) : void
      {
      }
      
      private function linkOnIOError(param1:SocketEvent) : void
      {
      }
      
      private function linkOnTimeOut(param1:SocketEvent) : void
      {
      }
      
      public function linkReturn(param1:String, param2:int) : void
      {
         if(m_gameSocket2 != null)
         {
            throw Error("重复连接");
         }
         this.releaseSock();
         trace("回到游戏服务器，ip[",param1,"]port[",param2,"]");
         if(this.m_linkSocket)
         {
            if(this.m_linkSocket.connected)
            {
               this.linkResetListener();
               this.releaseSock();
               this.m_gameSocket = this.m_linkSocket;
               this.sendBackToGameServer(LogOnData.userName,ServerList.gameserToken);
               this.m_linkSocket = null;
            }
            else
            {
               this.linkResetListener();
               m_newConnectType = 5;
               m_gameSocket2 = this.m_linkSocket;
               this.m_linkSocket = null;
               m_gameSocket2.timeout = 15000;
               m_gameSocket2.connect(param1,param2);
            }
         }
         else
         {
            this.newConnect(param1,param2,5);
         }
      }
      
      public function sendBackToGameServer(param1:String, param2:String, param3:int = 0) : void
      {
         net.protocol.switchServer.Send.requestBackToGameServer(param1,param2,param3);
      }
      
      public function isLink() : Boolean
      {
         if(this.m_gameSocket)
         {
            return this.m_gameSocket.connected;
         }
         return false;
      }
      
      public function addDelayTime() : void
      {
         if(m_delayArr.length > 15)
         {
            m_delayArr.shift();
         }
         var _loc1_:int = LogOnData.serverPingArriveTime - LogOnData.pingStartTime - 100;
         m_delayArr.push(_loc1_);
      }
      
      public function getDelayTime() : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(m_delayArr.length);
         for each(var _loc1_:int in m_delayArr)
         {
            _loc3_ += _loc1_;
         }
         _loc3_ /= _loc2_;
         PromptControl.getInstance().debugText("延迟时间" + _loc3_);
         return _loc3_;
      }
   }
}

