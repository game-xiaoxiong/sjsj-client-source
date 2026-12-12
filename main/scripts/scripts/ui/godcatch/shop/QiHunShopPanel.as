package ui.godcatch.shop
{
   import animation.ITween;
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import control.TweenControl;
   import control.mall.MallData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.godcatch.GodCatchControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import wx.events.ItemClickEvent;
   
   public class QiHunShopPanel extends CommonWindow implements ITween
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_txtGoldNum:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 8;
      
      private var m_currentPage:int;
      
      private var m_curPage:int;
      
      private var m_list:Array;
      
      private var m_itemList:Vector.<QiHunShopItem>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int;
      
      public function QiHunShopPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage5"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_txtGoldNum = m_mainView["fla_txtOwn"];
         m_txtGoldNum.text = "0";
         m_btnAdd = m_mainView["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onAdd);
         m_itemList = new Vector.<QiHunShopItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemList.push(new QiHunShopItem(m_mainView["fla_mcItem" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageUp.addEventListener("click",onPrePage);
         m_btnPageDown.addEventListener("click",onNextPage);
         m_txtPageNum = m_mainView["fla_mcPage"]["fla_textPage"];
         m_txtPageNum.text = "0/0";
         m_checkboxGroup = new F_checkBoxGroup();
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc2_] as MovieClip);
            _loc2_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_currentPage = 1;
         m_curPage = 1;
         m_selectBoxIndex = 0;
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.update();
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
         m_list = GodCatchControl.instance.getSpecialRule14MallDataByCamp(m_currentPage,m_selectBoxIndex);
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MallData = null;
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
         m_list = GodCatchControl.instance.getSpecialRule14MallDataByCamp(m_currentPage,m_selectBoxIndex);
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
         m_txtGoldNum.text = MoneyControl.getInstance().getFormatGold();
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectBoxIndex == _loc2_)
         {
            m_checkboxGroup.cleanSelected();
            m_selectBoxIndex = 0;
         }
         else
         {
            m_selectBoxIndex = _loc2_;
         }
         m_curPage = 1;
         update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeaponGhostCatch";
         mainViewClass = "SJ_WeaponGhost_Shop";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         TweenControl.getInstance().removeTween(this);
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
         TweenControl.getInstance().addTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            m_itemList[_loc3_].render(param1);
            _loc3_++;
         }
      }
   }
}

