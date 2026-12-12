package newFunc.fairRace
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class FairRaceShopPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 8;
      
      private var m_rewardVec:Vector.<FairRaceShopGrid>;
      
      private var m_list:Array;
      
      public function FairRaceShopPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
      
      private function init() : void
      {
         var _loc3_:FairRaceShopGrid = null;
         var _loc1_:int = 0;
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_rewardVec = new Vector.<FairRaceShopGrid>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            _loc3_ = new FairRaceShopGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]);
            m_rewardVec.push(_loc3_);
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
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            m_list = FairRaceControl.getInstance().exchangeData;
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
      
      private function refreshView() : void
      {
         var _loc5_:FairRaceShopGrid = null;
         var _loc1_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:Array = FairRaceControl.getInstance().shopIsUpper;
         var _loc3_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc4_ = 0;
         while(_loc4_ < this.m_pageSize)
         {
            _loc5_ = m_rewardVec[_loc4_];
            _loc1_ = m_list[_loc4_ + _loc3_];
            _loc5_.setData(_loc1_);
            _loc4_++;
         }
      }
   }
}

