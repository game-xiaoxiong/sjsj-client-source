package func.barracks.godCamp.teamRank
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class CampRankPanel extends CommonWindow
   {
      
      private var m_mcAction:MovieClip;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_channel:int = 1;
      
      private var m_weekStarPanel:WeekStarSubPanel;
      
      private var m_campRankPanel:CampRankSubPanel;
      
      private var m_rewardPanel:RewardPreviewSubPanel;
      
      public function CampRankPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 120;
         m_mainView.x = 105;
         m_vecChannelBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            m_vecChannelBtn[_loc1_ - 1].index = _loc1_;
            m_vecChannelBtn[_loc1_ - 1].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         m_weekStarPanel = new WeekStarSubPanel(m_mainView["fla_mcWeekStar"]);
         m_campRankPanel = new CampRankSubPanel(m_mainView["fla_mcCampRank"]);
         m_rewardPanel = new RewardPreviewSubPanel(m_mainView["fla_mcReward"]);
         m_weekStarPanel.visible = false;
         m_rewardPanel.visible = false;
         switchChannel(1);
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_channel != _loc2_.index)
         {
            switchChannel(_loc2_.index);
         }
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel - 1].selected = true;
         this.refreshView();
      }
      
      public function update() : void
      {
         if(this.m_mainView)
         {
            this.refreshView();
         }
      }
      
      private function refreshView() : void
      {
         this.m_campRankPanel.visible = this.m_channel == 1;
         this.m_rewardPanel.visible = this.m_channel == 3;
         this.m_weekStarPanel.visible = this.m_channel == 2;
         switch(this.m_channel - 1)
         {
            case 0:
               CampRankSend.requestAuctionPassRank();
               break;
            case 1:
               CampRankSend.requestAuctionPassStar();
               break;
            case 2:
               this.m_rewardPanel.update();
         }
      }
      
      public function refreshCampRankPanel() : void
      {
         this.m_campRankPanel.update();
      }
      
      public function refreshWeekStarPanel() : void
      {
         this.m_weekStarPanel.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp_TeamRank";
         mainViewClass = "GodCamp_TeamRank_Mc";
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
         this.update();
      }
   }
}

