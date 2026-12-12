package ui.buyMagpie
{
   import control.load.IProxyMsg;
   import ui.PopUpControl;
   import ui.uiLoad.base.AbsControlWithProgress;
   
   public class BuyMagpieControl extends AbsControlWithProgress
   {
      
      private static var m_instance:BuyMagpieControl;
      
      private var m_viewPanel:BuyMagpiePanel;
      
      public function BuyMagpieControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例获取");
         }
      }
      
      public static function getInstance() : BuyMagpieControl
      {
         if(!m_instance)
         {
            m_instance = new BuyMagpieControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         loadSwf("BuyMagpie_RES");
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         m_viewPanel = new BuyMagpiePanel();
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
         if(!m_viewPanel.isPopUp)
         {
            PopUpControl.addPopUp(m_viewPanel);
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_isCompleted)
         {
            return;
         }
         if(m_viewPanel.isPopUp)
         {
            PopUpControl.removePopUp(m_viewPanel);
         }
      }
      
      public function updateGold() : void
      {
         m_viewPanel.updateGold();
      }
   }
}

