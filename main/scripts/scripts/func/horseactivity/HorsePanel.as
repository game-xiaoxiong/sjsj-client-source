package func.horseactivity
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.horse.HorseSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.TextFieldUtil;
   
   public class HorsePanel extends F_window
   {
      
      private var m_mcBar:F_progressBar;
      
      private var m_vecSkills:Vector.<F_absGrid>;
      
      private var m_vecRewards:Vector.<F_absGrid>;
      
      private var m_txtBattleName:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_btnStart:F_button;
      
      private var m_btnChange:F_button;
      
      private var m_changeBattleView:ChangeBattleView;
      
      private var m_mcMovie:MovieClip;
      
      private var m_mcBattle:MovieClip;
      
      private var m_vecStarNum:Vector.<F_label>;
      
      private var m_txtStarNum:F_label;
      
      private var m_mcDes:MovieClip;
      
      private var m_btnRec:F_button;
      
      private var m_haveCount:int = 3;
      
      private var m_vecHintText:Vector.<TextField>;
      
      private var m_vecItems:Vector.<BattleItem>;
      
      private var _isAlreadyStudy:Boolean;
      
      private var _progressTotal:int = 6400;
      
      public function HorsePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["HorseActivityUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("HorseActivity_MainUI") as MovieClip;
         m_mainView.x = 50;
         initPanle();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         initEvent();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeEvent();
      }
      
      private function initPanle() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SkillData = null;
         var _loc1_:TextField = null;
         m_vecItems = new Vector.<BattleItem>();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_vecItems.push(new BattleItem(_loc3_,m_mainView["fla_mcItem" + _loc3_]));
            _loc3_++;
         }
         m_mcBar = new F_progressBar(m_mainView["fla_mcProgress"]);
         m_mcBar.maxValue = HorseData.getInstance().getStarNumByIndex(5);
         m_txtStarNum = new F_label(m_mainView["fla_txtCount"]);
         m_txtStarNum.text = "";
         m_vecSkills = new Vector.<F_absGrid>();
         m_vecStarNum = new Vector.<F_label>();
         m_vecHintText = new Vector.<TextField>();
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            m_vecSkills.push(new F_absGrid(_loc4_,m_mainView["fla_mcSkillGrid" + _loc4_]));
            _loc2_ = GameData.g_skillAll.getSkill(HorseData.getInstance().getSkillIdByIndex(_loc4_));
            m_vecSkills[_loc4_].addOrUpdateIcon(_loc2_);
            m_vecSkills[_loc4_].buttonMode = true;
            m_vecSkills[_loc4_].funClcik = onLearnSkill;
            m_vecStarNum.push(new F_label(m_mainView["fla_txtStarNum" + _loc4_]));
            m_vecStarNum[_loc4_].text = HorseData.getInstance().getStarNumByIndex(_loc4_).toString();
            _loc1_ = TextFieldUtil.getCenterTextField(16711680,12);
            _loc1_.text = "已学习";
            _loc1_.x = 1;
            _loc1_.y = 22;
            m_vecHintText.push(_loc1_);
            (m_mainView["fla_mcSkillGrid" + _loc4_] as MovieClip).addChild(_loc1_);
            _loc4_++;
         }
         m_txtBattleName = new F_label(m_mainView["fla_txtBattleName"]);
         m_txtBattleName.visible = false;
         m_txtTime = new F_label(m_mainView["fla_txtTime"]);
         m_btnChange = new F_button(m_mainView["fla_btnChangeBattle"]);
         m_btnChange.addEventListener("click",onChangeBattle);
         m_btnChange.visible = false;
         m_btnStart = new F_button(m_mainView["fla_btnStart"]);
         m_btnStart.addEventListener("click",onStart);
         m_btnStart.visible = false;
         m_mcMovie = m_mainView["fla_mcMovie"];
         m_mcBattle = m_mainView["fla_mcBattle"];
         m_mcBattle.visible = false;
         m_mainView["fla_mcStop"].gotoAndStop(1);
         m_mcDes = m_mainView["fla_mcDes"];
         m_mcDes.visible = false;
         m_btnRec = new F_button(m_mainView["fla_btnReward"]);
         m_btnRec.addEventListener("click",onClickRecReward);
         m_btnRec.appGrey(true);
         m_btnRec.visible = false;
         initEvent();
         updateBattle();
      }
      
      private function onChangeBattle(param1:MouseEvent) : void
      {
         if(m_changeBattleView == null)
         {
            m_changeBattleView = new ChangeBattleView();
         }
         m_changeBattleView.show();
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(HorseData.getInstance().isHasReward())
         {
            onShowGetreward();
            return;
         }
         var _loc2_:int = int(GameData.me.soulID);
         if(_loc2_ != 10096)
         {
            PromptControl.getInstance().autoDestroyText("只有出战草草马才能开始游戏哦");
            return;
         }
         var _loc3_:int = HorseData.getInstance().getCurBattleId();
         RoomControl.getInstance().requestAccessToOnePass(_loc3_);
         this.hide();
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      public function onCloseBattleChoose() : void
      {
         if(m_changeBattleView != null)
         {
            m_changeBattleView.hide();
         }
      }
      
      public function updateBattle() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = HorseData.getInstance().iCurSeletedBattleIndex;
         m_mcBattle.gotoAndStop(_loc2_ + 1);
         var _loc5_:String = HorseData.getInstance().getKeyByBattleIndex(_loc2_,"Name");
         m_txtBattleName.text = _loc5_ + "   奖励：";
         var _loc6_:int = HorseData.getInstance().getBattleIdByIndex(_loc2_);
         var _loc3_:int = HorseData.getInstance().getBattleRewardState(_loc6_);
         if(_loc3_ == 1)
         {
            m_mcDes.visible = true;
         }
         else
         {
            m_mcDes.visible = false;
         }
         var _loc1_:int = HorseData.getInstance().getBattleRewardBtnState(_loc6_);
         if(_loc1_ == 2)
         {
            m_btnRec.appGrey(false);
         }
         else
         {
            m_btnRec.appGrey(true);
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            m_vecItems[_loc4_].updateData();
            _loc4_++;
         }
      }
      
      private function initEvent() : void
      {
         m_mcMovie.play();
         updateData();
      }
      
      private function removeEvent() : void
      {
         m_mcMovie.stop();
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = 0;
         if(m_btnStart == null)
         {
            return;
         }
         var _loc1_:int = HorseData.getInstance().cdTime;
         if(_loc1_ < 0)
         {
            _loc2_ = RoomControl.getInstance().getAdventuneTime(206201);
            m_btnStart.appGrey(_loc2_ == 0);
            m_txtTime.text = _loc2_ + "/" + m_haveCount;
         }
         else
         {
            m_btnStart.appGrey(true);
            m_txtTime.text = _loc1_ + 1 + "秒后开始";
         }
      }
      
      public function updateData() : void
      {
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         var _loc11_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc14_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         _loc12_ = 0;
         var _loc1_:SoulSlotData = null;
         var _loc7_:Array = null;
         var _loc4_:Array = null;
         if(m_btnStart == null)
         {
            return;
         }
         _loc8_ = 1;
         while(_loc8_ < 6)
         {
            _loc12_ = HorseData.getInstance().iStarNum;
            if(HorseData.getInstance().iStarNum < HorseData.getInstance().getStarNumByIndex(_loc8_) && HorseData.getInstance().iStarNum > HorseData.getInstance().getStarNumByIndex(_loc8_ - 1))
            {
               _loc11_ = HorseData.getInstance().getStarNumByIndex(_loc8_);
               _loc13_ = HorseData.getInstance().getStarNumByIndex(_loc8_ - 1);
               _loc9_ = _loc8_ / 6 * _progressTotal;
               _loc2_ = _loc12_ - _loc13_;
               _loc14_ = _loc11_ - _loc13_;
               _loc3_ = _loc2_ / _loc14_ * (_progressTotal / 6);
               m_mcBar.maxValue = _progressTotal;
               m_mcBar.nowValue = _loc9_ + _loc3_;
            }
            else if(_loc12_ >= HorseData.getInstance().getStarNumByIndex(5))
            {
               m_mcBar.nowValue = HorseData.getInstance().getStarNumByIndex(5);
            }
            _loc8_++;
         }
         if(HorseData.getInstance().iStarNum < HorseData.getInstance().getStarNumByIndex(0))
         {
            m_mcBar.nowValue = HorseData.getInstance().iStarNum / HorseData.getInstance().getStarNumByIndex(0) * (_progressTotal / 6);
         }
         m_txtStarNum.text = "" + HorseData.getInstance().iStarNum;
         var _loc5_:int = RoomControl.getInstance().getAdventuneTime(206201);
         var _loc10_:Boolean = GPControl.getInstance().IAmGP;
         if(_loc10_)
         {
            m_haveCount = 4;
         }
         else
         {
            m_haveCount = 3;
         }
         m_txtTime.text = _loc5_ + "/" + m_haveCount;
         if(m_changeBattleView != null)
         {
            m_changeBattleView.updateData();
         }
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            _loc12_ = HorseData.getInstance().getStarNumByIndex(_loc6_);
            if(_loc12_ > HorseData.getInstance().iStarNum)
            {
               m_mainView["fla_mcSkillGrid" + _loc6_].filters = F_button.FILTER_GREY_COLOR;
            }
            else
            {
               m_mainView["fla_mcSkillGrid" + _loc6_].filters = null;
            }
            _loc6_++;
         }
         if(GameData.me.soulID == 10096)
         {
            _loc1_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               if(_loc6_ == 0)
               {
                  _loc7_ = _loc1_.ball.soulBallSkillArr;
                  if(int(_loc7_[1] % 10) > 0)
                  {
                     m_vecHintText[_loc6_].visible = true;
                     _isAlreadyStudy = true;
                  }
                  else
                  {
                     m_vecHintText[_loc6_].visible = false;
                     _isAlreadyStudy = false;
                  }
               }
               else
               {
                  _loc4_ = _loc1_.ball.soulBallActiveSkill;
                  if(int(_loc4_[_loc6_ - 1] % 10) > 0)
                  {
                     m_vecHintText[_loc6_].visible = true;
                     _isAlreadyStudy = true;
                  }
                  else
                  {
                     m_vecHintText[_loc6_].visible = false;
                     _isAlreadyStudy = false;
                  }
               }
               _loc6_++;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               m_vecHintText[_loc6_].visible = false;
               _loc6_++;
            }
         }
         updateBattle();
      }
      
      private function onLearnSkill(param1:int, param2:int) : void
      {
         var _loc7_:Array = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         if(GameData.me.soulID != 10096)
         {
            PromptControl.getInstance().autoDestroyText("你还没出战草草马哦，出战后再来学习技能吧");
            return;
         }
         var _loc8_:int = HorseData.getInstance().getStarNumByIndex(param1);
         if(_loc8_ > HorseData.getInstance().iStarNum && !_isAlreadyStudy)
         {
            PromptControl.getInstance().autoDestroyText("你的星星数还没达到能学习该技能哦");
            return;
         }
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(param1 == 0)
         {
            _loc7_ = _loc3_.ball.soulBallSkillArr;
            if(int(_loc7_[1] % 10) > 0)
            {
               PromptControl.getInstance().autoDestroyText("已经学习该技能");
               return;
            }
         }
         else
         {
            _loc5_ = _loc3_.ball.soulBallActiveSkill;
            if(int(_loc5_[param1 - 1] % 10) > 0)
            {
               PromptControl.getInstance().autoDestroyText("已经学习该技能");
               return;
            }
         }
         if(param1 == 0)
         {
            _loc4_ = 2;
         }
         else
         {
            _loc4_ = param1 + 7;
         }
         var _loc6_:int = GameData.me.level - (param1 - 1) * 10;
         trace(_loc6_);
         if(_loc6_ < 0)
         {
            PromptControl.getInstance().autoDestroyText("草草马" + (param1 - 1) * 10 + "级后才可以学习该技能");
            return;
         }
         SoulSkillControl.getInstance().sendSoulLevelUpSkill(GameData.me.slotID,_loc4_);
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         HorseController.getInstance().openHorsePanel();
      }
      
      private function onShowGetreward() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "你有奖励未领取，请领取后再开始游戏哦";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function onClickRecReward(param1:MouseEvent) : void
      {
         var _loc2_:int = HorseData.getInstance().getBattleIdByIndex(HorseData.getInstance().iCurSeletedBattleIndex);
         HorseSend.requestHorseRewardData(_loc2_);
      }
   }
}

