package newFunc.QixiActivity
{
   import flash.display.MovieClip;
   import func.driveYearBeast.DriveYearBeastExchangePanel;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class QixiActivityPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_page1Panel:QixiActivityPage1;
      
      private var m_page2Panel:DriveYearBeastExchangePanel;
      
      private var m_tabBar:F_tabBar;
      
      public function QixiActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_page1Panel = new QixiActivityPage1(m_mainView["fla_mcPage1"] as MovieClip);
         m_page2Panel = new DriveYearBeastExchangePanel(m_mainView["fla_mcPage2"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "QixiActivity";
         mainViewClass = "QixiActivityPanel";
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
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page2Panel.visible = true;
         }
         m_page1Panel.update();
         m_page2Panel.update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
   }
}

