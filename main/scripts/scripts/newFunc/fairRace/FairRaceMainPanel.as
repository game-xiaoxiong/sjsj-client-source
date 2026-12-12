package newFunc.fairRace
{
   import cfg.Global;
   import control.data.DataSoulAvatarControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.profile.PKClock;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   
   public class FairRaceMainPanel extends CommonWindow
   {
      
      private var m_index:int;
      
      private var m_txtWinRate:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_rewardBtn:F_button;
      
      private var m_rankBtn:SimpleButton;
      
      private var m_helpBtn:F_button;
      
      private var m_txtSoulName:F_label;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_gridList:Vector.<F_absGrid>;
      
      private var m_txtAttack:F_label;
      
      private var m_txtInjury:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_startGameBtn:F_button;
      
      private var m_btnCancel:SimpleButton;
      
      protected var m_pkClock:PKClock;
      
      private var m_slotSoulData:SoulSlotData;
      
      private var m_autoMatch:Boolean;
      
      private var m_matchPanel:FairRaceMatchPanel;
      
      private var m_helpPanel:FairRaceHelpPanel;
      
      private var m_soulVec:Vector.<FairRaceSoulGrid>;
      
      private var m_soulEffVec:Vector.<MovieClip>;
      
      private var m_soulEffVec0:Vector.<MovieClip>;
      
      private var m_btnAdjust:SimpleButton;
      
      private var m_changePanel:FairRaceChangelPanel;
      
      private var m_alert1:int;
      
      public function FairRaceMainPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         m_mainView.x = 290;
         m_mainView.y = 5;
         super.abs_initChildrenName();
         m_txtWinRate = new F_label(m_mainView["fla_mcRaceInfo"]["fla_txtRate"]);
         m_txtCount = new F_label(m_mainView["fla_mcRaceInfo"]["fla_txtCount"]);
         m_rewardBtn = new F_button(m_mainView["fla_btnReward"]);
         m_rankBtn = m_mainView["fla_btnRank"];
         m_helpBtn = new F_button(m_mainView["fla_btnHelp"]);
         m_helpBtn.addEventListener("click",onHelpClick);
         m_rewardBtn.addEventListener("click",onRewardClick);
         m_rankBtn.addEventListener("click",onRankClick);
         m_txtSoulName = new F_label(m_mainView["fla_mcSoul"]["fla_txtSoulName"]);
         m_mcAvatarHolder = m_mainView["fla_mcSoul"]["fla_mcAvatarHolder"] as MovieClip;
         m_avatar = new F_soulFrame(m_mcAvatarHolder,true);
         m_gridList = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            m_gridList.push(new F_absGrid(_loc1_,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_txtAttack = new F_label(m_mainView["fla_txtAttack"]);
         m_txtInjury = new F_label(m_mainView["fla_txtInjury"]);
         m_txtScore = new F_label(m_mainView["fla_txtScore"]);
         m_startGameBtn = new F_button(m_mainView["fla_btnStart"]);
         m_btnCancel = m_mainView["fla_btnCancel"] as SimpleButton;
         m_startGameBtn.addEventListener("click",onStartGame);
         m_btnCancel.addEventListener("click",onCancel);
         m_btnCancel.visible = false;
         m_pkClock = new PKClock(this.m_mainView["fla_mcClock"] as MovieClip);
         m_pkClock.visible = false;
         m_matchPanel = new FairRaceMatchPanel(null,this);
         m_matchPanel.visible = false;
         m_matchPanel.x = 32;
         m_matchPanel.y = 166;
         m_helpPanel = new FairRaceHelpPanel(null,this);
         m_helpPanel.visible = false;
         m_helpPanel.x = -150;
         m_helpPanel.y = -10;
         m_soulVec = new Vector.<FairRaceSoulGrid>();
         m_soulEffVec = new Vector.<MovieClip>();
         m_soulEffVec0 = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_soulVec.push(new FairRaceSoulGrid(m_mainView["fla_mcSoulItem" + _loc1_]));
            m_soulEffVec0.push(m_mainView["fla_mcEffect0" + _loc1_]);
            m_soulEffVec0[_loc1_].addEventListener("click",onSoulClick);
            m_soulEffVec.push(m_mainView["fla_mcEffect" + _loc1_]);
            m_soulEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_btnAdjust = m_mainView["fla_btnAdjust"];
         m_btnAdjust.addEventListener("click",onAdjustClick);
         m_changePanel = new FairRaceChangelPanel(null,this);
         m_changePanel.visible = false;
         m_changePanel.x = 20;
         m_changePanel.y = 150;
         m_mainView.addChild(m_changePanel.content);
         addElement(m_mainView);
         m_mainView.addChild(m_matchPanel.content);
         m_mainView.addChild(m_helpPanel.content);
         Global.g_LocalEvents.addEventListener("SOUL_SUIT_CHANGE",changeSoulHandler);
      }
      
      private function onSoulClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_soulEffVec0.indexOf(MovieClip(param1.currentTarget));
         m_index = _loc2_;
         update();
         updateSoulInfo();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FairCompetition";
         mainViewClass = "FairCompetition_MainPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         if(RoomControl.getInstance().checkInRoomType(53))
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.updateSoulInfo();
         update();
         updateSoulSkill();
      }
      
      private function changeSoulHandler(param1:LocalEvent) : void
      {
         updateSoulInfo();
      }
      
      public function update() : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this.m_mainView)
         {
            this.updateRaceInfo();
            _loc1_ = FairRaceControl.getInstance().soulTeam;
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = SoulModel.getInstance().getSoul(_loc1_[_loc2_]);
               if(_loc3_ == null)
               {
                  m_soulEffVec0[_loc2_].mouseEnabled = false;
                  m_soulVec[_loc2_].resetData(0,0);
               }
               else
               {
                  m_soulEffVec0[_loc2_].mouseEnabled = true;
                  m_soulVec[_loc2_].resetData(int(_loc3_.ball.soulBallLv),int(_loc3_.itemId));
               }
               m_soulEffVec[_loc2_].gotoAndStop(1);
               _loc2_++;
            }
            m_soulEffVec[m_index].gotoAndStop(2);
         }
      }
      
      public function updateRaceInfo() : void
      {
         var _loc1_:Number = FairRaceControl.getInstance().winRate / 100;
         this.m_txtWinRate.text = _loc1_ + "%";
         this.m_txtScore.text = FairRaceControl.getInstance().score.toString();
         this.m_txtCount.text = FairRaceControl.getInstance().totalCount.toString();
      }
      
      public function updateSoulInfo() : void
      {
         var _loc4_:SoulSlotData = null;
         var _loc1_:Array = FairRaceControl.getInstance().soulTeam;
         _loc4_ = SoulModel.getInstance().getSoul(_loc1_[m_index]);
         if(_loc4_ == null)
         {
            this.m_slotSoulData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         }
         else
         {
            this.m_slotSoulData = SoulModel.getInstance().getSoul(_loc4_.slotId);
         }
         this.m_txtSoulName.text = DataSoulAvatarControl.getInstance().getSoulAvata(m_slotSoulData.ball.itemId).name;
         m_avatar.resetSoul(m_slotSoulData.ball.itemId,m_slotSoulData.ball.soulSkinItem);
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(this.m_slotSoulData.itemId);
         var _loc2_:Array = _loc3_.balanceRatio;
         if(_loc2_[0] < 1)
         {
            this.m_txtAttack.htmlText = "<font color=\'#ff0000\'>" + int(_loc2_[0] * 100) + "%</font>";
         }
         else
         {
            this.m_txtAttack.htmlText = "<font color=\'#00ff00\'>" + int(_loc2_[0] * 100) + "%</font>";
         }
         if(_loc2_[1] < 1)
         {
            this.m_txtInjury.htmlText = "<font color=\'#00ff00\'>" + int(_loc2_[1] * 100) + "%</font>";
         }
         else
         {
            this.m_txtInjury.htmlText = "<font color=\'#ff0000\'>" + int(_loc2_[1] * 100) + "%</font>";
         }
         m_alert1 = FairRaceControl.getInstance().leftDay;
         if(_loc4_ == null)
         {
            FairRaceSend.sendGetFairRaceSoulSkill(GameData.me.slotID,m_alert1);
         }
         else
         {
            FairRaceSend.sendGetFairRaceSoulSkill(_loc4_.slotId,m_alert1);
         }
      }
      
      public function updateSoulSkill() : void
      {
         var _loc5_:F_absGrid = null;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:SkillData = null;
         if(this.m_mainView)
         {
            _loc1_ = FairRaceControl.getInstance().soulSkillList;
            _loc4_ = 0;
            while(_loc4_ < this.m_gridList.length)
            {
               _loc5_ = this.m_gridList[_loc4_];
               _loc2_ = 0;
               if(FairRaceControl.getInstance().soulSkillList[_loc4_])
               {
                  _loc2_ = int(FairRaceControl.getInstance().soulSkillList[_loc4_]);
               }
               _loc3_ = GameData.g_skillAll.getSkill(_loc2_);
               _loc5_.addOrUpdateIcon(_loc3_);
               _loc4_++;
            }
         }
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         var _loc5_:SoulSlotData = null;
         var _loc3_:int = 0;
         if(!FairRaceControl.getInstance().checkOpenTime())
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("匹配时间：10:00:00-13:00:00,20:00:00-23:00:00");
            return;
         }
         if(this.m_slotSoulData.ball.soulBallLv < 100)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("出战武魂中有未达到100级");
            return;
         }
         if(FairRaceControl.getInstance().checkDropLine())
         {
            return;
         }
         var _loc2_:Array = FairRaceControl.getInstance().soulTeam;
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc5_ = SoulModel.getInstance().getSoul(_loc2_[_loc3_]);
            if(_loc5_ == null)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("需要出战三个100级的武魂");
               return;
            }
            _loc4_.push(_loc5_.itemId);
            _loc3_++;
         }
         if(getIfUnique(_loc4_))
         {
            PromptControl.getInstance().autoDestroyText("已有相同武魂在出战阵容中");
            return;
         }
         m_autoMatch = true;
         if(RoomControl.getInstance().checkInRoomType(53))
         {
            startMatch();
         }
         else
         {
            createRoom();
         }
      }
      
      private function getIfUnique(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = param1.slice(0);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc3_ + 1;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == _loc2_[_loc3_])
               {
                  return true;
               }
               _loc4_++;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function createRoom() : void
      {
         RoomControl.getInstance().createWheelRoom(53);
      }
      
      public function startMatch() : void
      {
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
      
      public function onCancel(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isRoomOwner)
         {
            RoomControl.getInstance().requestStopMatch();
         }
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         this.m_helpPanel.refresh();
         this.m_helpPanel.visible = true;
      }
      
      private function onRankClick(param1:MouseEvent) : void
      {
         FairRaceControl.getInstance().openRankPanel();
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         FairRaceControl.getInstance().openRewardPanel();
      }
      
      private function onAdjustClick(param1:MouseEvent) : void
      {
         m_changePanel.visible = true;
         FairRaceControl.getInstance().resetSoulCache();
         m_changePanel.refresh();
      }
      
      public function changeSuccess() : void
      {
         m_changePanel.visible = false;
      }
   }
}

