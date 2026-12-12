package func.newYear2026
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.theRevenant.TheRevenantControl;
   import func.theRevenant.share.TheRevenantShareItem;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class NewYear2026SharePanel extends CommonWindow
   {
      
      private var m_currentPage:int = 1;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 9;
      
      private var m_btnSure:SimpleButton;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_itemList:Vector.<TheRevenantShareItem>;
      
      private var m_friendShareList:Vector.<NewYear2026ShareItem>;
      
      private var m_notCard:MovieClip;
      
      private var m_list:Array;
      
      public function NewYear2026SharePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc1.visible = false;
         m_mc2.visible = true;
         m_curPage = 1;
         var _loc3_:MovieClip = m_mc1["fla_mcPage"];
         m_btnPrePage = _loc3_["fla_btnPrePage"];
         m_btnNextPage = _loc3_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc3_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_itemList = new Vector.<TheRevenantShareItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemList.push(new TheRevenantShareItem(m_mc1["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_btnSure = m_mc1["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_notCard = m_mc2["fla_mcNoCard"];
         m_notCard.visible = false;
         m_friendShareList = new Vector.<NewYear2026ShareItem>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_friendShareList.push(new NewYear2026ShareItem(m_mc2["fla_mcItem" + _loc2_],_loc2_ + 1));
            _loc2_++;
         }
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
               m_mc1.visible = false;
               m_mc2.visible = true;
               this.updatePage2();
               break;
            case 1:
               m_mc1.visible = true;
               m_mc2.visible = false;
               this.updatePage1();
         }
      }
      
      public function updatePage1() : void
      {
         m_list = NewYear2026Control.getInstance().m_friendList;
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
      
      public function updatePage2() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = NewYear2026Control.getInstance().m_shareFriendList;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_friendShareList[_loc1_].update(_loc2_[_loc1_]);
            _loc1_++;
         }
         m_notCard.visible = _loc2_.length <= 0;
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(TheRevenantControl.getInstance()._selectId == 0)
         {
            PromptControl.getInstance().autoDestroyText("请先选择你需要赠送的好友");
            return;
         }
         var _loc2_:int = TheRevenantControl.getInstance()._selectId;
         NewYear2026Send.requestSendCard(1,_loc2_,0);
      }
      
      private function refreshView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc1_ = m_list[_loc3_ + _loc2_];
            m_itemList[_loc3_].update(_loc1_);
            _loc3_++;
         }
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
         this.refreshView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewYear2026";
         mainViewClass = "SJ_NewYear2026_CardEachOther";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         TheRevenantControl.getInstance()._selectId = 0;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

