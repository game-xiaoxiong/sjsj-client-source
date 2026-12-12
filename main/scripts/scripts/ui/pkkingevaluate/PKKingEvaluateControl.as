package ui.pkkingevaluate
{
   import net.protocol.compete.Send;
   
   public class PKKingEvaluateControl
   {
      
      private static var m_instance:PKKingEvaluateControl;
      
      private var m_panel:PKKingEvaluatePanel;
      
      public function PKKingEvaluateControl()
      {
         super();
         Send.requestPKDanData();
      }
      
      public static function get instance() : PKKingEvaluateControl
      {
         if(m_instance == null)
         {
            m_instance = new PKKingEvaluateControl();
         }
         return m_instance;
      }
      
      public function showPKKingEvaluatePanel(param1:int = -1) : void
      {
         if(m_panel == null)
         {
            m_panel = new PKKingEvaluatePanel();
         }
         if(param1 == -1)
         {
            m_panel.show();
         }
         else
         {
            m_panel.openToPage(param1);
            m_panel.show();
         }
      }
      
      public function updatePKKingEvaluatePanel() : void
      {
         if(m_panel == null)
         {
            return;
         }
         m_panel.updateAllPage();
      }
      
      public function closePKKingEvaluatePanel() : void
      {
         if(m_panel == null)
         {
            return;
         }
         m_panel.hide();
      }
   }
}

