package control.system
{
   import flash.events.Event;
   import flash.utils.Timer;
   import net.protocol.logon.Send;
   import net.protocol.system.Send;
   
   public class SYNSystem
   {
      
      private static const PACKAGE_STR:String = "SYNSystem";
      
      private static var m_pingTimer:Timer = new Timer(15000);
      
      private static var m_idleTimer:Timer = new Timer(15000);
      
      private static var m_moveTimer:Timer = new Timer(200);
      
      public function SYNSystem()
      {
         super();
      }
      
      public static function startSYN() : void
      {
         m_pingTimer.addEventListener("timer",ping);
         m_pingTimer.start();
         ping(null);
      }
      
      public static function setMoveSYN(param1:Boolean) : void
      {
         if(param1)
         {
            m_moveTimer.addEventListener("timer",moveSYN);
            m_moveTimer.start();
         }
         else
         {
            m_moveTimer.stop();
            m_moveTimer.removeEventListener("timer",moveSYN);
         }
      }
      
      private static function moveSYN(param1:Event) : void
      {
      }
      
      private static function ping(param1:Event) : void
      {
         net.protocol.system.Send.ping1();
      }
      
      public static function setIdle(param1:Boolean) : void
      {
         if(param1)
         {
            m_idleTimer.addEventListener("timer",logonIdle);
            m_idleTimer.start();
            logonIdle(null);
         }
         else
         {
            m_idleTimer.stop();
            m_idleTimer.removeEventListener("timer",logonIdle);
         }
      }
      
      private static function logonIdle(param1:Event) : void
      {
         net.protocol.logon.Send.idle();
      }
   }
}

