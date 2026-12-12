package func.mallActivity
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   
   public class MallMainViewControl
   {
      
      private static var g_instance:MallMainViewControl;
      
      public var m_mallMainView:MallMainView;
      
      public var canTryFashion:Boolean;
      
      public function MallMainViewControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallMainViewControl是单例");
         }
      }
      
      public static function getInstance() : MallMainViewControl
      {
         if(g_instance == null)
         {
            g_instance = new MallMainViewControl();
         }
         return g_instance;
      }
      
      public function openMallMainView(param1:Boolean = false) : void
      {
         if(m_mallMainView == null)
         {
            m_mallMainView = new MallMainView();
         }
         if(!m_mallMainView.isPopUp)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Mall]));
            m_mallMainView.show();
            m_mallMainView.move(0,0);
            if(param1)
            {
               m_mallMainView.changeMainTabs(3);
            }
         }
      }
      
      public function closeMallMainView() : void
      {
         if(m_mallMainView && m_mallMainView.isPopUp)
         {
            m_mallMainView.hide();
         }
      }
      
      public function checkMallMainView() : Boolean
      {
         if(m_mallMainView && m_mallMainView.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function openToOrbment() : void
      {
         this.openToTab(2,3);
      }
      
      public function openToTab(param1:int, param2:int) : void
      {
         this.openMallMainView();
         m_mallMainView.changeMainTabs(param1);
         m_mallMainView.changeSubTabs(param2);
      }
   }
}

