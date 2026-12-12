package func.pumpkinCity.ui.vote
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.pumpkinCity.data.PumpkinCityData;
   import func.sports.OneAnnounce;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   
   public class VotePanel extends CommonWindow
   {
      
      private var m_voteItemVec:Vector.<VoteItem> = new Vector.<VoteItem>();
      
      private var m_txtTitle:F_label;
      
      private var m_txtLeaveVote:F_label;
      
      private var m_txtNextVoteNum:F_label;
      
      private var m_funcData:PumpkinCityData;
      
      private var m_mcCrit:MovieClip;
      
      private var m_mcRollBar:OneAnnounce;
      
      private var m_btnInfo:SimpleButton;
      
      public function VotePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_voteItemVec.push(new VoteItem(m_mainView["fla_mcVoteItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_txtTitle = new F_label(m_mainView["fla_txtTitle"]);
         m_txtTitle.bold = true;
         m_txtLeaveVote = new F_label(m_mainView["fla_txtLeaveVote"]);
         m_txtLeaveVote.bold = true;
         m_txtNextVoteNum = new F_label(m_mainView["fla_txtNextVote"]);
         m_txtNextVoteNum.bold = true;
         m_mcCrit = m_mainView["fla_mcCrit"];
         m_mcCrit.stop();
         m_mcCrit.visible = false;
         m_mcRollBar = new OneAnnounce(0,m_mainView["fla_mcRollBar"],this);
         m_btnInfo = m_mainView["fla_btnTitleInfo"];
         m_btnInfo.addEventListener("click",onInfo);
      }
      
      protected function onInfo(param1:MouseEvent) : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GhostKingVote";
         mainViewClass = "GhostKingVote_VotePanel_Mc";
      }
      
      override protected function initialize() : void
      {
         super.initialize();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.x = 74;
         this.y = 18;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateUpPart();
         updateVoteBtn();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         super.updateWhenShow();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_voteItemVec[_loc1_].startTick();
            _loc1_++;
         }
      }
      
      private function updateUpPart() : void
      {
         m_txtTitle.text = "Lv" + m_funcData.curLevelDataItem.id + " " + m_funcData.curLevelDataItem.titleName;
         m_txtLeaveVote.text = m_funcData.leaveVoteTime.toString();
         if(m_funcData.nextLevelDataItem.id == 13)
         {
            m_txtNextVoteNum.text = "12";
         }
         else
         {
            m_txtNextVoteNum.text = m_funcData.nextLevelDataItem.voteNum.toString();
         }
      }
      
      private function updateVoteBtn() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_voteItemVec.length)
         {
            m_voteItemVec[_loc1_].updateBtn();
            _loc1_++;
         }
      }
      
      public function updateAfterNormalVote(param1:int) : void
      {
         m_voteItemVec[param1 - 1].afterVoteNormal();
      }
      
      public function updateAfterCritVote() : void
      {
         PromptControl.getInstance().debugText("花鬘暴击！！！！！！！！");
         m_mcCrit.visible = true;
         m_mcCrit.gotoAndPlay(1);
         m_mcCrit.addEventListener("enterFrame",onEnterFrame);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
            _loc2_.visible = false;
            m_voteItemVec[1].afterVoteCrit();
         }
      }
      
      override public function windowClose() : void
      {
         var _loc1_:int = 0;
         super.windowClose();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_voteItemVec[_loc1_].stopTick();
            _loc1_++;
         }
      }
   }
}

