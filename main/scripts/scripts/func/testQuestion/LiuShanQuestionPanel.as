package func.testQuestion
{
   import cfg.Global;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class LiuShanQuestionPanel extends F_window
   {
      
      private var m_index:int;
      
      public function LiuShanQuestionPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["TestQuestion"];
      }
      
      override protected function createChildren() : void
      {
         this.x = 60;
         this.y = 50;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_testQuestion_Mc") as MovieClip;
         m_index = TestQuestionControl.getInstance().initPanel(m_mainView);
         super.createChildren();
         TestQuestionControl.getInstance().setPanelVisible(m_index,this.isPopUp);
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         TestQuestionControl.getInstance().setPanelVisible(m_index,true);
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         TestQuestionControl.getInstance().setPanelVisible(m_index,false);
      }
   }
}

