package net
{
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class SendData
   {
      
      public static var g_netGame:AbsNetControl;
      
      public static var g_netChat:AbsNetControl;
      
      public static var g_netLogin:AbsNetControl;
      
      public static var g_netLog:AbsNetControl;
      
      private static var m_timestamp:int;
      
      private static const PACKAGE_STR:String = "net.SendData";
      
      public function SendData()
      {
         super();
      }
      
      public static function sendGameData(param1:ByteArray, param2:Boolean = false, param3:int = 1000) : void
      {
         var _loc4_:int = 0;
         if(param2)
         {
            _loc4_ = getTimer();
            if(_loc4_ - m_timestamp < param3)
            {
               return;
            }
            m_timestamp = _loc4_;
         }
         g_netGame.sendGameData(param1);
      }
      
      public static function sendChatData(param1:ByteArray) : void
      {
         g_netChat.sendChatData(param1);
      }
      
      public static function sendLoginData(param1:ByteArray) : void
      {
         g_netLogin.sendLoginData(param1);
      }
      
      public static function sendLogData(param1:ByteArray) : void
      {
         g_netLog.sendLogData(param1);
      }
   }
}

