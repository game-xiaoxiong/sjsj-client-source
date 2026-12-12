package newFunc.beastWordMap.normalActivity
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class BeastNormalActivityPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_taskPanel:TaskPanel;
      
      private var m_exchangePanel:ExchangPanel;
      
      private var m_rankPanel:RankPanel;
      
      private var m_currentPage:int = 1;
      
      public function BeastNormalActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 40;
         m_mainView.y = 20;
         m_taskPanel = new TaskPanel(m_mainView["fla_BeastTask"] as MovieClip);
         m_exchangePanel = new ExchangPanel(m_mainView["fla_BeastExchange"] as MovieClip);
         m_rankPanel = new RankPanel(m_mainView["fla_BeastRank"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.setButtonVisible(3,false);
         m_tabBar.addEventListener("itemClick",onItemClick);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BeastNormalActivity";
         mainViewClass = "BeastNormalActivityPanel";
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
         update();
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
               m_taskPanel.visible = true;
               m_exchangePanel.visible = false;
               m_rankPanel.visible = false;
               break;
            case 1:
               m_taskPanel.visible = false;
               m_exchangePanel.visible = true;
               m_rankPanel.visible = false;
               break;
            case 2:
               m_taskPanel.visible = false;
               m_exchangePanel.visible = false;
               m_rankPanel.visible = true;
         }
         m_taskPanel.update();
         m_exchangePanel.update();
         m_rankPanel.update();
      }
   }
}

