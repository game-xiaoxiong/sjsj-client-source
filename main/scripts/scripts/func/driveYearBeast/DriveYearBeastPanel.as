package func.driveYearBeast
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class DriveYearBeastPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_taskPanel:DriveYearBeastTreePanel;
      
      private var m_progressPanel:ShenZhangFei;
      
      private var m_passPanel:PassPanel;
      
      private var m_exchangePanel:DriveYearBeastExchangePanel;
      
      private var m_currentPage:int;
      
      private var m_btnTip:F_itemTip;
      
      public function DriveYearBeastPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 40;
         m_mainView.y = -80;
         m_passPanel = new PassPanel(m_mainView["fla_BeastPass"] as MovieClip);
         m_progressPanel = new ShenZhangFei(m_mainView["fla_BeastBigReward"] as MovieClip);
         m_exchangePanel = new DriveYearBeastExchangePanel(m_mainView["fla_BeastExchange"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         if(m_currentPage == 0)
         {
            m_tabBar.selectIndex = 1;
         }
         else
         {
            m_tabBar.selectIndex = m_currentPage;
         }
      }
      
      public function showTask() : void
      {
         showCloseButton = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DriveYearBeast";
         mainViewClass = "DriveYearBeastPanel";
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
         this.upCurrent(m_currentPage);
      }
      
      public function upCurrent(param1:int = 1) : void
      {
         m_currentPage = param1;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_passPanel.visible = true;
               m_exchangePanel.visible = false;
               m_progressPanel.visible = false;
               DriveYearBeastControl.isBuy = false;
               break;
            case 1:
               m_passPanel.visible = false;
               m_exchangePanel.visible = false;
               m_progressPanel.visible = true;
               m_progressPanel.update();
               break;
            case 2:
               m_passPanel.visible = false;
               m_exchangePanel.visible = true;
               m_progressPanel.visible = false;
         }
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_passPanel.update();
         m_exchangePanel.update();
         m_progressPanel.update();
      }
      
      public function readyFireState(param1:int) : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_progressPanel.openFireState(param1);
      }
      
      public function openProgressStory() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_progressPanel.OpenStory();
      }
      
      public function updateRewardButton() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_progressPanel.buttonGrey();
      }
   }
}

