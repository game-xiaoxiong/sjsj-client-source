package ui.customerService
{
   import control.load.IProxyMsg;
   import control.pass.PassControl;
   import data.DataChatMsg;
   import ui.PopUpControl;
   import ui.mainUI.MainUIContorl;
   import ui.uiLoad.base.AbsControlWithProgress;
   
   public class CustomerServiceControl extends AbsControlWithProgress
   {
      
      private static var m_instance:CustomerServiceControl;
      
      private var m_mainPanel:CustomerServicePanel;
      
      public function CustomerServiceControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例获取");
         }
      }
      
      public static function getInstance() : CustomerServiceControl
      {
         if(!m_instance)
         {
            m_instance = new CustomerServiceControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         loadSwf("CustomService_RES");
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         m_mainPanel = new CustomerServicePanel();
         super.resetResource(param1);
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(m_isLoad)
         {
            init();
            m_isLoad = false;
         }
         if(m_isCompleted == false)
         {
            return;
         }
         if(!m_mainPanel.isPopUp)
         {
            PopUpControl.addPopUp(m_mainPanel);
            m_mainPanel.openInit();
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_isCompleted)
         {
            return;
         }
         if(m_mainPanel.isPopUp)
         {
            PopUpControl.removePopUp(m_mainPanel);
         }
      }
      
      public function addContent(param1:DataChatMsg) : void
      {
         if(!m_mainPanel)
         {
            return;
         }
         m_mainPanel.setProdata(param1);
      }
      
      public function isOpenPanel() : void
      {
         if(!(m_mainPanel && m_mainPanel.isPopUp))
         {
            MainUIContorl.getInstance().hasGMInfo();
            PassControl.getInstance().updateCommonAreaView();
         }
      }
      
      public function test() : void
      {
      }
   }
}

