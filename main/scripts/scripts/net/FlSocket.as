package net
{
   import cfg.staticCFG;
   import event.SocketEvent;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.Socket;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import myconsole.MsgTracker;
   
   public class FlSocket extends Socket
   {
      
      private const TIMER_DELAY:Number = 1000;
      
      private const PACKAGE_STR:String = "net.FlSocket";
      
      private var m_id:int;
      
      private var m_Host:String;
      
      private var m_Port:int;
      
      private var m_tmp_ba:ByteArray;
      
      private var m_tmp_ba_len:int;
      
      private var m_afreshConn:Boolean = false;
      
      private var m_timer:Timer;
      
      private var m_delay:Number = 0;
      
      private var m_packetBuffer:PacketBuffer;
      
      private var m_sendCount:int;
      
      private var m_recvCount:int;
      
      private var m_sendBytes:int;
      
      private var m_recvBytes:int;
      
      private var m_sendSN:int;
      
      public function FlSocket()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         addEventListener("connect",connectHandler);
         addEventListener("close",closeHandler);
         addEventListener("socketData",socketDataHandler);
         addEventListener("ioError",ioErrorHandler);
         addEventListener("securityError",securityErrorHandler);
         endian = "littleEndian";
         m_packetBuffer = new PacketBuffer();
         m_sendCount = 0;
         m_recvCount = 0;
         m_sendBytes = 0;
         m_recvBytes = 0;
         m_sendSN = 0;
         m_tmp_ba = new ByteArray();
      }
      
      public function get sendSN() : int
      {
         return this.m_sendSN;
      }
      
      public function set sendSN(param1:int) : void
      {
         this.m_sendSN = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
      
      public function get HOST() : String
      {
         return m_Host;
      }
      
      public function set HOST(param1:String) : void
      {
         m_Host = param1;
      }
      
      public function get PORT() : uint
      {
         return m_Port;
      }
      
      public function set PORT(param1:uint) : void
      {
         m_Port = param1;
      }
      
      override public function connect(param1:String, param2:int) : void
      {
         super.connect(param1,param2);
         m_Host = param1;
         m_Port = param2;
         if(m_delay != 0)
         {
            setTimer(true);
            return;
         }
         m_sendSN = 0;
      }
      
      override public function close() : void
      {
         if(connected)
         {
            super.close();
         }
      }
      
      public function get timerClose() : Number
      {
         return m_delay / 1000;
      }
      
      public function set timerClose(param1:Number) : void
      {
         m_delay = param1 * 1000;
      }
      
      private function timerHandler(param1:TimerEvent) : void
      {
         var _loc2_:SocketEvent = null;
         m_delay -= 1000;
         if(m_delay <= 0)
         {
            if(connected)
            {
               close();
            }
            _loc2_ = new SocketEvent("SOCKET_OVER_TIME_CLOSE");
            dispatchEvent(_loc2_);
            setTimer(false);
         }
      }
      
      private function setTimer(param1:Boolean) : void
      {
         if(param1)
         {
            m_timer = new Timer(1000);
            m_timer.start();
            m_timer.addEventListener("timer",timerHandler);
         }
         else
         {
            m_delay = 0;
            m_timer.stop();
            m_timer.removeEventListener("timer",timerHandler);
         }
      }
      
      public function get afreshConn() : Boolean
      {
         return m_afreshConn;
      }
      
      public function set afreshConn(param1:Boolean) : void
      {
         m_afreshConn = param1;
      }
      
      public function sendData(param1:ByteArray, param2:int = 0) : void
      {
         if(!connected)
         {
            if(!m_afreshConn)
            {
               return;
            }
            connect(m_Host,m_Port);
            endian = "littleEndian";
         }
         var _loc3_:int = int(param1.length);
         endian = "littleEndian";
         writeUnsignedInt(4 + _loc3_);
         writeBytes(param1,0,_loc3_);
         flush();
         if(staticCFG.debugMode == true)
         {
            if(param2 == 0)
            {
               param1.position = 0;
               MsgTracker.OnSendNetObj(param1.readShort());
            }
            else
            {
               MsgTracker.OnSendNetObj(param2);
            }
         }
         param1.position = 0;
         var _loc4_:int = param1.readShort();
      }
      
      private function socketDataHandler(param1:ProgressEvent) : void
      {
         readData();
         if(m_delay != 0)
         {
            setTimer(false);
         }
      }
      
      private function readData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ByteArray = null;
         var _loc4_:ByteArray = BufferFactory.createBuffer();
         readBytes(_loc4_,0,bytesAvailable);
         m_packetBuffer.push(_loc4_);
         m_recvBytes += _loc4_.length;
         var _loc3_:Array = m_packetBuffer.getPackets();
         _loc1_ = 0;
         while(_loc1_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc1_];
            dispatchEvent(new SocketEvent("socketReadData",_loc2_));
            m_recvCount = m_recvCount + 1;
            _loc1_++;
         }
      }
      
      private function connectHandler(param1:Event) : void
      {
         var _loc2_:SocketEvent = new SocketEvent("socketConnSuccess");
         dispatchEvent(_loc2_);
      }
      
      private function closeHandler(param1:Event = null) : void
      {
         var _loc2_:SocketEvent = new SocketEvent("socketClose");
         dispatchEvent(_loc2_);
      }
      
      private function ioErrorHandler(param1:IOErrorEvent) : void
      {
         var _loc2_:SocketEvent = new SocketEvent("socketIoError");
         dispatchEvent(_loc2_);
      }
      
      private function securityErrorHandler(param1:SecurityErrorEvent) : void
      {
         var _loc2_:SocketEvent = new SocketEvent("socketSecurityError");
         dispatchEvent(_loc2_);
      }
   }
}

