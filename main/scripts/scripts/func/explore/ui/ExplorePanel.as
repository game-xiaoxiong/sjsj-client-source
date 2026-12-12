package func.explore.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.explore.ExploreModule;
   import uiComponent.window.F_refreshWindow;
   
   public class ExplorePanel extends F_refreshWindow
   {
      
      public static const PAGE_EXPLORE:int = 1;
      
      public static const PAGE_SPECIALTY:int = 2;
      
      public static const PAGE_CLUE:int = 3;
      
      public function ExplorePanel()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Explore_MainView_Mc") as MovieClip;
         super.createChildren();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["explore"];
         m_pageClass = [TabPageExplore,TabPageClue];
         m_pageNames = ["Explore","Clue"];
      }
      
      override public function openToPage(param1:int) : void
      {
         super.openToPage(param1);
         ExploreModule.getInstance().requestExploreData();
      }
      
      override protected function switchTab(param1:int) : void
      {
         super.switchTab(param1);
         refresh(m_curPage);
      }
      
      override public function show() : void
      {
         super.show();
         ExploreModule.getInstance().requestExploreData();
      }
   }
}

