package func.desperatePass
{
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.teamHall.FindTeamListItem;
   import newFunc.teamHall.TeamHallSend;
   import ui.prompt.PromptControl;
   
   public class DesperateFindPanel
   {
      
      private var _mcPage:MovieClip;
      
      private var m_mcNoTeam:MovieClip;
      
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
      
      private var m_maxPassCnt:int = 2;
      
      private var m_gridVec:Vector.<FindTeamListItem>;
      
      private var m_list:Array;
      
      private var m_heroVec:Vector.<DesperateHeroItem>;
      
      public function DesperateFindPanel(param1:MovieClip)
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
         m_mcNoTeam = m_content["fla_mcNoTeam"];
         m_mcNoTeam.visible = false;
         m_txtChallengeCount = m_content["fla_mcChallengeCount"];
         m_txtChallengeCount.text = "挑战次数: 0/2";
         m_heroVec = new Vector.<DesperateHeroItem>();
         m_gridVec = new Vector.<FindTeamListItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = new FindTeamListItem(_loc1_,m_content["fla_mcItem" + _loc1_],2);
            m_gridVec.push(_loc2_);
            if(_loc1_ < 5)
            {
               m_heroVec.push(new DesperateHeroItem(m_content["fla_mcHero" + _loc1_] as MovieClip,_loc1_ + 1,1));
            }
            _loc1_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         m_list = DesperatePassControl.getInstance().m_teamList;
         var _loc2_:int = int(m_list.length);
         this.m_maxPage = _loc2_ / this.m_pageSize;
         if(_loc2_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         this.refreshPage();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_heroVec[_loc1_].setDate();
            _loc1_++;
         }
         m_txtChallengeCount.text = "挑战次数:" + (m_maxPassCnt - DesperatePassControl.getInstance().m_chanllengeCount) + "/" + m_maxPassCnt;
         _mcPage.visible = _loc2_ > 0;
         m_mcNoTeam.visible = _loc2_ <= 0;
         var _loc3_:Boolean = RoomControl.getInstance().isInRoom;
         this.m_content.visible = !_loc3_;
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
         if(DesperatePassControl.getInstance().m_chanllengeCount >= m_maxPassCnt)
         {
            prompt("挑战次数不足");
            return;
         }
         if(!DesperatePassControl.getInstance().ifCanEnterRoom())
         {
            PromptControl.getInstance().autoDestroyText("100级优+武魂数量不足");
            return;
         }
         DesperatePassControl.getInstance().setSelectSoulId(0);
         RoomControl.getInstance().onCreatRoom(181852);
      }
      
      private function onJoinTeam(param1:MouseEvent) : void
      {
         if(DesperatePassControl.getInstance().m_chanllengeCount >= m_maxPassCnt)
         {
            prompt("挑战次数不足");
            return;
         }
         if(!DesperatePassControl.getInstance().ifCanEnterRoom())
         {
            PromptControl.getInstance().autoDestroyText("100级优+武魂数量不足");
            return;
         }
         TeamHallSend.requestQuickMatch(181852);
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         DesperatePassSend.requestAllData();
      }
   }
}

