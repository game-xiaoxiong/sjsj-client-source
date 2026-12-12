package newFunc.auction
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.checkBox.F_checkBoxGroup;
   
   public class AuctionRecordPanel extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_recordVec:Vector.<AuctionRecordGrid>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int;
      
      private var m_list:Array;
      
      public function AuctionRecordPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:AuctionRecordGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 37;
         m_mainView.x = 82;
         var _loc3_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc3_["fla_btnPrePage"];
         m_btnNextPage = _loc3_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc3_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_checkboxGroup = new F_checkBoxGroup();
         var _loc1_:MovieClip = m_mainView["fla_mcCheckBox"];
         _loc1_.visible = false;
         m_recordVec = new Vector.<AuctionRecordGrid>();
         _loc2_ = 1;
         while(_loc2_ < 6)
         {
            _loc4_ = new AuctionRecordGrid(_loc2_ - 1,m_mainView["fla_mcAuction" + _loc2_]);
            m_recordVec.push(_loc4_);
            _loc2_++;
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectBoxIndex != _loc2_)
         {
            m_selectBoxIndex = _loc2_;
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
      
      public function update() : void
      {
         m_list = AuctionControl.getInstance().campAuctionRecordList;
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
         else
         {
            this.m_curPage = 1;
         }
         this.refreshPage();
      }
      
      private function refreshView() : void
      {
         var _loc4_:AuctionRecordGrid = null;
         var _loc1_:AuctionDetailData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_recordVec[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Auction_Res";
         mainViewClass = "SJ_Auction_Record_Mc";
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

