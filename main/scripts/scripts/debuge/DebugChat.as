package debuge
{
   import control.TimeManage;
   import control.ui.ChatControl;
   import module.AbsModule;
   
   public class DebugChat extends AbsModule
   {
      
      private static var m_instance:DebugChat;
      
      private var m_panel:DebugChatPanel;
      
      private var m_sendCD:int;
      
      public function DebugChat()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : DebugChat
      {
         if(!m_instance)
         {
            m_instance = new DebugChat();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         m_sendCD = 10000;
      }
      
      public function resetData() : void
      {
         if(m_sendCD != m_panel.getSendCD())
         {
            m_sendCD = m_panel.getSendCD();
            TimeManage.getInstance().remove(sendChat);
            TimeManage.getInstance().add(m_sendCD,sendChat);
         }
         sendChat();
      }
      
      public function stop() : void
      {
         TimeManage.getInstance().remove(sendChat);
      }
      
      private function sendChat() : void
      {
         ChatControl.getInstance().setInputFocus();
         ChatControl.getInstance().addStr(m_panel.getText());
         ChatControl.getInstance().onEnterSend(true);
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_panel = new DebugChatPanel();
         if(m_isOpen)
         {
            openPanel();
         }
      }
      
      override public function openOrClosePanel() : void
      {
         super.openOrClosePanel();
         if(m_panel && m_panel.isPopUp)
         {
            closePanel();
         }
         else
         {
            openPanel();
         }
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_isLoading)
         {
            loadSwf("Debug_Chat_Res");
            return;
         }
         if(!m_panel)
         {
            return;
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_panel)
         {
            return;
         }
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
   }
}

