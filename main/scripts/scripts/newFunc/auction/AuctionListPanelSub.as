package newFunc.auction
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class AuctionListPanelSub
   {
      
      private var m_mainView:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 6;
      
      private var m_gridVec:Vector.<AuctionGoodsListItem>;
      
      private var m_list:Array;
      
      public function AuctionListPanelSub(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc3_:AuctionGoodsListItem = null;
         var _loc1_:int = 0;
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_gridVec = new Vector.<AuctionGoodsListItem>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc3_ = new AuctionGoodsListItem(_loc1_,m_mainView["fla_mcAuctionItem" + _loc1_]);
            m_gridVec.push(_loc3_);
            _loc1_++;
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
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc3_:AuctionGoodsListItem = null;
         var _loc2_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize / 2;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize / 2)
         {
            _loc3_ = m_gridVec[_loc2_];
            _loc3_.setData(_loc2_ + _loc1_,m_list);
            _loc2_++;
         }
      }
      
      public function update(param1:Array) : void
      {
         m_list = param1;
         var _loc2_:int = int(m_list.length);
         this.m_maxPage = _loc2_ / this.m_pageSize;
         if(_loc2_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         this.refreshPage();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

