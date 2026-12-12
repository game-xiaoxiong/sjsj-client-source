package func.stormSoonCome
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.panel.DongzhuoExchangeItem;
   
   public class StormPage3
   {
      
      private var m_content:MovieClip;
      
      private var m_itemList:Array;
      
      private var m_list:Array;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 8;
      
      public function StormPage3(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_itemList = [];
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemList.push(new DongzhuoExchangeItem(m_content["fla_mcExchangeItem" + _loc1_] as MovieClip,DongzhuoExchangeData.getExchangeDataByIndex(_loc1_)));
            _loc1_++;
         }
         var _loc2_:MovieClip = m_content["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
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
         var _loc4_:DongzhuoExchangeItem = null;
         var _loc1_:DongzhuoExchangeData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_itemList[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         this.m_list = DongzhuoExchangeData.getExchangeList();
         if(this.m_content)
         {
            _loc1_ = int(m_list.length);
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
      }
   }
}

