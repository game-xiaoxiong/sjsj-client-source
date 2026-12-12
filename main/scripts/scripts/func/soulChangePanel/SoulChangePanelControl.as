package func.soulChangePanel
{
   import ui.backpack.BackpackControl;
   
   public class SoulChangePanelControl
   {
      
      private static var m_instance:SoulChangePanelControl;
      
      private var m_soulChangePanel:SoulChangePanel;
      
      public function SoulChangePanelControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例！");
         }
      }
      
      public static function getInstance() : SoulChangePanelControl
      {
         if(!m_instance)
         {
            m_instance = new SoulChangePanelControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_soulChangePanel)
         {
            m_soulChangePanel = new SoulChangePanel();
         }
         m_soulChangePanel.hide();
         m_soulChangePanel.show();
         BackpackControl.getInstance().closePanel();
         BackpackControl.getInstance().openPanel();
      }
   }
}

