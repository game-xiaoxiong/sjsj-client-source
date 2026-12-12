package newFunc.teamHall
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class TeamHallFindPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 4;
      
      private var m_gridVec:Vector.<FindTeamListItem>;
      
      private var m_list:Array;
      
      private var m_btnFilter:SimpleButton;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_txtPassName:F_label;
      
      public function TeamHallFindPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc3_:FindTeamListItem = null;
         var _loc1_:int = 0;
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_gridVec = new Vector.<FindTeamListItem>();
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            _loc3_ = new FindTeamListItem(_loc1_,m_mainView["fla_mcTeam" + _loc1_],1);
            m_gridVec.push(_loc3_);
            _loc1_++;
         }
         m_txtPassName = new F_label(m_mainView["fla_txtPassName"]);
         m_btnFilter = m_mainView["fla_btnTeamFilter"] as SimpleButton;
         m_btnRefresh = m_mainView["fla_btnRefresh"] as SimpleButton;
         m_btnFilter.addEventListener("click",onFilterClick);
         m_btnRefresh.addEventListener("click",onRefreshClick);
      }
      
      private function onFilterClick(param1:MouseEvent) : void
      {
         TeamHallControl.getInstance().openSelectPass();
      }
      
      private function onRefreshClick(param1:MouseEvent) : void
      {
         TeamHallControl.getInstance().requestTeamList();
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
         var _loc3_:FindTeamListItem = null;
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
      
      public function update(param1:Array) : void
      {
         m_list = param1;
         var _loc3_:int = int(m_list.length);
         this.m_maxPage = _loc3_ / this.m_pageSize;
         if(_loc3_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         this.refreshPage();
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(TeamHallControl.getInstance().cacheSelectPassId);
         if(!_loc2_)
         {
            _loc2_ = TeamHallControl.hunterPassList[TeamHallControl.getInstance().cacheSelectPassId];
         }
         if(_loc2_)
         {
            this.m_txtPassName.text = _loc2_.title;
         }
         else
         {
            this.m_txtPassName.text = TeamHallControl.TEAM_TYPE_NAME[TeamHallControl.getInstance().teamType];
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

