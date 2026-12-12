package func.chaosDemo
{
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chaosDemo.data.CDSend;
   import newFunc.teamHall.FindTeamListItem;
   import newFunc.teamHall.TeamHallSend;
   import ui.prompt.PromptControl;
   
   public class ChaosDemoFindPanel
   {
      
      private var _mcPage:MovieClip;
      
      private var m_content:MovieClip;
      
      private var m_btnCreateTeam:SimpleButton;
      
      private var m_btnJoinTeam:SimpleButton;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_txtChallengeCount:TextField;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 4;
      
      private var m_maxPassCnt:int = 3;
      
      private var m_mcNoTeam:MovieClip;
      
      private var m_mcBoss:MovieClip;
      
      private var m_gridVec:Vector.<FindTeamListItem>;
      
      private var m_list:Array;
      
      public function ChaosDemoFindPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      private function initUI() : void
      {
         var _loc2_:FindTeamListItem = null;
         var _loc1_:int = 0;
         _mcPage = m_content["fla_mcPage"];
         m_btnPrePage = _mcPage["fla_btnPrePage"];
         m_btnNextPage = _mcPage["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _mcPage["fla_textPageNum"];
         m_btnCreateTeam = m_content["fla_btnCreateTeam"];
         m_btnCreateTeam.addEventListener("click",onCreatTeam);
         m_btnJoinTeam = m_content["fla_btnQuickyTeam"];
         m_btnJoinTeam.addEventListener("click",onJoinTeam);
         m_btnRefresh = m_content["fla_btnRefreshTeam"];
         m_btnRefresh.addEventListener("click",onRefresh);
         m_txtChallengeCount = m_content["fla_mcChallengeCount"];
         m_txtChallengeCount.text = "0/" + m_maxPassCnt;
         m_gridVec = new Vector.<FindTeamListItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            _loc2_ = new FindTeamListItem(_loc1_,m_content["fla_mcItem" + _loc1_],3);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
         m_mcNoTeam = m_content["fla_mcNoTeam"];
         m_mcNoTeam.visible = false;
         m_mcBoss = m_content["fla_mcBoss"];
         m_mcBoss.gotoAndStop(1);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         m_list = ChaosDemoControl.getInstance().m_teamList;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = _loc1_ / this.m_pageSize;
         if(_loc1_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         this.refreshPage();
         m_txtChallengeCount.text = m_maxPassCnt - ChaosDemoControl.getInstance().m_chanllengeCount + "/" + m_maxPassCnt;
         _mcPage.visible = _loc1_ > 0;
         m_mcNoTeam.visible = _loc1_ <= 0;
         m_mcBoss.gotoAndStop(ChaosDemoControl.getInstance().m_boss);
         var _loc2_:Boolean = RoomControl.getInstance().isInRoom;
         this.m_content.visible = !_loc2_;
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
      
      private function onCreatTeam(param1:MouseEvent) : void
      {
         if(ChaosDemoControl.getInstance().m_chanllengeCount >= m_maxPassCnt)
         {
            prompt("挑战次数不足");
            return;
         }
         RoomControl.getInstance().onCreatRoom(182342);
      }
      
      private function onJoinTeam(param1:MouseEvent) : void
      {
         if(ChaosDemoControl.getInstance().m_chanllengeCount >= m_maxPassCnt)
         {
            prompt("挑战次数不足");
            return;
         }
         TeamHallSend.requestQuickMatch(182342);
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         CDSend.requestAllData();
      }
   }
}

