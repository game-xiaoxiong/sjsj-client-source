package control.net
{
   import com.unicom.UnicomRateCount;
   import control.TimeManage;
   import data.ServerList;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.Socket;
   import flash.utils.ByteArray;
   import net.AbsNetControl;
   import net.FlSocket;
   
   public class NetLogControl extends AbsNetControl
   {
      
      private static var g_instance:NetLogControl;
      
      private var m_logSocket:Socket;
      
      private var m_connected:Boolean;
      
      private var m_offlineMsg:Array;
      
      private var m_errorCount:int;
      
      public function NetLogControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : NetLogControl
      {
         if(!g_instance)
         {
            g_instance = new NetLogControl();
         }
         return g_instance;
      }
      
      public function connect() : void
      {
         if(m_logSocket.connected == false)
         {
            m_logSocket.connect(ServerList.g_logServer.ip,ServerList.g_logServer.port);
         }
      }
      
      public function disconnect() : void
      {
         if(m_logSocket.connected)
         {
            m_connected = false;
            m_logSocket.close();
         }
      }
      
      override public function sendLogData(param1:ByteArray) : void
      {
         this.m_offlineMsg.push(param1);
      }
      
      private function checkOnce() : void
      {
         if(m_offlineMsg.length > 0)
         {
            if(!m_connected)
            {
               this.connect();
               return;
            }
            this.sendAll();
         }
      }
      
      private function sendAll() : void
      {
         var _loc1_:ByteArray = null;
         if(!m_connected)
         {
            return;
         }
         m_logSocket.endian = "littleEndian";
         while(m_offlineMsg.length > 0)
         {
            _loc1_ = m_offlineMsg.pop();
            m_logSocket.writeBytes(_loc1_,0,_loc1_.length);
            m_logSocket.flush();
         }
         this.disconnect();
      }
      
      private function init() : void
      {
         m_offlineMsg = [];
         m_logSocket = new FlSocket();
         m_logSocket.addEventListener("connect",onSuccess);
         m_logSocket.addEventListener("close",onClose);
         m_logSocket.addEventListener("ioError",onIOError);
         m_logSocket.addEventListener("securityError",onSecurityError);
         TimeManage.getInstance().add(1000,checkOnce);
      }
      
      private function onSuccess(param1:Event) : void
      {
         m_connected = true;
      }
      
      private function onClose(param1:Event) : void
      {
         m_connected = false;
      }
      
      private function errorOnce() : void
      {
         m_errorCount = m_errorCount + 1;
         if(m_errorCount > 10)
         {
            TimeManage.getInstance().remove(checkOnce);
            UnicomRateCount.GetInstance("sjsj").SendNetErrorLog(902,0,"连接平台技术中心失败",ServerList.gameIp,ServerList.gamePort);
         }
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         errorOnce();
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         errorOnce();
      }
   }
}

