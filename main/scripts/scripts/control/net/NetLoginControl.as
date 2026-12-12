package control.net
{
   import Loading.AdvertiseControl;
   import Loading.LoadingConf;
   import cfg.staticCFG;
   import com.unicom.UnicomRateCount;
   import common.php_interface.MD5;
   import control.TimeManage;
   import control.login.LoginControl;
   import control.prompt.PromptWindowControl;
   import control.ui.UILoginControl;
   import data.GameData;
   import data.LogOnData;
   import data.PlatformAuthData;
   import data.ServerData;
   import data.ServerList;
   import event.SocketEvent;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import net.AbsNetControl;
   import net.BufferFactory;
   import net.FlSocket;
   import net.SendData;
   import net.SocketsBuffControl;
   import net.protocol.logon.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   import utils.ConnectLog;
   import utils.HashMap;
   
   public class NetLoginControl extends AbsNetControl
   {
      
      private static const PACKAGE_STR:String = "control.net.NetLoginControl";
      
      private static var g_instance:NetLoginControl;
      
      private static const LOGIN_TIME_OUT:int = 65000;
      
      private var m_loginSock:FlSocket = null;
      
      private var decryptFunction:Function;
      
      private var encryptFunction:Function;
      
      private var passWord:String;
      
      private var userName:String;
      
      private var isConnectBGP:Boolean = false;
      
      private var currServerAddr:ServerData;
      
      public var m_startConnTime:int;
      
      public var m_connTime:int;
      
      public var m_getSvrListTime:int;
      
      public var m_selSvrTime:int;
      
      public var m_gameStartTime:int;
      
      private var m_retryCount:int = 0;
      
      public var m_isVerifyFinish:Boolean = false;
      
      private var m_arrUsrLSAddr:Array = [];
      
      private var m_mapUsrLSAddr:HashMap = new HashMap();
      
      private var m_stopPingWhenSelectServer:Boolean;
      
      public function NetLoginControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : NetLoginControl
      {
         if(g_instance == null)
         {
            g_instance = new NetLoginControl();
            SendData.g_netLogin = g_instance;
         }
         return g_instance;
      }
      
      public function getLoginTimeStr() : String
      {
         return (m_getSvrListTime - m_startConnTime).toString() + " 毫秒";
      }
      
      public function getLoginConnStr() : String
      {
         return (m_connTime - m_startConnTime).toString() + " 毫秒";
      }
      
      public function getGameStartTimeStr() : String
      {
         return (m_gameStartTime - m_selSvrTime).toString() + " 毫秒";
      }
      
      private function init() : void
      {
      }
      
      private function initSock() : void
      {
         m_loginSock = new FlSocket();
         m_loginSock.timeout = 3000;
         m_loginSock.addEventListener("socketConnSuccess",onSuccess);
         m_loginSock.addEventListener("socketReadData",onReadData);
         m_loginSock.addEventListener("socketClose",onClose);
         m_loginSock.addEventListener("socketIoError",onIOError);
         m_loginSock.addEventListener("socketSecurityError",onSecurityError);
         m_loginSock.addEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         decryptFunction = NetGameControl.getInstance().decrypt;
         encryptFunction = NetGameControl.getInstance().encrypt;
      }
      
      private function release() : void
      {
         if(m_loginSock == null)
         {
            return;
         }
         m_loginSock.removeEventListener("socketConnSuccess",onSuccess);
         m_loginSock.removeEventListener("socketReadData",onReadData);
         m_loginSock.removeEventListener("socketClose",onClose);
         m_loginSock.removeEventListener("socketIoError",onIOError);
         m_loginSock.removeEventListener("socketSecurityError",onSecurityError);
         m_loginSock.removeEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         m_loginSock = null;
      }
      
      public function connect(param1:ServerData) : void
      {
         var _loc2_:String = null;
         initSock();
         UnicomRateCount.GetInstance().SetHostAndPort(param1.ip,param1.port);
         UnicomRateCount.GetInstance().SetTimerToSendError(202,param1.ip,param1.port,UnicomRateCount.GetInstance().dOverTime);
         m_loginSock.connect(param1.ip,param1.port);
         trace("连接登录服务器",param1.ip,"port",param1.port,"++++++++");
         ConnectLog.getInstance().writeLog("连接登录服务器" + param1.ip + " port:" + param1.port);
         if(!ReconnectStateData.isReconnect)
         {
            if(m_retryCount == 0)
            {
               LoginControl.getInstance().showLoginProcessMsg("开始连接登录服务器...");
               ConnectLog.getInstance().writeLog("开始连接登录服务器.");
            }
            else
            {
               _loc2_ = "自动重连 " + m_retryCount.toString() + " ...";
               LoginControl.getInstance().showLoginProcessMsg(_loc2_);
               ConnectLog.getInstance().writeLog(_loc2_);
            }
         }
         this.m_startConnTime = getTimer();
      }
      
      override public function sendLoginData(param1:ByteArray) : void
      {
         if(!m_loginSock)
         {
            UnicomRateCount.GetInstance().StopTimerByErrorCode(211);
            UnicomRateCount.GetInstance().StopTimerByErrorCode(212);
            LogManager.logTrace("control.net.NetLoginControl","发送数据失败，与登录服务器断开连接。");
            return;
         }
         if(m_loginSock.connected)
         {
            encryptFunction(param1);
            m_loginSock.sendData(param1);
         }
      }
      
      public function close() : void
      {
         if(m_loginSock.connected)
         {
            m_loginSock.close();
         }
      }
      
      private function genLoginsvrAddr(param1:String) : ServerData
      {
         var _loc2_:int = 0;
         if(m_retryCount == 2)
         {
            return genBGPAddr();
         }
         var _loc3_:ServerData = new ServerData();
         if(param1 == "siga1985")
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = genLSAddrIndex();
         }
         _loc3_.ip = ServerList.loginList[_loc2_].Ip;
         _loc3_.port = ServerList.loginList[_loc2_].Port;
         ConnectLog.getInstance().writeLog("开始连接登录服务器[" + _loc2_.toString() + "]: " + _loc3_.ip + ":" + _loc3_.port);
         return _loc3_;
      }
      
      private function genBGPAddr() : ServerData
      {
         var _loc1_:ServerData = new ServerData();
         var _loc2_:Array = [];
         _loc2_.push(17101);
         _loc2_.push(17102);
         _loc2_.push(17103);
         _loc2_.push(17104);
         _loc2_.push(17105);
         _loc2_.push(17106);
         _loc2_.push(17107);
         _loc2_.push(17108);
         _loc2_.push(17109);
         var _loc3_:int = int(Math.random() * 1000) % _loc2_.length;
         _loc1_.ip = "115.182.52.226";
         _loc1_.port = _loc2_[_loc3_];
         isConnectBGP = true;
         UnicomRateCount.GetInstance().SendNetErrorLog(601,0,"0","115.182.52.226",_loc1_.port);
         ConnectLog.getInstance().writeLog("开始BGP连接: " + _loc1_.ip + ":" + _loc1_.port);
         return _loc1_;
      }
      
      private function genLSAddrIndex() : int
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(ServerList.loginList.length == 1)
         {
            return 0;
         }
         var _loc1_:int = Math.abs(PlatformAuthData.uid);
         var _loc2_:int = int(ServerList.loginList.length);
         _loc3_ = _loc1_ % _loc2_;
         if(_loc3_ < _loc2_)
         {
            return _loc3_;
         }
         if(m_mapUsrLSAddr.size() == 0)
         {
            _loc3_ = _loc5_ = int(Math.random() * 1000) % ServerList.loginList.length;
            m_mapUsrLSAddr.put(_loc3_,true);
            return _loc3_;
         }
         _loc4_ = 0;
         while(_loc4_ < ServerList.loginList.length)
         {
            if(!m_mapUsrLSAddr.containsKey(_loc4_))
            {
               m_mapUsrLSAddr.put(_loc4_,true);
               return _loc4_;
            }
            _loc4_++;
         }
         if(LoadingConf.g_insideVer)
         {
            return 0;
         }
         return int(ServerList.loginList.length * Math.random());
      }
      
      public function autoConnect(param1:String = "", param2:String = "") : void
      {
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(param1 != "")
         {
            this.userName = param1;
         }
         if(param2 != "")
         {
            this.passWord = param2;
         }
         var _loc4_:ServerData;
         currServerAddr = _loc4_ = genLoginsvrAddr(param1);
         if(LoadingConf.g_isMobile && Boolean(LoadingConf.g_forceSetup))
         {
            _loc5_ = "登陆器有更新，请到Q群下载最新安装包，安装后才可以正常游戏。";
            _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4);
            _loc3_.yesLabel = "确定";
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else
         {
            this.connect(_loc4_);
         }
      }
      
      private function addTimerPing() : void
      {
         var _loc1_:int = 60;
         if(_loc1_ < 30)
         {
            _loc1_ = 30;
         }
         TimeManage.getInstance().add(_loc1_ * 1000,pingStep);
      }
      
      public function pingStep() : void
      {
         var _loc1_:ByteArray = null;
         if(!m_stopPingWhenSelectServer)
         {
            _loc1_ = BufferFactory.createBufferEx(36874);
            this.sendLoginData(_loc1_);
         }
      }
      
      private function onSuccess(param1:SocketEvent) : void
      {
         m_connTime = getTimer();
         ConnectLog.getInstance().writeLog("连接登录服务器 success");
         if(isConnectBGP)
         {
            UnicomRateCount.GetInstance().SendNetErrorLog(603,0,"0",currServerAddr.ip,currServerAddr.port);
         }
         else
         {
            UnicomRateCount.GetInstance().StopTimerByErrorCode(202);
         }
         LoginControl.getInstance().showLoginProcessMsg("连接登录服务器成功...");
         LogManager.logTrace("control.net.NetLoginControl","连接Loing服务器连接 " + FlSocket(param1.currentTarget).HOST + " 成功");
         if(ReconnectStateData.isReconnect)
         {
            ConnectLog.getInstance().writeLog("连接登录服务器 success  step reconnet");
            reLogin();
            return;
         }
         ConnectLog.getInstance().writeLog("连接登录服务器 success  g_loginType =" + GameData.g_loginType);
         if(GameData.g_loginType == 0)
         {
            login();
         }
         else
         {
            Send.sendGustLogin();
         }
      }
      
      private function login() : void
      {
         var ba:ByteArray;
         var _uid:int;
         var _token:String;
         var delayLogin:Function;
         var delayTime:int;
         if(PlatformAuthData.uid == 0)
         {
            if(MD5.hash(LogOnData.userName) != staticCFG.userNameMD5)
            {
               return;
            }
         }
         UnicomRateCount.GetInstance().SetTimerToSendError(211,"",0,2000);
         ba = BufferFactory.createBufferEx(2313);
         ConnectLog.getInstance().writeLog("发送验证消息.");
         LoginControl.getInstance().showLoginProcessMsg("正在请求服务器数据，请稍候...",true);
         if(PlatformAuthData.uid == 0)
         {
            ba.writeUnsignedInt(LogOnData.time);
            _uid = LogOnData.uid;
            ba.writeInt(_uid);
            ba.writeUTF(LogOnData.userName);
            _token = LogOnData.token;
            ba.writeUTF(LogOnData.token);
            ba.writeInt(LogOnData.limit);
            ba.writeUnsignedInt(0);
            trace("LogOnData.token:" + LogOnData.token);
         }
         else
         {
            ba.writeUnsignedInt(int(PlatformAuthData.time / 1000));
            ba.writeInt(PlatformAuthData.uid);
            ba.writeUTF(PlatformAuthData.username);
            ba.writeUTF(PlatformAuthData.sig);
            ba.writeInt(PlatformAuthData.fcm);
            ba.writeUnsignedInt(1);
            ba.writeInt(PlatformAuthData.show);
            ba.writeUTF(PlatformAuthData.time.toString());
            ba.writeUTF(decodeURIComponent(PlatformAuthData.url));
            ba.writeInt(1);
            trace("PlatformAuthData.sig:" + PlatformAuthData.sig);
         }
         delayLogin = function():void
         {
            sendLoginData(ba);
            addTimerPing();
            TimeManage.getInstance().remove(delayLogin);
         };
         delayTime = Math.random() * 1000 + 500;
         trace("延迟登录：" + delayTime);
         TimeManage.getInstance().add(delayTime,delayLogin);
      }
      
      public function reLogin() : void
      {
         ConnectLog.getInstance().writeLog("reconnet uid1 = " + LogOnData.uid);
         ConnectLog.getInstance().writeLog("reconnet userName = " + LogOnData.userName);
         ConnectLog.getInstance().writeLog("reconnet reconnectToken = " + LogOnData.reconnectToken);
         var _loc1_:String = MD5.hash(LogOnData.userName);
         UnicomRateCount.GetInstance().SetTimerToSendError(211,"",0,2000);
         PromptControl.getInstance().debugText("开始断线重连");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2318);
         trace("断线重连信息：",LogOnData.uid,LogOnData.userName,LogOnData.reconnectToken,LogOnData.limit);
         _loc2_.writeInt(LogOnData.uid);
         _loc2_.writeUTF(LogOnData.userName);
         _loc2_.writeUTF(LogOnData.reconnectToken);
         _loc2_.writeInt(LogOnData.limit);
         this.sendLoginData(_loc2_);
         addTimerPing();
      }
      
      private function onReadData(param1:SocketEvent) : void
      {
         ConnectLog.getInstance().writeLog("接受到登录服务器数据.");
         SocketsBuffControl.getInstance().addData(param1.Parameter);
      }
      
      private function onClose(param1:SocketEvent) : void
      {
         ConnectLog.getInstance().writeLog("登录服务器连接断开.");
         trace("与登录服务器断开连接。");
         LogManager.logTrace("control.net.NetLoginControl","登录登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 断开");
         if(ServerList.gameserToken.length == 0)
         {
            if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
            {
               AdvertiseControl.returnLogin();
            }
            else
            {
               UnicomRateCount.GetInstance().SendNetErrorLog(402);
               UILoginControl.getInstance().showLoginSvrCloseView();
            }
         }
      }
      
      private function Reconnect() : Boolean
      {
         if(m_retryCount < 3)
         {
            ConnectLog.getInstance().writeLog("重连" + m_retryCount.toString());
            m_retryCount += 1;
            this.release();
            this.init();
            this.autoConnect();
            return true;
         }
         return false;
      }
      
      private function onSecurityError(param1:SocketEvent) : void
      {
         ConnectLog.getInstance().writeLog("登录服务器安全错误.");
         UnicomRateCount.GetInstance().StopTimerByErrorCode(202);
         if(Reconnect())
         {
            return;
         }
         UnicomRateCount.GetInstance().SendNetErrorLog(201);
         LoginControl.getInstance().showLoginProcessMsg("与登录服务器连接出现错误...");
         LogManager.logTrace("control.net.NetLoginControl","登录登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 错误!!!");
         UILoginControl.getInstance().showLoginSvrIOErrView();
      }
      
      private function onIOError(param1:SocketEvent) : void
      {
         ConnectLog.getInstance().writeLog("登录服务器IO错误.");
         UnicomRateCount.GetInstance().StopTimerByErrorCode(202);
         if(Reconnect())
         {
            return;
         }
         UnicomRateCount.GetInstance().SendNetErrorLog(201);
         LoginControl.getInstance().showLoginProcessMsg("与登录服务器连接出现错误...");
         LogManager.logTrace("control.net.NetLoginControl","登录登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 错误!!!");
         UILoginControl.getInstance().showLoginSvrIOErrView();
      }
      
      private function onTimeOut(param1:SocketEvent) : void
      {
         ConnectLog.getInstance().writeLog("与登录服务器连接超时...");
         if(Reconnect())
         {
            return;
         }
         LoginControl.getInstance().showLoginProcessMsg("与登录服务器连接超时...");
         LogManager.logTrace("control.net.NetLoginControl","登录登录服务器连接 " + FlSocket(param1.currentTarget).HOST + " 超时");
      }
      
      public function stopPingWhenSelectServer() : void
      {
         this.m_stopPingWhenSelectServer = true;
      }
   }
}

