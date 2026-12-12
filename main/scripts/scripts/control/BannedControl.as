package control
{
   import control.net.NetGameControl;
   import data.GameData;
   import data.LogOnData;
   import flash.utils.getTimer;
   import net.protocol.chat.Send;
   import ui.prompt.PromptControl;
   
   public class BannedControl
   {
      
      private static var g_instance:BannedControl;
      
      private var m_isBanned:Boolean;
      
      private var m_myIP:String;
      
      private var m_prefixStr:String;
      
      private var m_testStr:String;
      
      private var m_hasRequest:Boolean;
      
      private var m_requestCount:int;
      
      private var m_lastStamp:int;
      
      public function BannedControl()
      {
         super();
         init();
      }
      
      public static function getInstance() : BannedControl
      {
         if(!g_instance)
         {
            g_instance = new BannedControl();
         }
         return g_instance;
      }
      
      public function receiveBannedInfo(param1:Boolean, param2:String) : void
      {
         m_hasRequest = true;
         m_isBanned = param1;
         m_myIP = param2;
         initStr();
      }
      
      public function set isBanned(param1:Boolean) : void
      {
         m_isBanned = param1;
      }
      
      public function updatePrefixStr() : void
      {
         init();
         initStr();
      }
      
      private function init() : void
      {
         m_prefixStr = "sjsj|S1|" + LogOnData.userName + "|" + GameData.me.name + "|" + "127.0.0.1" + "|";
      }
      
      private function initStr() : void
      {
         m_prefixStr = "sjsj|S1|" + LogOnData.userName + "|" + GameData.me.name + "|" + m_myIP + "|";
      }
      
      public function requestInfo() : void
      {
         var _loc1_:int = 0;
         if(m_requestCount < 10)
         {
            _loc1_ = getTimer() / 1000;
            if(m_lastStamp < _loc1_ - 5)
            {
               m_lastStamp = _loc1_;
               m_requestCount = m_requestCount + 1;
               Send.requestBannedInfo();
            }
         }
      }
      
      public function sendRecord(param1:String) : void
      {
         if(!m_hasRequest)
         {
            this.requestInfo();
         }
         if(m_isBanned)
         {
            PromptControl.getInstance().autoDestroyText("你已被禁言");
            return;
         }
         if(NetGameControl.getInstance().isConnected && NetGameControl.getInstance().isDisconect == false)
         {
            Send.sendChatLog(m_prefixStr + param1 + "\r\n");
         }
         else
         {
            PromptControl.getInstance().debugText("已被T下线");
         }
      }
   }
}

