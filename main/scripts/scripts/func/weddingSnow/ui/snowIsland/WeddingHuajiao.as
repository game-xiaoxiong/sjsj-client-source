package func.weddingSnow.ui.snowIsland
{
   import flash.display.MovieClip;
   import func.clientClue.protocal.ClientClueSend;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonWindow;
   import ui.commonComponent.TabPageClickEvent;
   
   public class WeddingHuajiao extends CommonWindow
   {
      
      private var m_switchPage:CommonAnnounceTabPage;
      
      public function WeddingHuajiao(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_switchPage = new CommonAnnounceTabPage(m_mainView,this,0);
         m_switchPage.setTabPageIndex(1);
         m_switchPage.addEventListener("CLICK",onClick);
      }
      
      private function onClick(param1:TabPageClickEvent) : void
      {
         var _loc2_:int = param1.fromIndex;
         switch(_loc2_ - 11)
         {
            case 0:
               this.hide();
               ClientClueSend.request_clue_find();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingHuajiao";
         mainViewClass = "WeddingHuajiao_MainView_mc";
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

