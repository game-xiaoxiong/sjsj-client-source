package func.stormSoonCome
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class StormSoonComePanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_page1Panel:StormPage1;
      
      private var m_page2Panel:StormPage3;
      
      private var m_page3Panel:StormPage3;
      
      private var m_bg:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      public function StormSoonComePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.y = 20;
         m_page1Panel = new StormPage1(m_mainView["fla_mc1"] as MovieClip);
         m_page2Panel = new StormPage3(m_mainView["fla_mc3"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_tabBar.selectIndex = m_currentPage;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ZhouYuActivity";
         mainViewClass = "ZhouYuActivityPanel";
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_page1Panel.update();
         m_page2Panel.update();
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
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               m_page1Panel.update();
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page2Panel.visible = true;
               m_page2Panel.update();
         }
      }
   }
}

