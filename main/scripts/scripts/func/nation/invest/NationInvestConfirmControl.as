package func.nation.invest
{
   public class NationInvestConfirmControl
   {
      
      private static var g_instance:NationInvestConfirmControl;
      
      private var m_panel:NationInvestConfirm;
      
      public function NationInvestConfirmControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : NationInvestConfirmControl
      {
         if(!g_instance)
         {
            g_instance = new NationInvestConfirmControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_panel = new NationInvestConfirm();
      }
      
      public function openPanel() : void
      {
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
   }
}

