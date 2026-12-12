package func.theRevenant.help
{
   import flash.display.MovieClip;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class TheRevenantHelp extends CommonWindow
   {
      
      private var m_currentPage:int = 1;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcNotFound:MovieClip;
      
      private var m_panel:TheRevenantScrollPanel;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_itemList:Vector.<TheRevenantItemData>;
      
      private var m_tip:F_itemTip;
      
      public function TheRevenantHelp()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_tab1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_tab2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mcNotFound = m_mainView["fla_mcNotFound"];
         m_mcNotFound.gotoAndStop(1);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.visible = false;
         m_panel = new TheRevenantScrollPanel(m_mainView["fla_mcOutputLayer"],m_mainView["fla_mcScroll"]);
         m_panel.visible = true;
         m_panel.itemRenderer = new TheRevenantRender();
         m_panel.addEventListener("itemClick",onRenderClickHandler);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         TheRevenantControl.getInstance().m_helpState = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         TheRevenantControl.getInstance().parseToTheRevenantHelpItem(m_currentPage);
         m_mcNotFound.visible = true;
         if(TheRevenantControl.getInstance().m_shareFriendList.length > 0 && this.m_currentPage == 1)
         {
            m_mcNotFound.visible = false;
         }
         if(TheRevenantControl.getInstance().m_shareMyList.length > 0 && this.m_currentPage == 2)
         {
            m_mcNotFound.visible = false;
         }
         m_mcNotFound.gotoAndStop(this.m_currentPage);
         this.updateAchList();
      }
      
      public function updateAchList() : void
      {
         var _loc1_:int = 0;
         m_itemList = TheRevenantControl.getInstance().m_helpItemList;
         if(!m_itemList)
         {
            return;
         }
         m_dataProvider = new ArrayCollection();
         _loc1_ = 0;
         while(_loc1_ < m_itemList.length)
         {
            m_dataProvider.addItem(m_itemList[_loc1_]);
            _loc1_++;
         }
         m_panel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
      }
      
      private function onRenderClickHandler(param1:ItemClickEvent) : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TheRevenantPanel";
         mainViewClass = "SJ_TheRevenantPanel_HelpReward";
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
   }
}

