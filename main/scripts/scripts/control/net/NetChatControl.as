package control.net
{
   import cfg.Global;
   import control.TimeManage;
   import data.*;
   import event.*;
   import flash.utils.*;
   import net.*;
   import net.protocol.chat.*;
   import ui.log.*;
   import utils.ByteArrayUtils;
   
   public class NetChatControl extends AbsNetControl
   {
      
      private static const CHAT_TIME_OUT:int = 10000;
      
      private static var g_instance:NetChatControl;
      
      private static const PACKAGE_STR:String = getQualifiedClassName(NetChatControl);
      
      private var m_reConnect:Boolean;
      
      private var m_kicked:Boolean;
      
      private var m_offMsg:Array;
      
      private var m_chatSocket:FlSocket;
      
      private var decryptFunction:Function;
      
      private var encryptFunction:Function;
      
      public var playerId:int;
      
      public var token:String;
      
      public function NetChatControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : NetChatControl
      {
         if(g_instance == null)
         {
            g_instance = new NetChatControl();
            SendData.g_netChat = g_instance;
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_chatSocket = new FlSocket();
         m_chatSocket.timeout = 10000;
         m_chatSocket.addEventListener("socketConnSuccess",onSuccess);
         m_chatSocket.addEventListener("socketReadData",onReadData);
         m_chatSocket.addEventListener("socketClose",onClose);
         m_chatSocket.addEventListener("socketIoError",onIOError);
         m_chatSocket.addEventListener("socketSecurityError",onIOError);
         m_chatSocket.addEventListener("SOCKET_OVER_TIME_CLOSE",onTimeOut);
         Global.g_LocalEvents.addEventListener("GAMETEXT_EVENT",kickHandler);
         decryptFunction = NetGameControl.getInstance().decrypt;
         encryptFunction = NetGameControl.getInstance().encrypt;
         m_reConnect = false;
         m_kicked = false;
         m_offMsg = [];
      }
      
      public function connect(param1:ServerData) : void
      {
         if(m_chatSocket.connected == false)
         {
            m_chatSocket.connect(param1.ip,param1.port);
         }
      }
      
      public function reConnect() : void
      {
         if(!NetGameControl.getInstance().isGameConnected())
         {
            m_reConnect = false;
            m_offMsg.splice(0);
            TimeManage.getInstance().remove(reConnect);
            return;
         }
         if(m_chatSocket.connected == false)
         {
            m_chatSocket.connect(ServerList.chatIp,ServerList.chatPort);
         }
      }
      
      private function genSendSn() : int
      {
         this.m_chatSocket.sendSN += 1;
         if(this.m_chatSocket.sendSN > 30000)
         {
            this.m_chatSocket.sendSN = 1;
         }
         return this.m_chatSocket.sendSN;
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
      
      override public function sendChatData(param1:ByteArray) : void
      {
         var _loc2_:ByteArray = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:ByteArray = null;
         var _loc8_:int = 0;
         if(!m_chatSocket)
         {
            return;
         }
         var _loc9_:String = "shabicaikaigua-tongtongsiquanjia";
         var _loc10_:int = _loc9_.length;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(m_chatSocket.connected)
         {
            _loc2_ = new ByteArray();
            _loc2_.endian = "littleEndian";
            _loc4_ = int(param1.position);
            param1.position = 0;
            _loc7_ = param1.readShort();
            _loc2_.writeShort(_loc7_);
            param1.position = _loc4_;
            _loc3_ = genSendCheck();
            _loc8_ = 1;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc8_ = _loc3_[_loc6_] - _loc9_.charCodeAt(_loc6_ % _loc10_) ^ _loc8_;
               _loc2_.writeByte(_loc8_);
               _loc5_ ^= _loc8_;
               _loc6_++;
            }
            _loc6_ = 2;
            while(_loc6_ < param1.length)
            {
               _loc8_ = param1[_loc6_] - _loc9_.charCodeAt((_loc6_ + _loc3_.length - 2) % _loc10_) ^ _loc8_;
               _loc2_.writeByte(_loc8_);
               _loc5_ ^= _loc8_;
               _loc6_++;
            }
            _loc2_.writeByte(_loc5_);
            m_chatSocket.sendData(_loc2_);
         }
         else if(!m_reConnect)
         {
            m_reConnect = true;
            this.m_offMsg.push(param1);
            TimeManage.getInstance().add(10,reConnect);
         }
      }
      
      public function close() : void
      {
         if(m_chatSocket.connected)
         {
            m_chatSocket.close();
         }
         if(m_reConnect)
         {
            m_reConnect = false;
            TimeManage.getInstance().remove(reConnect);
         }
      }
      
      private function addTimerPing() : void
      {
         var _loc1_:int = 60;
         if(_loc1_ < 30)
         {
            _loc1_ = 30;
         }
         TimeManage.getInstance().add(15000,pingStep);
      }
      
      private function pingStep() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(36874);
         this.sendChatData(_loc1_);
      }
      
      private function onSuccess(param1:SocketEvent) : void
      {
         var _loc2_:int = 0;
         LogManager.logTrace(PACKAGE_STR,"登录聊天服务器连接 " + FlSocket(param1.currentTarget).HOST + " 成功");
         login();
         if(m_reConnect == true)
         {
            m_reConnect = false;
            _loc2_ = 0;
            while(_loc2_ < m_offMsg.length)
            {
               this.sendChatData(this.m_offMsg[_loc2_]);
               _loc2_++;
            }
            m_offMsg.splice(0);
            TimeManage.getInstance().remove(reConnect);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("LINK_CHATSERVER_SUCCESS"));
      }
      
      private function login() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(2313);
         _loc1_.writeInt(this.playerId);
         ByteArrayUtils.writeString(_loc1_,this.token);
         this.sendChatData(_loc1_);
         addTimerPing();
      }
      
      private function onReadData(param1:SocketEvent) : void
      {
         SocketsBuffControl.getInstance().addData(param1.Parameter);
      }
      
      private function onClose(param1:SocketEvent) : void
      {
         LogManager.logTrace(PACKAGE_STR,"登录聊天服务器连接 " + FlSocket(param1.currentTarget).HOST + " 断开");
         m_reConnect = true;
         TimeManage.getInstance().remove(pingStep);
         if(m_kicked == false)
         {
            TimeManage.getInstance().add(10000 + Math.random() * 10000,reConnect);
         }
      }
      
      private function onIOError(param1:SocketEvent) : void
      {
         LogManager.logTrace(PACKAGE_STR,"登录聊天服务器连接 " + FlSocket(param1.currentTarget).HOST + " 错误!!!");
         m_reConnect = true;
         TimeManage.getInstance().remove(pingStep);
         if(m_kicked == false)
         {
            TimeManage.getInstance().add(10000 + Math.random() * 10000,reConnect);
         }
      }
      
      private function onTimeOut(param1:SocketEvent) : void
      {
         LogManager.logTrace(PACKAGE_STR,"登录聊天服务器连接 " + FlSocket(param1.currentTarget).HOST + " 超时");
      }
      
      private function kickHandler(param1:LocalEvent) : void
      {
         var _loc2_:* = param1.Parameter;
         if(10 === _loc2_)
         {
            TimeManage.getInstance().remove(reConnect);
            Global.g_LocalEvents.removeEventListener("GAMETEXT_EVENT",kickHandler);
            close();
            m_kicked = true;
         }
      }
   }
}

