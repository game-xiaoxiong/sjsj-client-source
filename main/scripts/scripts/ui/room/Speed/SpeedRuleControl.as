package ui.room.Speed
{
   public class SpeedRuleControl
   {
      
      private static var m_instance:SpeedRuleControl;
      
      private var m_speedRulePanel:SpeedRulePanel;
      
      public function SpeedRuleControl()
      {
         super();
      }
      
      public static function getInstance() : SpeedRuleControl
      {
         if(m_instance == null)
         {
            m_instance = new SpeedRuleControl();
         }
         return m_instance;
      }
      
      public function openSpeedRulePanel() : void
      {
         if(m_speedRulePanel == null)
         {
            m_speedRulePanel = new SpeedRulePanel();
         }
         if(!m_speedRulePanel.isPopUp)
         {
            m_speedRulePanel.show();
            m_speedRulePanel.move(350,140);
         }
      }
      
      public function closeSpeedRulePanel() : void
      {
         if(m_speedRulePanel != null && Boolean(m_speedRulePanel.isPopUp))
         {
            m_speedRulePanel.show();
         }
      }
   }
}

