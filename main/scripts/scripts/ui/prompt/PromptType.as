package ui.prompt
{
   public class PromptType
   {
      
      public static const LOGIN_CAN_NOT_EMPTY:int = 0;
      
      public static const LOGIN_NAME_NOT_EMPTY:int = 1;
      
      public static const LOGIN_CREATE_IS_FAIL:int = 2;
      
      public static const LOGIN_DEL_IS_FAIL:int = 3;
      
      public static const LOAD_GAME_IS_FAIL:int = 4;
      
      public static const LOGIN_GAME_NOT_POWER:int = 5;
      
      public static const DATA_INIT_IS_FAIL:int = 10012;
      
      public static const GAME_SOCKET_IS_BREAK:int = 1300;
      
      public static const GAME_SOCKET_NOT_CONNECTED:int = 1301;
      
      public static const CHAT_SOCKET_NOT_CONNECTED:int = 1304;
      
      public static const SOCKET_CONNECT_TIMEOUT:int = 1306;
      
      public static const LOGIN_ACCOUNT_PWD_ERROR:int = 10000;
      
      public function PromptType()
      {
         super();
      }
   }
}

