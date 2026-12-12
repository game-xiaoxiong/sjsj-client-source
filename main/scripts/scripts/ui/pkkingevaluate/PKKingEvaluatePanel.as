package ui.pkkingevaluate
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.window.F_refreshWindow;
   
   public class PKKingEvaluatePanel extends F_refreshWindow
   {
      
      public function PKKingEvaluatePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         hasMask = true;
         m_barType = 2;
         moveable = false;
         super.initialize();
         m_resourceList = ["PKKingEvaluateUI"];
         m_pageClass = [PKKingEvaluateSecond,PKKingEvaluateFirst,PKKingEvaluateWinning,PKKingEvaluateExplain];
         m_pageNames = ["Second","First","Winning","Explain"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_PKKingEvaluate_MainUI") as MovieClip;
         m_mainView.x = 160;
         this.initName();
         super.createChildren();
         if(!PKKingControl.getInstance().checkCanShowCurrentMatch())
         {
            m_tabBar.buttons[2].visible = false;
            m_tabBar.buttons[3].visible = false;
         }
         m_tabBar.buttons[3].visible = false;
      }
      
      private function initName() : void
      {
      }
      
      override public function show() : void
      {
         super.show();
      }
   }
}

