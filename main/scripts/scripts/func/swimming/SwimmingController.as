package func.swimming
{
   public class SwimmingController
   {
      
      private static var m_instance:SwimmingController;
      
      private var m_panel:SwimmingPanle;
      
      private var m_swimmingData:SwimmingData;
      
      public function SwimmingController()
      {
         super();
         m_swimmingData = new SwimmingData();
      }
      
      public static function get instance() : SwimmingController
      {
         if(m_instance == null)
         {
            m_instance = new SwimmingController();
         }
         return m_instance;
      }
      
      public function onOpenPanle() : void
      {
         if(m_panel == null)
         {
            m_panel = new SwimmingPanle();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function onClosePanel() : void
      {
         if(m_panel == null)
         {
            return;
         }
         m_panel.hide();
      }
      
      public function onUpdateData() : void
      {
         if(m_panel == null)
         {
            return;
         }
         m_panel.updateData();
      }
      
      public function getXMLStrByIndex(param1:int, param2:String) : String
      {
         return m_swimmingData.getTaskXMLStr(param1,param2);
      }
      
      public function taskState(param1:int) : int
      {
         return m_swimmingData.getTaskState(param1);
      }
      
      public function taskProgress(param1:int) : int
      {
         return m_swimmingData.taskProgress(param1);
      }
      
      public function setData(param1:Array) : void
      {
         m_swimmingData.setData(param1);
         this.onUpdateData();
      }
   }
}

