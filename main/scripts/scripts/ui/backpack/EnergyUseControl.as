package ui.backpack
{
   import module.ModuleWithProgressBar;
   import ui.PopUpControl;
   
   public class EnergyUseControl extends ModuleWithProgressBar implements IEnergyUseControl
   {
      
      private static var m_instance:EnergyUseControl;
      
      private var m_panel:EnergyUsePanel;
      
      private var m_buyPanel:EnergyBuyPanel;
      
      private var m_isOpenBuyPanel:Boolean;
      
      public function EnergyUseControl()
      {
         super();
      }
      
      public static function getInstance() : EnergyUseControl
      {
         if(!m_instance)
         {
            m_instance = new EnergyUseControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         loadSwf("EnergyUse_Res");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_panel = new EnergyUsePanel();
         if(m_isOpen)
         {
            openPanel();
         }
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_panel)
         {
            init();
            return;
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_panel.openInit();
            m_panel.move(260,0);
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_panel)
         {
            return;
         }
         if(m_panel.isPopUp)
         {
            PopUpControl.removePopUp(m_panel);
         }
      }
   }
}

