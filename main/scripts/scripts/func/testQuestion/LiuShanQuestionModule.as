package func.testQuestion
{
   public class LiuShanQuestionModule
   {
      
      private static var g_instance:LiuShanQuestionModule;
      
      private var m_panel:LiuShanQuestionPanel;
      
      public function LiuShanQuestionModule()
      {
         super();
      }
      
      public static function getInstance() : LiuShanQuestionModule
      {
         if(!g_instance)
         {
            g_instance = new LiuShanQuestionModule();
         }
         return g_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new LiuShanQuestionPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
   }
}

