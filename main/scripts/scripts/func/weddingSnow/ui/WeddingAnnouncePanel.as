package func.weddingSnow.ui
{
   import event.GameEvent;
   import flash.display.MovieClip;
   import func.kingdom.KingdomModule;
   import func.mallActivity.MallMainViewControl;
   import func.weddingSnow.WeddingSnowControl;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonWindow;
   import ui.commonComponent.TabPageClickEvent;
   
   public class WeddingAnnouncePanel extends CommonWindow
   {
      
      public static const PANEL_DRAGON:int = 1;
      
      public static const PANEL_TREE:int = 2;
      
      public static const PANEL_INVITE:int = 3;
      
      private var m_isOpen:Boolean;
      
      private var m_subPageQiling:WeddingSubQiling;
      
      private var m_switchPage:CommonAnnounceTabPage;
      
      public function WeddingAnnouncePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_switchPage = new CommonAnnounceTabPage(m_mainView,this,0);
         m_switchPage.addEventListener("CLICK",onMouseClick);
         m_subPageQiling = new WeddingSubQiling(m_switchPage.getSubPage(1),this,1);
      }
      
      private function onMouseClick(param1:TabPageClickEvent) : void
      {
         switch(param1.fromIndex)
         {
            case 51:
               this.hide();
               KingdomModule.getInstance().openPanel();
               break;
            case 21:
            case 22:
               this.hide();
               MallMainViewControl.getInstance().openToTab(5,1);
               break;
            case 31:
               WeddingSnowControl.getInstance().openPanel(5);
               this.hide();
         }
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         if(this.m_isOpen)
         {
            this.show();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingSnow";
         mainViewClass = "WeddingSnow_MainView_Mc";
         exclusiveType = 4;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         m_subPageQiling.abs_update();
         m_switchPage.setTabPageIndex(1);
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
         m_isOpen = true;
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         m_isOpen = false;
      }
   }
}

