package func.latestActivity
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   
   public class LatestActivityControl
   {
      
      private static var m_instance:LatestActivityControl;
      
      private var m_latestActivityPanel:LatestActivityPanel;
      
      public function LatestActivityControl()
      {
         super();
      }
      
      public static function getInstance() : LatestActivityControl
      {
         if(m_instance == null)
         {
            m_instance = new LatestActivityControl();
         }
         return m_instance;
      }
      
      public function openLatestActivityPanel() : void
      {
         if(m_latestActivityPanel == null)
         {
            m_latestActivityPanel = new LatestActivityPanel();
         }
         if(!m_latestActivityPanel.isPopUp)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.HotActivity]));
            m_latestActivityPanel.show();
            m_latestActivityPanel.move(80,0);
         }
      }
      
      public function closeLatestActivityPanel() : void
      {
         if(m_latestActivityPanel != null && Boolean(m_latestActivityPanel.isPopUp))
         {
            m_latestActivityPanel.show();
         }
      }
   }
}

