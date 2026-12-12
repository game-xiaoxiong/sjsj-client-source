package func.sportGameThird.ui
{
   import flash.display.MovieClip;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.data.SportGameScoreData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class SportGameScorePanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_scoreItemVec:Vector.<SportGameItemScore>;
      
      private var m_mcTitle:MovieClip;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_panel:SportGameScoreScroll;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_itemList:Vector.<SportGameScoreData>;
      
      public function SportGameScorePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 203;
         m_mainView.y = 5;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_mc1.visible = true;
         m_mc2.visible = false;
         m_mc3.visible = false;
         m_scoreItemVec = new Vector.<SportGameItemScore>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_scoreItemVec.push(new SportGameItemScore(m_mc2["fla_mcInfo" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
         m_panel = new SportGameScoreScroll(m_mc3["fla_mcOutputLayer"],m_mc3["fla_mcScroll"]);
         m_panel.visible = true;
         m_panel.itemRenderer = new SportGameScoreRender();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameThird";
         mainViewClass = "SportGameThird_ScoreInfo_Mc";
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
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         m_mcTitle.gotoAndStop(this.m_currentPage);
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
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               this.updateScoreCompetion();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.updateScoreDay();
         }
      }
      
      private function updateScoreCompetion() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_scoreItemVec[_loc1_ - 1].update();
            _loc1_++;
         }
      }
      
      private function updateScoreDay() : void
      {
         var _loc1_:int = 0;
         m_itemList = SportGameActivityConfigData.getInstance().m_scoreItemList;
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
   }
}

