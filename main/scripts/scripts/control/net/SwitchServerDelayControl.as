package control.net
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import net.protocol.switchServer.Send;
   
   public class SwitchServerDelayControl
   {
      
      private static var g_instance:SwitchServerDelayControl;
      
      private var m_waitClose:Boolean;
      
      private var m_competeServerInfo:Object;
      
      private var m_gameServerInfo:Object;
      
      private var m_linkCompeteTimer:Timer;
      
      private var m_returnGSTimer:Timer;
      
      private var m_waitType:int;
      
      public function SwitchServerDelayControl()
      {
         super();
         if(g_instance)
         {
            throw Error("SwitchServerDelayControl 是单例");
         }
      }
      
      public static function getInstance() : SwitchServerDelayControl
      {
         if(g_instance == null)
         {
            g_instance = new SwitchServerDelayControl();
         }
         return g_instance;
      }
      
      public function delayLinkCompeteServer(param1:String, param2:int, param3:int) : void
      {
         this.requestCloseSocket();
         m_competeServerInfo = {
            "ip":param1,
            "port":param2,
            "serverId":param3
         };
         m_waitType = 1;
         removeLinkCompeteTimer();
         removeGameServerTimer();
         this.setLinkCompeteTimer();
      }
      
      public function delayLinkGameServer(param1:String, param2:int) : void
      {
         this.requestCloseSocket();
         m_gameServerInfo = {
            "ip":param1,
            "port":param2
         };
         m_waitType = 2;
         removeLinkCompeteTimer();
         removeGameServerTimer();
         this.setGameServerTimer();
      }
      
      public function onLinkClose() : void
      {
         switch(m_waitType - 1)
         {
            case 0:
               this.startConnectCompete();
               break;
            case 1:
               this.startReturnGS();
         }
         this.m_waitClose = false;
      }
      
      public function onLinkSuccess() : void
      {
         this.m_waitClose = false;
      }
      
      private function removeLinkCompeteTimer() : void
      {
         if(m_linkCompeteTimer)
         {
            m_linkCompeteTimer.removeEventListener("timerComplete",onLinkCompeteTimer);
            m_linkCompeteTimer.stop();
            m_linkCompeteTimer = null;
         }
      }
      
      private function setLinkCompeteTimer() : void
      {
         if(!m_linkCompeteTimer)
         {
            m_linkCompeteTimer = new Timer(2000,1);
            m_linkCompeteTimer.addEventListener("timerComplete",onLinkCompeteTimer);
            m_linkCompeteTimer.start();
         }
      }
      
      private function onLinkCompeteTimer(param1:TimerEvent) : void
      {
         this.startConnectCompete();
      }
      
      public function startConnectCompete() : void
      {
         m_waitType = 0;
         if(m_competeServerInfo)
         {
            NetGameControl.getInstance().newConnect(m_competeServerInfo["ip"],m_competeServerInfo["port"],4,m_competeServerInfo["serverId"]);
            m_competeServerInfo = null;
         }
         this.removeLinkCompeteTimer();
      }
      
      private function removeGameServerTimer() : void
      {
         if(m_returnGSTimer)
         {
            m_returnGSTimer.removeEventListener("timerComplete",onReturnGSTimer);
            m_returnGSTimer.stop();
            m_returnGSTimer = null;
         }
      }
      
      private function setGameServerTimer() : void
      {
         if(!m_returnGSTimer)
         {
            m_returnGSTimer = new Timer(2000,1);
            m_returnGSTimer.addEventListener("timerComplete",onReturnGSTimer);
            m_returnGSTimer.start();
         }
      }
      
      private function onReturnGSTimer(param1:TimerEvent) : void
      {
         this.startReturnGS();
      }
      
      public function startReturnGS() : void
      {
         m_waitType = 0;
         if(m_gameServerInfo)
         {
            NetGameControl.getInstance().linkReturn(m_gameServerInfo["ip"],m_gameServerInfo["port"]);
            m_gameServerInfo = null;
         }
         this.removeGameServerTimer();
      }
      
      private function requestCloseSocket() : void
      {
         Send.requestCloseConnect();
         m_waitClose = true;
      }
      
      public function get waitClose() : Boolean
      {
         return m_waitClose;
      }
   }
}

