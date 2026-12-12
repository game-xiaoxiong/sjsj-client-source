package func.PKRace
{
   import cfg.staticCFG;
   import control.room.RoomControl;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.PKRace.rank.PKRace32TeamPanel;
   import func.PKRace.rank.PKRace4TeamPanel;
   import func.PKRace.rank.PKRaceAllGroupPanel;
   import func.PKRace.rank.PKRaceGroupPanel;
   import func.PKRace.rank.PKRaceMyGroupPanel;
   import func.PKRace.rank.PKRaceRankRewardPanel;
   import net.protocol.pkWheel.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import utils.BattleUtils;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class PKRacePanel extends CommonWindow
   {
      
      private static const RoomType:Array = [44,45,44];
      
      private static const RaceRoom:Array = [0,0,46,47,48,48,0];
      
      private static const SelectLVL:Array = [0,50,100];
      
      private static const StageDesc:Array = ["未开始","报名期","海选赛","小组赛","淘汰赛","决赛","已结束"];
      
      private static const ModeDesc:Array = ["未知","乱世枭雄(不限武魂)","天命之争(武魂带天命兽)","龙争虎斗(男武魂)","巾帼英雄(女武魂)","未知"];
      
      private var m_pkModeBar:F_tabBar;
      
      private var m_mcNormal:MovieClip;
      
      private var m_mcGroup:PKRaceGroupPanel;
      
      private var m_mc32Team:PKRace32TeamPanel;
      
      private var m_mc4Team:PKRace4TeamPanel;
      
      private var m_startGameBtn:F_button;
      
      private var m_helpBtn:F_button;
      
      private var m_recordBtn:F_button;
      
      private var m_warResultBtn:F_button;
      
      private var m_voteBtn:F_button;
      
      private var m_votePKBtn:F_button;
      
      private var m_changeBtn:F_button;
      
      private var m_groupBtn:F_button;
      
      private var m_changePanel:PKRaceChangelPanel;
      
      private var m_matchPanel:PKRaceMatchPanel;
      
      private var m_votePanel:PKRaceSoulVotePanel;
      
      private var m_helpPanel:PKRaceHelpPanel;
      
      private var m_rewardPanel:PKRaceRankRewardPanel;
      
      private var m_normalReward:PKRaceRewardPanel;
      
      private var m_myGroupPanel:PKRaceMyGroupPanel;
      
      private var m_allGroupPanel:PKRaceAllGroupPanel;
      
      private var m_autoMatch:Boolean;
      
      private var m_txtWinRate:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_selectLvlIndex:int;
      
      private var m_mcLevel:MovieClip;
      
      private var m_rewardBtn:F_button;
      
      private var m_rankBtn:F_button;
      
      private var m_stageRankBtn:F_button;
      
      private var m_signBtn:F_button;
      
      private var m_signedBtn:F_button;
      
      private var m_normalDesc:MovieClip;
      
      private var m_raceDesc:MovieClip;
      
      private var m_txtScore:F_label;
      
      private var m_txtStage:F_label;
      
      private var m_mcMode:MovieClip;
      
      private var m_txtCurMode:F_label;
      
      private var m_txtNextMode:F_label;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_soulItems:Vector.<PKRaceSoulListItem>;
      
      public function PKRacePanel()
      {
         super();
         closeByEsc = false;
      }
      
      private function initListener() : void
      {
         m_helpBtn.addEventListener("click",onHelpClick);
         m_recordBtn.addEventListener("click",onRecordClick);
         m_changeBtn.addEventListener("click",onChangeClick);
         m_startGameBtn.addEventListener("click",onStartGame);
         m_voteBtn.addEventListener("click",onVoteClick);
         m_rewardBtn.addEventListener("click",onRewardClick);
         m_stageRankBtn.addEventListener("click",onStageRankClick);
         m_rankBtn.addEventListener("click",onRankClick);
         m_signBtn.addEventListener("click",onSignClick);
         m_groupBtn.addEventListener("click",onGroupClick);
         m_votePKBtn.addEventListener("click",onVoteClick);
      }
      
      private function onSignClick(param1:MouseEvent) : void
      {
         Send.sendWheelSign();
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         if(PKRaceControl.getInstance().channel == 2)
         {
            m_rewardPanel.visible = true;
            m_rewardPanel.refresh();
         }
         else
         {
            m_normalReward.visible = true;
            Send.sendGetNormalRewardInfo();
         }
      }
      
      public function updateNormalRewardStatus() : void
      {
         m_normalReward.refresh();
      }
      
      private function onRankClick(param1:MouseEvent) : void
      {
         PKRaceControl.getInstance().openPKRaceRankPanel(1);
      }
      
      private function onStageRankClick(param1:MouseEvent) : void
      {
         PKRaceControl.getInstance().openPKRaceRankPanel(2);
      }
      
      private function onGroupClick(param1:MouseEvent) : void
      {
         if(PKRaceControl.getInstance().checkEnterGroup())
         {
            m_myGroupPanel.visible = true;
            m_myGroupPanel.refresh();
         }
         else
         {
            m_allGroupPanel.visible = true;
            m_allGroupPanel.refresh();
         }
         Send.sendGetWheelGroupRankInfo();
      }
      
      private function onVoteClick(param1:MouseEvent) : void
      {
         PKRaceControl.getInstance().getBanSoulInfo();
         m_votePanel.visible = true;
      }
      
      public function refreshBanSoulData() : void
      {
         if(m_votePanel)
         {
            m_votePanel.refresh();
         }
      }
      
      private function onChangeClick(param1:MouseEvent) : void
      {
         m_changePanel.visible = true;
         PKRaceControl.getInstance().resetSoulCache();
         m_changePanel.refresh();
      }
      
      public function changeSuccess() : void
      {
         m_changePanel.visible = false;
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         m_helpPanel.visible = true;
         m_helpPanel.refresh();
      }
      
      private function onRecordClick(param1:MouseEvent) : void
      {
         PKRaceControl.getInstance().openRecordRank();
      }
      
      private function checkOverMatchTime(param1:int) : Boolean
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         return _loc2_ > param1 && _loc2_ < param1 + 100;
      }
      
      private function checkInMatchTime(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         return _loc3_ > param1 && _loc3_ < param2;
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         var _loc4_:Date = null;
         var _loc3_:String = null;
         var _loc5_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         if(PKRaceControl.getInstance().channel == 2)
         {
            _loc4_ = DateManage.getInstance().getTime();
            _loc3_ = _loc4_.fullYear + "/" + (_loc4_.monthUTC + 1) + "/" + _loc4_.date;
            _loc5_ = !DateManage.getInstance().checkPassTimeByStr(_loc3_ + " 20:00:00");
            _loc7_ = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc3_ + " 22:00:00"));
            if(_loc5_ || _loc7_)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("比武时间为：20:00:00-22:00:00");
               return;
            }
            if(PKRaceControl.getInstance().curMode > 1)
            {
               if(!PKRaceControl.getInstance().checkPKModeEnter())
               {
                  return;
               }
            }
            switch(PKRaceControl.getInstance().currStage - 2)
            {
               case 0:
                  if(!PKRaceControl.getInstance().sign)
                  {
                     PromptControl.getInstance().autoDestroyText("你没有报名，不能参加比武大赛");
                     return;
                  }
                  break;
               case 1:
                  if(!PKRaceControl.getInstance().checkEnterGroup())
                  {
                     PromptControl.getInstance().autoDestroyText("你没有进入小组赛阶段，下一轮要加油哦");
                     return;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < PKRaceControl.getInstance().groupMatchList.length)
                  {
                     _loc2_ = PKRaceControl.getInstance().groupMatchList[_loc6_];
                     if(_loc2_[2] == 0)
                     {
                        break;
                     }
                     _loc6_++;
                  }
                  if(!_loc2_)
                  {
                     PromptControl.getInstance().autoDestroyText("小组比赛已经全部完成");
                     return;
                  }
                  if(!checkInMatchTime(_loc2_[3],_loc2_[4]))
                  {
                     PromptControl.getInstance().autoDestroyText("还没有到下轮小组赛比赛时间");
                     return;
                  }
                  if(!checkOverMatchTime(_loc2_[3]))
                  {
                     PromptControl.getInstance().autoDestroyText("匹配比赛时间已结束");
                     return;
                  }
                  break;
               case 2:
                  if(!PKRaceControl.getInstance().checkEnterEliminate())
                  {
                     return;
                  }
                  break;
               case 3:
                  if(!PKRaceControl.getInstance().checkEnterFinal())
                  {
                     return;
                  }
                  break;
               case 4:
                  PromptControl.getInstance().autoDestroyText("本轮比武大会已结束，期待下一轮开启");
                  return;
            }
         }
         if(PKRaceControl.getInstance().checkCheckDrop())
         {
            if(PKRaceControl.getInstance().checkCanStartMatch() && !PKRaceControl.getInstance().checkExitSameSoulWar())
            {
               m_autoMatch = true;
               if(RoomControl.getInstance().checkInWheelRoom())
               {
                  if(PKRaceControl.getInstance().channel == 2 && (PKRaceControl.getInstance().currStage == 3 || PKRaceControl.getInstance().currStage == 4 || PKRaceControl.getInstance().currStage == 5))
                  {
                     RoomControl.getInstance().requestLeaveRoom();
                  }
                  else
                  {
                     startMatch();
                  }
               }
               else if(PKRaceControl.getInstance().channel == 2)
               {
                  RoomControl.getInstance().createWheelRoom(RaceRoom[PKRaceControl.getInstance().currStage]);
               }
               else
               {
                  RoomControl.getInstance().createWheelRoom(RoomType[m_selectLvlIndex]);
               }
            }
         }
      }
      
      public function createRoom() : void
      {
         RoomControl.getInstance().createWheelRoom(RaceRoom[PKRaceControl.getInstance().currStage]);
      }
      
      public function startMatch() : void
      {
         BattleUtils.resetData();
         PKRaceControl.getInstance().resetData();
         if(m_autoMatch)
         {
            m_matchPanel.visible = true;
            m_matchPanel.setMatchTime();
            m_matchPanel.startMatch();
         }
         m_autoMatch = false;
      }
      
      public function matchSuccess() : void
      {
         m_matchPanel.close();
      }
      
      override public function hide() : void
      {
         RoomControl.getInstance().requestLeaveRoom();
         super.hide();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         _loc1_ = 0;
         m_mainView.x -= 35;
         super.abs_initChildrenName();
         m_pkModeBar = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_pkModeBar.pushButton(new F_button(this.m_mainView["fla_btnChannel" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_pkModeBar.addEventListener("itemClick",onChannelChange);
         m_mcNormal = m_mainView["fla_mcNormal"] as MovieClip;
         m_mcGroup = new PKRaceGroupPanel(m_mainView["fla_mcGroup"]);
         m_mc32Team = new PKRace32TeamPanel(m_mainView["fla_mc32Team"]);
         m_mc4Team = new PKRace4TeamPanel(m_mainView["fla_mc4Team"]);
         m_mcGroup.visible = false;
         m_mc32Team.visible = false;
         m_mc4Team.visible = false;
         m_soulItems = new Vector.<PKRaceSoulListItem>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_soulItems.push(new PKRaceSoulListItem(m_mcNormal["fla_mcSoulItem" + _loc1_] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_mcLevel = m_mainView["fla_mcLevel"] as MovieClip;
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcLevel["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_selectLvlIndex = getDefaultCheckIndex();
         m_checkboxGroup.selectItem(m_selectLvlIndex);
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_rewardBtn = new F_button(m_mainView["fla_btnReward"]);
         m_rankBtn = new F_button(m_mainView["fla_btnRank"]);
         m_rankBtn.visible = false;
         m_stageRankBtn = new F_button(m_mainView["fla_btnStageRank"]);
         m_signBtn = new F_button(m_mainView["fla_btnSign"]);
         m_signedBtn = new F_button(m_mainView["fla_btnSigned"]);
         m_groupBtn = new F_button(m_mainView["fla_btnGroup"]);
         m_startGameBtn = new F_button(m_mainView["fla_btnStart"]);
         m_changeBtn = new F_button(m_mainView["fla_btnChange"]);
         m_helpBtn = new F_button(m_mainView["fla_btnHelp"]);
         m_recordBtn = new F_button(m_mainView["fla_btnRecord"]);
         m_recordBtn.visible = false;
         m_normalDesc = m_mainView["fla_mcWin"] as MovieClip;
         m_raceDesc = m_mainView["fla_mcRace"] as MovieClip;
         m_txtWinRate = new F_label(m_mainView["fla_mcWin"]["fla_txtWinRate"]);
         m_txtCount = new F_label(m_mainView["fla_mcWin"]["fla_txtCount"]);
         m_txtScore = new F_label(m_mainView["fla_mcRace"]["fla_txtScore"]);
         m_txtStage = new F_label(m_mainView["fla_mcRace"]["fla_txtStage"]);
         m_warResultBtn = new F_button(m_mainView["fla_btnWarResult"]);
         m_warResultBtn.visible = false;
         m_voteBtn = new F_button(m_mainView["fla_btnVote"]);
         m_votePKBtn = new F_button(m_mainView["fla_btnPKVote"]);
         m_mcMode = m_mainView["fla_mcMode"] as MovieClip;
         m_txtCurMode = new F_label(m_mcMode["fla_curMode"]);
         m_txtNextMode = new F_label(m_mcMode["fla_nextMode"]);
         m_mcMode.visible = false;
         m_changePanel = new PKRaceChangelPanel(null,this);
         m_changePanel.visible = false;
         m_changePanel.x = 348;
         m_changePanel.y = 172;
         m_matchPanel = new PKRaceMatchPanel(null,this);
         m_matchPanel.visible = false;
         m_matchPanel.x = 348;
         m_matchPanel.y = 172;
         m_helpPanel = new PKRaceHelpPanel(null,this);
         m_helpPanel.visible = false;
         m_helpPanel.x = 568;
         m_helpPanel.y = 94;
         m_votePanel = new PKRaceSoulVotePanel(null,this);
         m_votePanel.visible = false;
         m_votePanel.x = 410;
         m_votePanel.y = 32;
         m_rewardPanel = new PKRaceRankRewardPanel(null,this);
         m_rewardPanel.visible = false;
         m_rewardPanel.x = 400;
         m_rewardPanel.y = 32;
         m_normalReward = new PKRaceRewardPanel(null,this);
         m_normalReward.visible = false;
         m_normalReward.x = 400;
         m_normalReward.y = 32;
         m_myGroupPanel = new PKRaceMyGroupPanel(null,this);
         m_myGroupPanel.visible = false;
         m_myGroupPanel.x = 472;
         m_myGroupPanel.y = 35;
         m_allGroupPanel = new PKRaceAllGroupPanel(null,this);
         m_allGroupPanel.visible = false;
         m_allGroupPanel.x = 472;
         m_allGroupPanel.y = 45;
         initListener();
         addElement(m_mainView);
         m_mainView.addChild(m_changePanel.content);
         m_mainView.addChild(m_matchPanel.content);
         m_mainView.addChild(m_helpPanel.content);
         m_mainView.addChild(m_votePanel.content);
         m_mainView.addChild(m_rewardPanel.content);
         m_mainView.addChild(m_myGroupPanel.content);
         m_mainView.addChild(m_allGroupPanel.content);
         m_mainView.addChild(m_normalReward.content);
      }
      
      private function onChannelChange(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         PKRaceControl.getInstance().channel = _loc2_;
         updateSelectIndex(_loc2_);
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
      }
      
      private function updateSelectIndex(param1:int) : void
      {
         m_groupBtn.visible = false;
         m_signBtn.visible = false;
         m_signedBtn.visible = false;
         m_stageRankBtn.visible = false;
         m_startGameBtn.enabled = true;
         m_startGameBtn.visible = param1 == 1;
         m_rankBtn.visible = param1 == 2;
         m_recordBtn.visible = param1 == 2;
         m_voteBtn.visible = param1 == 1;
         m_votePKBtn.visible = param1 == 2;
         m_mcLevel.visible = param1 == 1;
         m_mcMode.visible = param1 == 2;
         m_normalDesc.visible = param1 == 1;
         m_raceDesc.visible = param1 == 2;
         showPanel();
         if(param1 == 2)
         {
            Send.sendGetWheelBaseInfo();
            m_mc32Team.resetCurePage();
         }
      }
      
      private function getDefaultCheckIndex() : int
      {
         var _loc1_:int = 0;
         m_selectLvlIndex = 2;
         _loc1_ = 1;
         while(_loc1_ < SelectLVL.length)
         {
            if(PKRaceControl.getInstance().selectLvl == SelectLVL[_loc1_])
            {
               m_selectLvlIndex = _loc1_;
               break;
            }
            _loc1_++;
         }
         return m_selectLvlIndex;
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectLvlIndex != _loc2_)
         {
            if(RoomControl.getInstance().checkInWheelRoom())
            {
               RoomControl.getInstance().requestLeaveRoom();
            }
            m_selectLvlIndex = _loc2_;
            PKRaceControl.getInstance().selectLvl = SelectLVL[_loc2_];
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         m_layer = 7;
         exclusiveType = 2;
         tabEnabled = false;
         resourceName = "PKRace_RES";
         mainViewClass = "SJ_PKRace_MainPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         m_pkModeBar.selectIndex = PKRaceControl.getInstance().channel;
         refreshData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_pkModeBar.selectIndex = PKRaceControl.getInstance().channel;
         refreshData();
      }
      
      private function refreshData() : void
      {
         if(m_pkModeBar.selectIndex == 2)
         {
            Send.sendGetWheelBaseInfo();
         }
         showPanel();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         staticCFG.isPK2Compete = PKRaceControl.getInstance().pk2CompeteStatus;
         staticCFG.isPK3Compete = PKRaceControl.getInstance().pk3CompeteStatus;
         PKRaceControl.getInstance().pk2CompeteStatus = false;
         PKRaceControl.getInstance().pk3CompeteStatus = false;
         this.windowClose();
      }
      
      public function updateData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = PKRaceControl.getInstance().soulTeam;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(m_soulItems && m_soulItems[_loc2_])
            {
               m_soulItems[_loc2_].resetSoulData(SoulModel.getInstance().getSoul(_loc1_[_loc2_]));
            }
            _loc2_++;
         }
         if(m_txtWinRate)
         {
            m_txtWinRate.text = PKRaceControl.getInstance().winRate / 100 + "%";
            m_txtCount.text = PKRaceControl.getInstance().totalCount.toString();
         }
      }
      
      public function showPanel() : void
      {
         var _loc2_:int = PKRaceControl.getInstance().channel;
         var _loc1_:int = PKRaceControl.getInstance().currStage;
         if(m_mcNormal)
         {
            m_mcNormal.visible = _loc2_ == 1 || _loc2_ == 2 && _loc1_ < 3;
            m_mcGroup.visible = _loc2_ == 2 && _loc1_ == 3;
            m_mc32Team.visible = _loc2_ == 2 && _loc1_ == 4;
            m_mc4Team.visible = _loc2_ == 2 && _loc1_ >= 5;
            updateData();
         }
      }
      
      public function updateRaceData() : void
      {
         var _loc1_:Boolean = false;
         trace(PKRaceControl.getInstance().currStage);
         trace(PKRaceControl.getInstance().sign);
         trace(PKRaceControl.getInstance().score);
         showPanel();
         if(m_signBtn)
         {
            m_signBtn.visible = PKRaceControl.getInstance().currStage == 1 && !PKRaceControl.getInstance().sign;
            _loc1_ = PKRaceControl.getInstance().currStage == 1 && PKRaceControl.getInstance().sign;
            m_signedBtn.visible = _loc1_;
            m_signedBtn.m_isGrey = _loc1_;
            m_startGameBtn.visible = PKRaceControl.getInstance().currStage > 1;
            if(PKRaceControl.getInstance().currStage == 6)
            {
               m_startGameBtn.enabled = false;
            }
            m_txtScore.text = PKRaceControl.getInstance().score.toString();
            m_txtStage.text = StageDesc[PKRaceControl.getInstance().currStage];
            m_txtCurMode.text = ModeDesc[PKRaceControl.getInstance().curMode];
            m_txtNextMode.text = ModeDesc[PKRaceControl.getInstance().nextMode];
            m_stageRankBtn.visible = PKRaceControl.getInstance().currStage == 2;
            m_groupBtn.visible = PKRaceControl.getInstance().currStage == 3;
            if(m_rewardPanel.visible)
            {
               m_rewardPanel.refresh();
            }
         }
      }
      
      public function updateGroupData() : void
      {
         if(m_mcGroup)
         {
            m_mcGroup.refresh();
         }
      }
      
      public function updateEliminateData() : void
      {
         if(m_mc32Team)
         {
            m_mc32Team.refresh();
         }
      }
      
      public function updateFinalData() : void
      {
         if(m_mc4Team)
         {
            m_mc4Team.refresh();
         }
      }
      
      public function updateGroupRankData() : void
      {
         if(PKRaceControl.getInstance().currStage == 3)
         {
            if(PKRaceControl.getInstance().checkEnterGroup())
            {
               m_myGroupPanel.refresh();
            }
            else
            {
               m_allGroupPanel.refresh();
            }
         }
      }
   }
}

