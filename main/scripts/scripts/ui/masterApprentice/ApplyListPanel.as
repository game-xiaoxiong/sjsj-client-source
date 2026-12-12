package ui.masterApprentice
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   
   public class ApplyListPanel extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_gridVec:Vector.<ApplyListGrid>;
      
      private var m_list:Array = [];
      
      public function ApplyListPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:ApplyListGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 30;
         m_mainView.x = 113;
         m_gridVec = new Vector.<ApplyListGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc3_ = new ApplyListGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc3_);
            _loc1_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         updateApplyList(this.m_list);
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
      
      private function refreshView() : void
      {
         var _loc4_:ApplyListGrid = null;
         var _loc1_:MasterApprenticeApplyData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_gridVec[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateApplyList(param1:Array) : void
      {
         var _loc2_:int = 0;
         this.m_list = param1;
         if(this.m_mainView)
         {
            _loc2_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc2_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc2_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc2_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 0;
            }
            else
            {
               this.m_curPage = 1;
            }
            this.refreshPage();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MasterApprentice_Res";
         mainViewClass = "SJ_ApplyList_Mc";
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
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

