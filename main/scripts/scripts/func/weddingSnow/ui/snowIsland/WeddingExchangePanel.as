package func.weddingSnow.ui.snowIsland
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonWindow;
   
   public class WeddingExchangePanel extends CommonWindow
   {
      
      private var m_switchPage:CommonAnnounceTabPage;
      
      private var m_subPage1:WeddingExchangeSub1;
      
      public function WeddingExchangePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_switchPage = new CommonAnnounceTabPage(m_mainView,this,0);
         m_subPage1 = new WeddingExchangeSub1(m_switchPage.getSubPage(1),this,1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingIslandExchange";
         mainViewClass = "WeddingIslandExchange_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         m_switchPage.setTabPageIndex(1);
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_subPage1.abs_update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

