package newFunc.auction
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.checkBox.F_checkBoxGroup;
   
   public class MyAuctionRecordPanel extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_recordVec:Vector.<MyAuctionRecordGrid>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int;
      
      private var m_list:Array;
      
      public function MyAuctionRecordPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:MyAuctionRecordGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 37;
         m_mainView.x = 82;
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_checkboxGroup = new F_checkBoxGroup();
         m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_mcCheckBox"]["fla_checkBox"] as MovieClip);
         m_checkboxGroup.selectLimit = 0;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_recordVec = new Vector.<MyAuctionRecordGrid>();
         _loc1_ = 1;
         while(_loc1_ < 6)
         {
            _loc3_ = new MyAuctionRecordGrid(_loc1_ - 1,m_mainView["fla_mcAuction" + _loc1_]);
            m_recordVec.push(_loc3_);
            _loc1_++;
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectBoxIndex != _loc2_)
         {
            m_selectBoxIndex = _loc2_;
         }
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
         this.refreshView();
      }
      
      private function checkDataList() : void
      {
         var _loc1_:Array = null;
         var _loc2_:AuctionDetailData = null;
         var _loc3_:int = 0;
         if(this.m_selectBoxIndex == 1)
         {
            _loc1_ = [];
            _loc3_ = 0;
            while(_loc3_ < this.m_list.length)
            {
               _loc2_ = this.m_list[_loc3_];
               if(_loc2_.status == 1)
               {
                  _loc1_.push(_loc2_);
               }
               _loc3_++;
            }
            this.m_list = _loc1_;
         }
      }
      
      public function update() : void
      {
         m_list = AuctionControl.getInstance().myAuctionList;
         checkDataList();
         m_list.sort(compare);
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
      
      private function compare(param1:AuctionDetailData, param2:AuctionDetailData) : int
      {
         if(param1.status == param2.status)
         {
            return param1.goodsId - param2.goodsId;
         }
         return param1.status - param2.status;
      }
      
      private function refreshView() : void
      {
         var _loc4_:MyAuctionRecordGrid = null;
         var _loc1_:AuctionDetailData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_recordVec[_loc3_];
            _loc1_ = this.m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Auction_Res";
         mainViewClass = "SJ_MyAuction_Record_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_selectBoxIndex = 0;
         this.m_checkboxGroup.cleanSelected();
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

