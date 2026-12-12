package func.sportGameThird
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonWindow;
   
   public class SportGameMallPanel extends CommonWindow
   {
      
      private var m_announcePage:CommonAnnounceTabPage;
      
      private var m_subMallBg:SportGameSubBg;
      
      private var m_subMallFashion:SportGameSubFashion;
      
      public function SportGameMallPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_announcePage = new CommonAnnounceTabPage(m_mainView,this,0);
         m_subMallBg = new SportGameSubBg(m_announcePage.getSubPage(1),this,1);
         m_subMallFashion = new SportGameSubFashion(m_announcePage.getSubPage(2),this,2);
         m_announcePage.setTabPageIndex(1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameMall";
         mainViewClass = "SportGameMall_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

