package event
{
   import flash.events.Event;
   
   public class SocketEvent extends ParameterEvent
   {
      
      public static const SOCKET_CONN_SUCCESS:String = "socketConnSuccess";
      
      public static const SOCKET_CLOSE:String = "socketClose";
      
      public static const SOCKET_OVER_TIME_CLOSE:String = "SOCKET_OVER_TIME_CLOSE";
      
      public static const SOCKET_IOERROR:String = "socketIoError";
      
      public static const SOCKET_SECURITY_ERROR:String = "socketSecurityError";
      
      public static const SOCKET_READ_DATA:String = "socketReadData";
      
      public function SocketEvent(param1:String, param2:* = null)
      {
         super(param1,param2,false,false);
      }
      
      override public function clone() : Event
      {
         return new SocketEvent(type);
      }
   }
}

