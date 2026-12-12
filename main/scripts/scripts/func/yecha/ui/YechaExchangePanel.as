package func.yecha.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class YechaExchangePanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_tabPageHolder:YechaExchangeHolder;
      
      public function YechaExchangePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.addEventListener("itemClick",onClickTabBar);
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_tabBar.pushSimpleBtn(m_mainView["fla_btn" + _loc1_]);
            _loc1_++;
         }
         m_tabPageHolder = new YechaExchangeHolder(m_mainView["fla_mcHolder"],this,0);
      }
      
      private function onClickTabBar(param1:ItemClickEvent) : void
      {
         switch(int(m_tabBar.selectIndex) - 1)
         {
            case 0:
               m_tabPageHolder.resetPageById(1);
               break;
            case 1:
               m_tabPageHolder.resetPageById(2);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaExchange";
         mainViewClass = "YechaExchange_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         m_tabBar.selectIndex = 1;
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_tabPageHolder.updatePage(1);
         m_tabPageHolder.updatePage(2);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         readyToUpdateWhenMainData();
      }
   }
}

