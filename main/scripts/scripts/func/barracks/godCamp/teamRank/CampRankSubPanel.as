package func.barracks.godCamp.teamRank
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class CampRankSubPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_gridVec:Vector.<CampRankGrid>;
      
      private var m_list:Array;
      
      public function CampRankSubPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc3_:CampRankGrid = null;
         var _loc1_:int = 0;
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_gridVec = new Vector.<CampRankGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc3_ = new CampRankGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]);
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
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc3_:CampRankGrid = null;
         var _loc2_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc3_ = m_gridVec[_loc2_];
            _loc3_.setData(m_list[_loc2_ + _loc1_]);
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         m_list = CampRankControl.getInstance().rankList;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = _loc1_ / this.m_pageSize;
         if(_loc1_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.refreshPage();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

