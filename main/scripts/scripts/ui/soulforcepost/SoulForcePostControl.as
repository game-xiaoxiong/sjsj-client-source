package ui.soulforcepost
{
   import module.AbsModule;
   
   public class SoulForcePostControl extends AbsModule
   {
      
      private static var m_instance:SoulForcePostControl;
      
      private var m_soulForcePanel:SoulForcePostPanel;
      
      public function SoulForcePostControl()
      {
         super();
      }
      
      public static function getInstance() : SoulForcePostControl
      {
         if(m_instance == null)
         {
            m_instance = new SoulForcePostControl();
         }
         return m_instance;
      }
      
      public function openSoulForcePanel() : void
      {
         if(m_soulForcePanel == null)
         {
            m_soulForcePanel = new SoulForcePostPanel();
         }
         if(!m_soulForcePanel.isPopUp)
         {
            m_soulForcePanel.show();
            m_soulForcePanel.move(170,50);
         }
      }
      
      public function updateSoulForcePanel() : void
      {
         if(m_soulForcePanel != null && Boolean(m_soulForcePanel.isPopUp))
         {
            m_soulForcePanel.update();
         }
      }
      
      public function closeSoulForcePanel() : void
      {
         if(m_soulForcePanel != null && Boolean(m_soulForcePanel.isPopUp))
         {
            m_soulForcePanel.show();
         }
      }
   }
}

