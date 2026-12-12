package ui.commonComponent
{
   public class CommonNumDialogControl
   {
      
      private static var g_instance:CommonNumDialogControl;
      
      private var m_panel:CommonSelectNumDialog;
      
      public function CommonNumDialogControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initParam();
      }
      
      public static function getInstance() : CommonNumDialogControl
      {
         if(!g_instance)
         {
            g_instance = new CommonNumDialogControl();
         }
         return g_instance;
      }
      
      private function initParam() : void
      {
         m_panel = new CommonSelectNumDialog();
      }
      
      public function openDialog(param1:SelectNumDialogParam) : void
      {
         if(m_panel)
         {
            m_panel.selectDialogParam = param1;
            m_panel.show();
         }
         else
         {
            m_panel = new CommonSelectNumDialog();
         }
      }
   }
}

