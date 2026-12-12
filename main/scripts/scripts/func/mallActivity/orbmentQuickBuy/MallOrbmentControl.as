package func.mallActivity.orbmentQuickBuy
{
   public class MallOrbmentControl
   {
      
      private static var g_instance:MallOrbmentControl;
      
      private var m_panel:MallOrbmentPanel;
      
      public function MallOrbmentControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initPanel();
      }
      
      public static function getInstance() : MallOrbmentControl
      {
         if(!g_instance)
         {
            g_instance = new MallOrbmentControl();
         }
         return g_instance;
      }
      
      private function initPanel() : void
      {
         m_panel = new MallOrbmentPanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_panel.move(40,0);
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.updateOrbment();
         }
      }
      
      public function closePanel() : void
      {
         if(!m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openOrClosePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
         else
         {
            openPanel();
         }
      }
   }
}

