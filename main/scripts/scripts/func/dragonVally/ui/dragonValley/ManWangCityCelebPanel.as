package func.dragonVally.ui.dragonValley
{
   import flash.display.MovieClip;
   import func.dragonVally.DragonVallyModule;
   import func.dragonVally.ui.dragonValley.dragonMedal.TabPageDragonMedal;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class ManWangCityCelebPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_QiYuanPanel:TabPageDragonMedal;
      
      private var m_ExchangePanel:TabPageDragonExchange;
      
      public function ManWangCityCelebPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = -60;
         m_mainView.y = 10;
         m_QiYuanPanel = new TabPageDragonMedal(m_mainView["fla_mcDragonMedal"] as MovieClip);
         m_ExchangePanel = new TabPageDragonExchange(m_mainView["fla_mcBeibiExchange"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnDragonMedal"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnBeibiExchange"]);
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
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DragonValley";
         mainViewClass = "DragonValley_MainView_Mc";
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
         this.update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         DragonVallyModule.getInstance().m_currentIndex = m_currentPage;
         switch(m_currentPage - 1)
         {
            case 0:
               m_QiYuanPanel.visible = true;
               m_ExchangePanel.visible = false;
               m_QiYuanPanel.update();
               break;
            case 1:
               m_QiYuanPanel.visible = false;
               m_ExchangePanel.visible = true;
               m_ExchangePanel.update();
         }
      }
   }
}

