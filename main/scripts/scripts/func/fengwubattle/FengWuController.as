package func.fengwubattle
{
   import func.delayMsg.DelayMsgControl;
   
   public class FengWuController
   {
      
      private static var g_instance:FengWuController;
      
      private var m_panel:FengWuResultPanel;
      
      private var m_fengwuData:FengWuData;
      
      public function FengWuController()
      {
         super();
         m_fengwuData = new FengWuData();
      }
      
      public static function getInstance() : FengWuController
      {
         if(!g_instance)
         {
            g_instance = new FengWuController();
         }
         return g_instance;
      }
      
      public function get fengwuData() : FengWuData
      {
         return m_fengwuData;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FengWuResultPanel();
         }
         m_panel.readyToUpdateWhenMainData();
         m_panel.show();
      }
      
      public function receiveFengWuData(param1:int, param2:int, param3:int) : void
      {
         m_fengwuData.rank = param1;
         m_fengwuData.baseNum = param2;
         m_fengwuData.extNum = param3;
         DelayMsgControl.getInstance().pushOutSceneCallback(openPanel);
      }
   }
}

