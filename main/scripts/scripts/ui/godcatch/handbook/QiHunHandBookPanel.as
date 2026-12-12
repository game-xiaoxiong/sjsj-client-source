package ui.godcatch.handbook
{
   import animation.ITween;
   import control.TweenControl;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.godcatch.GodCatchControl;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class QiHunHandBookPanel extends CommonWindow implements ITween
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_curPage:int;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 15;
      
      private var m_list:Array;
      
      private var m_itemList:Vector.<QiHunHandBookItem>;
      
      public function QiHunHandBookPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 250;
         m_mainView.y = 100;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnItem1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnItem2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnItem3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnItem4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnItem5"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_itemList = new Vector.<QiHunHandBookItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemList.push(new QiHunHandBookItem(m_mainView["fla_mcGrid" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPageDown"];
         m_btnNextPage = _loc2_["fla_btnPageUp"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPage"];
         m_txtPageNum.text = "0/0";
         m_currentPage = 1;
         m_curPage = 1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.m_curPage = 1;
         this.update();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         m_list = GodCatchControl.instance.getDictDataByTabIndex(m_currentPage);
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:WeaponGhostData = null;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc1_ = m_list[_loc3_ + _loc2_];
            m_itemList[_loc3_].update(_loc1_,_loc3_ + _loc2_ + 1);
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_list = GodCatchControl.instance.getDictDataByTabIndex(m_currentPage);
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = 0;
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         this.refreshPage();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeaponGhostSearch";
         mainViewClass = "SJ_WeaponGhost_Search_Dict";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunHandBookItem in m_itemList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override public function hide() : void
      {
         TweenControl.getInstance().removeTween(this);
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
         TweenControl.getInstance().removeTween(this);
         TweenControl.getInstance().addTween(this);
         update();
      }
   }
}

