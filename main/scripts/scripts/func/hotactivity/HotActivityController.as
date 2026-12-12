package func.hotactivity
{
   public class HotActivityController
   {
      
      private static var m_instance:HotActivityController;
      
      private var m_hotActivityPanel:HotActivityPanle;
      
      public function HotActivityController()
      {
         super();
      }
      
      public static function get instance() : HotActivityController
      {
         if(m_instance == null)
         {
            m_instance = new HotActivityController();
         }
         return m_instance;
      }
      
      public function onOpenPanel() : void
      {
         if(m_hotActivityPanel == null)
         {
            m_hotActivityPanel = new HotActivityPanle();
         }
         if(!m_hotActivityPanel.isPopUp)
         {
            m_hotActivityPanel.show();
         }
      }
      
      public function onClosePanel() : void
      {
         if(m_hotActivityPanel == null)
         {
            return;
         }
         m_hotActivityPanel.hide();
      }
   }
}

