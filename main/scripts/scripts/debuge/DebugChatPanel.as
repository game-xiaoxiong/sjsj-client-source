package debuge
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.text.F_limitNumberInput;
   import uiComponent.text.F_textInput;
   import uiComponent.window.F_window;
   
   public class DebugChatPanel extends F_window
   {
      
      private var m_input:F_textInput;
      
      private var m_sendCD:F_limitNumberInput;
      
      private var m_start:F_button;
      
      private var m_stop:F_button;
      
      public function DebugChatPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         this.m_barType = 2;
         super.initialize();
         m_resourceList = ["Debug_Chat_Res"];
         this.x = 30;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Chat_AutoSend") as MovieClip;
         m_sendCD = new F_limitNumberInput(m_mainView["fla_textSendCD"]);
         m_sendCD.limitMaxNum = 999999999;
         m_input = new F_textInput(m_mainView["fla_textInput"]);
         m_start = new F_button(m_mainView["fla_btnStart"]);
         m_stop = new F_button(m_mainView["fla_btnStop"]);
         m_start.addEventListener("click",onStartClick);
         m_stop.addEventListener("click",onStopClick);
         this.addEventListener("keyDown",onKeyDown);
         super.createChildren();
         initData();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function initData() : void
      {
         m_input.text = "PK得分正在进行之中！！众魏国之士需当奋勇杀敌！！就在现在，让我们创造奇迹！！超越蜀国！！";
         m_sendCD.text = "300000";
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         DebugChat.getInstance().resetData();
         this.m_start.enabled = false;
         this.m_stop.enabled = true;
      }
      
      private function onStopClick(param1:MouseEvent) : void
      {
         DebugChat.getInstance().stop();
         this.m_stop.enabled = false;
         this.m_start.enabled = true;
      }
      
      public function getSendCD() : int
      {
         return int(m_sendCD.text);
      }
      
      public function getText() : String
      {
         return m_input.text;
      }
   }
}

