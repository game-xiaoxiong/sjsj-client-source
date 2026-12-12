package control
{
   import control.ui.UILoginControl;
   import module.ModuleWithProgressBar;
   import ui.PopUpControl;
   import ui.regist.PanelRegistAccount;
   
   public class RegistControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:RegistControl;
      
      private var m_panelRegist:PanelRegistAccount;
      
      public function RegistControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : RegistControl
      {
         if(m_instance)
         {
            return m_instance;
         }
         m_instance = new RegistControl();
         return m_instance;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_panelRegist = new PanelRegistAccount();
         m_panelRegist.layer = 8;
         if(m_isOpen == true)
         {
            showRegistPanel();
         }
      }
      
      override public function init() : void
      {
         loadSwf("Regist_Res");
      }
      
      public function showRegistPanel() : void
      {
         m_isOpen = true;
         if(!m_isComplete)
         {
            init();
            return;
         }
         if(m_panelRegist && !m_panelRegist.isPopUp)
         {
            PopUpControl.addPopUp(m_panelRegist);
            UILoginControl.getInstance().m_formLoginInput.showOrHide(false);
         }
      }
      
      public function closeRegistPanel() : void
      {
         if(m_panelRegist && m_panelRegist.isPopUp)
         {
            PopUpControl.removePopUp(m_panelRegist);
            UILoginControl.getInstance().m_formLoginInput.showOrHide(true);
         }
      }
      
      public function getRegistPanel() : PanelRegistAccount
      {
         return this.m_panelRegist;
      }
      
      override public function destroy() : void
      {
         if(m_panelRegist)
         {
            this.m_panelRegist.destroyBitmap();
         }
         this.m_panelRegist = null;
         m_instance = null;
      }
      
      override public function get isPopUp() : Boolean
      {
         if(this.m_panelRegist && this.m_panelRegist.isPopUp)
         {
            return true;
         }
         return false;
      }
   }
}

