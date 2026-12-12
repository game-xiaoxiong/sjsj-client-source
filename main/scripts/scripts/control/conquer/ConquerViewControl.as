package control.conquer
{
   import data.conquer.ConquerData;
   import ui.conquer.ConquerPanel;
   
   public class ConquerViewControl
   {
      
      private static var g_instance:ConquerViewControl;
      
      private var m_panel:ConquerPanel;
      
      public function ConquerViewControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("ConquerViewControl是单例");
         }
      }
      
      public static function getInstance() : ConquerViewControl
      {
         if(!g_instance)
         {
            g_instance = new ConquerViewControl();
         }
         return g_instance;
      }
      
      public function openPanel(param1:ConquerData, param2:Boolean = false, param3:Boolean = false) : void
      {
         if(!m_panel)
         {
            m_panel = new ConquerPanel();
         }
         m_panel.show();
         this.setData(param1);
         if(!param2)
         {
            m_panel.startAnimation();
         }
         else if(param3)
         {
            m_panel.playKillingAnimationAndOpen();
         }
         else
         {
            m_panel.playKillingAnimationAndClose();
         }
      }
      
      public function setData(param1:ConquerData) : void
      {
         m_panel.resetData(param1);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function panel() : ConquerPanel
      {
         if(this.m_panel == null)
         {
            throw new Error("还没有初始化m_panel");
         }
         return this.m_panel;
      }
   }
}

