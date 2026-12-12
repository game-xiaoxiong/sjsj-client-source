package newFunc.detectionTheft
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class DetectionTheftRankingPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_todayPanel:DetectionTheftTodayRankingPanel;
      
      private var m_yesterDayPanel:DetectionTheftYesterdayRankingPanel;
      
      public function DetectionTheftRankingPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_todayPanel = new DetectionTheftTodayRankingPanel(m_mainView["fla_mcTodayRanking"] as MovieClip);
         m_yesterDayPanel = new DetectionTheftYesterdayRankingPanel(m_mainView["fla_mcYesterdayRanking"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DetectionTheft";
         mainViewClass = "DetectionTheft_Ranking_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_todayPanel.visible = false;
               m_yesterDayPanel.visible = true;
               break;
            case 1:
               m_todayPanel.visible = true;
               m_yesterDayPanel.visible = false;
         }
         m_todayPanel.update();
         m_yesterDayPanel.update();
      }
   }
}

