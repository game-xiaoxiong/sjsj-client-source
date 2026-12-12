package control.compete
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitActionWhenAudience;
   import control.buff.client.BuffLimitActionWhenPK;
   import control.data.DataSkillControl;
   import control.map.MapRenderControl;
   import control.room.PK2Control;
   import control.room.RoomControl;
   import control.sceneAnimation.SceneAnimationControl;
   import control.skill.SkillActControl;
   import control.ui.ChatControl;
   import data.GameData;
   import data.PlayerData;
   import data.compete.CompeteData;
   import data.loading.LoadingDataModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import func.PKRace.PKRaceControl;
   import module.AbsModule;
   import net.protocol.compete.Send;
   import net.protocol.playerInfo.Send;
   import net.protocol.switchServer.Send;
   import render.sceneEffect.DoubleHitEffect;
   import ui.compete.CompeteEvaluateData;
   import ui.compete.CompeteEvaluatePlayerItemData;
   import ui.loading.FightLoadingControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.shortcut.ShortcutControl;
   import utils.ConnectLog;
   import utils.DateManage;
   
   public class CompeteModule extends AbsModule
   {
      
      public static const POSITION_LEFT:int = 0;
      
      public static const POSITION_RIGHT:int = 1;
      
      public static const POSITION_AUDIENCE:int = 2;
      
      private static var g_instance:CompeteModule;
      
      private var m_competeData:CompeteData;
      
      private var m_buff:BuffLimitActionWhenPK;
      
      private var m_audienceBuff:BuffLimitActionWhenAudience;
      
      private var m_isMyWin:Boolean;
      
      private var m_hasCheckPosition:Boolean = false;
      
      private var m_competeEvaluateData:CompeteEvaluateData;
      
      private var m_hasGetEvaluate:Boolean;
      
      private var m_waitEvaluate:Boolean;
      
      private var m_timer:Timer;
      
      private var m_firstRoundTimer:Timer;
      
      private var m_loadingCompleteCount:int;
      
      private var m_fightId:int;
      
      private var m_hasShowOrbmentSkill:Boolean;
      
      private var m_otherSlotData:SoulSlotData;
      
      private var m_hasRequestInfoId:int;
      
      private var m_isLastRound:int;
      
      private var m_mask:MovieClip;
      
      private var m_whichSideWin:int = -1;
      
      private var m_type:int;
      
      public function CompeteModule()
      {
         super();
         if(g_instance)
         {
            throw new Error("CompeteControl是单例");
         }
         m_competeData = new CompeteData();
         this.loadSwf("CompeteAnimation",true);
      }
      
      public static function getInstance() : CompeteModule
      {
         if(!g_instance)
         {
            g_instance = new CompeteModule();
         }
         return g_instance;
      }
      
      public function get hasShowOrbmentSkill() : Boolean
      {
         return m_hasShowOrbmentSkill;
      }
      
      public function set hasShowOrbmentSkill(param1:Boolean) : void
      {
         m_hasShowOrbmentSkill = param1;
      }
      
      public function requestPlayerInfo(param1:int) : void
      {
         if(m_hasRequestInfoId != param1)
         {
            trace("请求玩家",param1,"的详细信息");
            net.protocol.playerInfo.Send.sendRequestPlayerInfo(param1,0);
            this.m_hasRequestInfoId = param1;
         }
      }
      
      public function setSlotInfo(param1:PlayerData) : Boolean
      {
         if(param1.id == this.m_hasRequestInfoId && this.m_otherSlotData)
         {
            param1.currentSlotData = this.m_otherSlotData;
            param1.currentOrbmentSkill = this.m_otherSlotData.ball.orbmentSkill;
            return true;
         }
         return false;
      }
      
      public function getSlotInfo(param1:int, param2:SoulSlotData) : void
      {
         if(this.m_hasRequestInfoId == param1)
         {
            this.m_otherSlotData = param2;
         }
      }
      
      private function onSwitchMapClearListener(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea != 1)
         {
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMapClearListener);
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMapAddBuff);
            Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onSlowDownAnimationOver);
            if(this.m_timer)
            {
               this.removeTimer();
            }
            if(m_firstRoundTimer)
            {
               m_firstRoundTimer.stop();
               m_firstRoundTimer.removeEventListener("timerComplete",onCompletePlayRound);
               m_firstRoundTimer = null;
            }
            CompeteViewControl.getInstance().removeAnimationOverListener(delayPlayPrepare);
            CompeteViewControl.getInstance().removeAnimationOverListener(onDrawAnimationOver);
            CompeteViewControl.getInstance().removeAnimationOverListener(onAnimationOver);
            CompeteViewControl.getInstance().clearAnimation();
            this.m_hasRequestInfoId = 0;
            this.m_hasShowOrbmentSkill = false;
            this.m_otherSlotData = null;
         }
         this.clearEvaluateData();
      }
      
      public function clearEvaluateData() : void
      {
         if(m_competeEvaluateData && m_competeEvaluateData.complete)
         {
            m_competeEvaluateData.clear();
         }
      }
      
      public function get data() : CompeteData
      {
         return m_competeData;
      }
      
      public function set sceneId(param1:int) : void
      {
         this.m_competeData.sceneId = param1;
      }
      
      public function set friendlyArr(param1:Array) : void
      {
         this.m_competeData.friendlyArr = param1;
      }
      
      public function set enemyArr(param1:Array) : void
      {
         this.m_competeData.enemyArr = param1;
      }
      
      public function getLoadingProgress(param1:Number) : void
      {
         if(m_competeData.state == 0)
         {
            RoomControl.getInstance().setCompeteLoadingProgress(GameData.g_id,param1);
         }
      }
      
      public function getLoadingComplete() : void
      {
         if(m_competeData.state == 1)
         {
            RoomControl.getInstance().setMeCompeteLoadingComplete();
         }
      }
      
      public function addClientBuff() : void
      {
         this.m_buff = new BuffLimitActionWhenPK(GameData.me);
         BuffControl.getInstance().addClientBuff(this.m_buff,GameData.g_id);
         SkillActControl.getInstance().should_remove_movie = true;
      }
      
      public function addAudienceBuff() : void
      {
         this.m_audienceBuff = new BuffLimitActionWhenAudience(GameData.me);
         BuffControl.getInstance().addClientBuff(this.m_audienceBuff,GameData.g_id);
         SkillActControl.getInstance().should_remove_movie = true;
      }
      
      public function removeAudienceBuff() : void
      {
         PromptControl.getInstance().debugText("移除视角");
         MapRenderControl.getInstance().currentRole = null;
         if(this.m_audienceBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,this.m_audienceBuff.id);
            this.m_audienceBuff.destroy();
            this.m_audienceBuff = null;
         }
      }
      
      public function removeClientBuff() : void
      {
         if(this.m_buff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,this.m_buff.id);
            this.m_buff.destroy();
            this.m_buff = null;
            KeyControl.clearKeys();
         }
      }
      
      public function receiveStartLoading() : void
      {
         m_competeData.state = 1;
         this.m_loadingCompleteCount = 0;
         m_competeData.leftVictory = 0;
         m_competeData.rightVictory = 0;
         this.m_competeData.clearRound();
         RoleInfoManager.setCompeteCount(0,0);
         this.m_hasCheckPosition = false;
         m_hasGetEvaluate = false;
         m_waitEvaluate = false;
         DoubleHitEffect.getInstance().resetMaxHitNum();
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMapClearListener);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMapAddBuff);
      }
      
      public function clearCheckPosition() : void
      {
         m_hasCheckPosition = false;
      }
      
      private function onSwitchMapAddBuff(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMapAddBuff);
         if(staticCFG.isPkMode)
         {
            this.addClientBuff();
         }
         else
         {
            removeClientBuff();
         }
         this.hideProfileForAnimation();
      }
      
      public function receivePrepare(param1:int = -1) : void
      {
         PromptControl.getInstance().debugText("1V1PK收到了prepare的消息！！");
         this.hideProfileForAnimation();
         if(param1 != -1)
         {
            m_competeData.round = param1;
         }
         FightLoadingControl.getInstance().setCompeteLoadingEnemyProgress(100);
         FightLoadingControl.getInstance().closeMe();
         this.addClientBuff();
         if(this.m_timer)
         {
            this.onTimerComplete(null);
         }
         m_competeData.state = 3;
         if(CompeteViewControl.getInstance().isPlayingBlack)
         {
            CompeteViewControl.getInstance().addAnimationOverListener(delayPlayPrepare);
         }
         else
         {
            playPrepare();
         }
         RoleInfoManager.setPKCountDown(99);
      }
      
      public function delayPlayPrepare(param1:Event) : void
      {
         CompeteViewControl.getInstance().removeAnimationOverListener(delayPlayPrepare);
         playPrepare();
      }
      
      public function playPrepare() : void
      {
         var _loc1_:Timer = null;
         if(this.m_competeData.leftVictory == 1 && this.m_competeData.rightVictory == 1 && !RoomControl.getInstance().checkInWheelRoom())
         {
            CompeteViewControl.getInstance().playFinalAnimation();
            DataSkillControl.getInstance().setAllSkillInCoolDown(3000);
         }
         else if(this.m_competeData.round == 1)
         {
            _loc1_ = new Timer(1000,1);
            _loc1_.addEventListener("timerComplete",onCompletePlayRound);
            _loc1_.start();
         }
         else
         {
            CompeteViewControl.getInstance().playRoundAnimation(this.m_competeData.round);
            DataSkillControl.getInstance().setAllSkillInCoolDown(3000);
         }
      }
      
      private function onCompletePlayRound(param1:TimerEvent) : void
      {
         if(m_firstRoundTimer)
         {
            m_firstRoundTimer.stop();
            m_firstRoundTimer.removeEventListener("timerComplete",onCompletePlayRound);
            m_firstRoundTimer = null;
         }
         CompeteViewControl.getInstance().playRoundAnimation(this.m_competeData.round);
         DataSkillControl.getInstance().setAllSkillInCoolDown(3000);
      }
      
      private function addAudienceMask() : void
      {
         if(m_mask == null)
         {
            m_mask = new MovieClip();
            m_mask.graphics.beginFill(0,1);
            m_mask.graphics.drawRect(0,0,1000,560);
            m_mask.graphics.endFill();
            m_mask.x = 0;
            m_mask.y = 0;
         }
         Global.g_SceneManager.addChildToScene(m_mask,9);
      }
      
      private function removeAudienceMask() : void
      {
         Global.g_SceneManager.removeChildFromScene(m_mask,9);
      }
      
      public function receiveStart(param1:int, param2:int) : void
      {
         var _loc4_:String = null;
         PromptControl.getInstance().debugText("1V1PK收到了开始的消息");
         var _loc3_:int = param2 + 99 - DateManage.getInstance().getTime().time / 1000;
         if(_loc3_ >= 0 && _loc3_ <= 100)
         {
            RoleInfoManager.startPKCountDown(_loc3_);
         }
         else
         {
            RoleInfoManager.startPKCountDown(99);
         }
         RoomControl.getInstance().receiveStartCompete();
         this.removeClientBuff();
         if(GameData.me.siteType == 1)
         {
            this.addAudienceBuff();
            PromptControl.getInstance().autoDestroyText("进场啦，快找个小板凳坐下吧");
            ChatControl.getInstance().setInputFocus();
            var _loc7_:int = 0;
            var _loc6_:* = GameData.g_playerList.map.content;
            for(var _loc5_ in _loc6_)
            {
               _loc4_ = GameData.g_playerList.getPlayer(_loc5_).name;
               MapRenderControl.getInstance().currentRole = GameData.g_playerList.getPlayer(_loc5_);
               PromptControl.getInstance().debugText("设置当前视角为" + _loc4_);
            }
         }
         else
         {
            MapRenderControl.getInstance().currentRole = null;
         }
         if(m_competeData.state == 0)
         {
            m_competeData.leftVictory = 0;
            m_competeData.rightVictory = 0;
            RoleInfoManager.setCompeteCount(0,0);
         }
         m_competeData.state = 2;
         CompeteViewControl.getInstance().playGoAnimation();
         this.showProfile();
      }
      
      public function getPlayerName(param1:int) : String
      {
         var _loc2_:PlayerData = null;
         for(var _loc3_ in GameData.g_playerList.map.content)
         {
            _loc2_ = GameData.g_playerList.map.content[_loc3_];
            if(param1 == 1 && _loc2_ && _loc2_.social <= 1 && _loc2_.id != GameData.g_id)
            {
               return _loc2_.name;
            }
            if(param1 == 2 && _loc2_ && _loc2_.social > 1 && _loc2_.id != GameData.g_id)
            {
               return _loc2_.name;
            }
         }
         return "";
      }
      
      public function receiveResult(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:PlayerData = null;
         RoleInfoManager.stopPKCountDown();
         this.addClientBuff();
         PromptControl.getInstance().debugText("1V1PK收到了打斗结果timeOut[" + param1 + "]tie[" + param2 + "]isLastRound[" + param3 + "]victor[" + param4 + "]");
         m_isLastRound = param3;
         if(param3 == 1)
         {
            m_competeData.state = 5;
         }
         else
         {
            m_competeData.state = 4;
         }
         if(param4 == 0)
         {
            m_competeData.leftVictory++;
            m_competeData.rightVictory++;
         }
         else
         {
            _loc5_ = GameData.g_playerList.getPlayer(param4);
            m_isMyWin = param4 == GameData.g_id;
            PKRaceControl.getInstance().saveRoundDetail(m_isMyWin);
            if(_loc5_.social <= 1)
            {
               m_competeData.leftVictory++;
               m_whichSideWin = 0;
            }
            else
            {
               m_competeData.rightVictory++;
               m_whichSideWin = 1;
            }
         }
         RoleInfoManager.setCompeteCount_StaticPos(m_competeData.leftVictory,m_competeData.rightVictory);
         if(param4 == 0)
         {
            if(!this.isComplete())
            {
               CompeteViewControl.getInstance().playDrawAnimation();
            }
            else
            {
               CompeteViewControl.getInstance().playDrawAnimation();
               CompeteViewControl.getInstance().addAnimationOverListener(onDrawAnimationOver);
            }
         }
         else if(param1 == 0 || RoomControl.getInstance().checkInWheelRoom() && m_isLastRound == 1)
         {
            SceneAnimationControl.getInstance().addSlowDown();
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onSlowDownAnimationOver);
         }
         else
         {
            CompeteViewControl.getInstance().playTimeoutAnimation();
            CompeteViewControl.getInstance().addAnimationOverListener(onAnimationOver);
         }
         if(!this.isComplete())
         {
            this.startTimer();
         }
      }
      
      private function removeTimer() : void
      {
         PromptControl.getInstance().debugText("移除暗场动画计时器");
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timerComplete",onTimerComplete);
            m_timer = null;
         }
      }
      
      private function startTimer() : void
      {
         PromptControl.getInstance().debugText("启动暗场动画计时器");
         this.removeTimer();
         m_timer = new Timer(4500,1);
         m_timer.addEventListener("timerComplete",onTimerComplete);
         m_timer.start();
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         PromptControl.getInstance().debugText("播放暗场动画");
         CompeteViewControl.getInstance().playBlack();
         this.removeTimer();
      }
      
      private function onDrawAnimationOver(param1:Event) : void
      {
         CompeteViewControl.getInstance().removeAnimationOverListener(onDrawAnimationOver);
         if(this.isComplete())
         {
            this.showEvaluate();
         }
      }
      
      private function onAnimationOver(param1:Event) : void
      {
         CompeteViewControl.getInstance().removeAnimationOverListener(onAnimationOver);
         if(!this.isComplete())
         {
            showResultAnimation();
            this.hideProfileForAnimation();
         }
         else
         {
            this.showEvaluate();
         }
      }
      
      private function showResultAnimation() : void
      {
         if(GameData.me.siteType == 1)
         {
            CompeteViewControl.getInstance().showWin(m_whichSideWin);
         }
         else if(m_isMyWin)
         {
            CompeteViewControl.getInstance().showWin();
         }
         else
         {
            CompeteViewControl.getInstance().showLose();
         }
      }
      
      private function onSlowDownAnimationOver(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onSlowDownAnimationOver);
         if(!this.isComplete())
         {
            showResultAnimation();
            this.hideProfileForAnimation();
         }
         else
         {
            this.showEvaluate();
         }
      }
      
      private function showEvaluate() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         switch(checkPosition())
         {
            case 0:
               _loc2_ = this.m_competeData.leftVictory;
               _loc3_ = this.m_competeData.rightVictory;
               break;
            case 1:
               _loc2_ = this.m_competeData.rightVictory;
               _loc3_ = this.m_competeData.leftVictory;
               break;
            case 2:
               _loc2_ = this.m_competeData.leftVictory;
               _loc3_ = this.m_competeData.rightVictory;
         }
         if(_loc2_ == 0)
         {
            _loc1_ = "对方完胜";
         }
         else if(_loc2_ == 1)
         {
            _loc1_ = "对方胜利";
         }
         else if(_loc2_ == 2)
         {
            if(_loc3_ == 0)
            {
               _loc1_ = "己方完胜";
            }
            else if(_loc3_ == 1)
            {
               _loc1_ = "己方胜利";
            }
            else
            {
               _loc1_ = "平局";
            }
         }
         PromptControl.getInstance().debugText("分出胜负，现在应该显示最终结果！【" + _loc1_ + "】");
         if(staticCFG.currentFightArea != 1 && staticCFG.currentFightArea != 13)
         {
            return;
         }
         if(m_hasGetEvaluate)
         {
            this.showEvaluatePanel();
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
         else
         {
            m_waitEvaluate = true;
         }
      }
      
      public function setType(param1:int) : void
      {
         m_type = param1;
      }
      
      public function showEvaluatePanel() : void
      {
         switch(m_type - 2)
         {
            case 0:
               CompeteViewControl.getInstance().showCompeteEvaluate();
               Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
               break;
            case 9:
               CompeteViewControl.getInstance().showCompete2v2Evaluate();
               Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
               break;
            case 10:
               CompeteViewControl.getInstance().showCompete3v3Evaluate();
               Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
      
      private function hideEvaluatePanel() : void
      {
         switch(m_type - 2)
         {
            case 0:
            case 9:
         }
         m_type = 0;
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         this.hideEvaluatePanel();
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      public function receiveStartReward() : void
      {
         m_competeData.state = 6;
         m_competeData.rewardData.clear();
      }
      
      public function receiveException(param1:int) : void
      {
         PromptControl.getInstance().autoDestroyText("对方玩家已经离线，你获得了胜利！");
         PromptControl.getInstance().debugText("收到玩家[" + param1 + "]异常离线的消息");
         this.removeTimer();
      }
      
      public function receiveOffline(param1:int) : void
      {
         PromptControl.getInstance().debugText("收到玩家[" + param1 + "]离线的消息");
         PromptControl.getInstance().autoDestroyText("对方玩家已经离线，你获得了胜利！");
         this.removeTimer();
      }
      
      public function requestLeave() : void
      {
         net.protocol.compete.Send.requestLeave();
      }
      
      public function isComplete() : Boolean
      {
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            return m_isLastRound == 1;
         }
         if(m_competeData.leftVictory == 2 || m_competeData.rightVictory == 2)
         {
            return true;
         }
         return false;
      }
      
      public function isLeft() : Boolean
      {
         if(this.m_competeData.position == 0)
         {
            return true;
         }
         return false;
      }
      
      public function checkPosition() : int
      {
         if(GameData.me.siteType == 1)
         {
            this.m_competeData.position = 2;
         }
         else if(GameData.me.social <= 1)
         {
            this.m_competeData.position = 0;
         }
         else
         {
            this.m_competeData.position = 1;
         }
         return this.m_competeData.position;
      }
      
      public function checkPositionIsLeft() : Boolean
      {
         if(!m_hasCheckPosition)
         {
            if(GameData.me.social <= 1)
            {
               this.m_competeData.position = 0;
            }
            else
            {
               this.m_competeData.position = 1;
            }
            this.m_hasCheckPosition = true;
         }
         if(this.m_competeData.position == 0)
         {
            return true;
         }
         return false;
      }
      
      public function get competeEvaluateData() : CompeteEvaluateData
      {
         if(!m_competeEvaluateData)
         {
            m_competeEvaluateData = new CompeteEvaluateData();
         }
         return m_competeEvaluateData;
      }
      
      public function get competeCountDownTime() : int
      {
         return 6;
      }
      
      public function getPKEvaluate(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:int = 0) : void
      {
         if(!m_competeEvaluateData)
         {
            m_competeEvaluateData = new CompeteEvaluateData();
         }
         var _loc15_:PlayerData = GameData.g_playerList.getPlayer(param2);
         if(!_loc15_)
         {
            _loc15_ = new PlayerData();
            _loc15_.id = param2;
         }
         _loc15_.objId = param13;
         var _loc14_:CompeteEvaluatePlayerItemData = new CompeteEvaluatePlayerItemData(param1,_loc15_,param5 + param6 + param7 + param8 + param9,param10,param3,param4,param8 / 10,param11,param12);
         PK2Control.getInstance().checkPKIcon(_loc14_);
         this.m_competeEvaluateData.pushPlayerData(_loc14_);
         if(this.m_competeEvaluateData.complete)
         {
            m_hasGetEvaluate = true;
            this.showEvaluatePanel();
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
      
      public function receivePlayerLoadingComplete(param1:int) : void
      {
         this.m_loadingCompleteCount++;
         if(param1 != GameData.g_id)
         {
            ConnectLog.getInstance().writeLog("对面Loading完成");
            FightLoadingControl.getInstance().setCompeteLoadingEnemyProgress(100);
         }
         else
         {
            ConnectLog.getInstance().writeLog("自己Loading完成");
         }
         if(this.m_loadingCompleteCount >= 2)
         {
            FightLoadingControl.getInstance().closeMe();
         }
      }
      
      public function onLoadingFail() : void
      {
         this.m_loadingCompleteCount = 0;
         FightLoadingControl.getInstance().closeMe();
         removeAudienceMask();
         this.removeAudienceBuff();
         this.removeClientBuff();
      }
      
      public function hideProfileForAnimation() : void
      {
         ShortcutControl.getInstance().hideShortCut();
         ShortcutControl.getInstance().hideMoveToStop();
         ShortcutControl.getInstance().hideAudience();
         RoleInfoManager.setProfileVisible(false);
      }
      
      public function showProfile() : void
      {
         ShortcutControl.getInstance().showAudience();
         ShortcutControl.getInstance().showShortCut();
         ShortcutControl.getInstance().showMoveToStop();
         RoleInfoManager.setProfileVisible(true);
      }
      
      public function receivePKState(param1:int) : void
      {
         if(param1 == 0)
         {
            this.m_competeData.isPKOpen = false;
         }
         else
         {
            this.m_competeData.isPKOpen = true;
         }
      }
      
      public function get isPKOpen() : Boolean
      {
         return this.m_competeData.isPKOpen;
      }
      
      public function announcePKOpen() : void
      {
         PromptControl.getInstance().autoDestroyText("校场正在维护中，暂时无法使用");
      }
      
      public function startChangeServer(param1:int) : void
      {
         m_hasShowOrbmentSkill = false;
         this.m_hasShowOrbmentSkill = false;
         this.m_otherSlotData = null;
         RoomControl.getInstance().addAwakeMovieRes();
         m_fightId = param1;
         LoadingDataModel.getInstance().updateOtherSoulId(10013);
         FightLoadingControl.getInstance().type = 2;
         FightLoadingControl.getInstance().setCompeteLoadingEnding(1);
         FightLoadingControl.getInstance().start(null,true);
         Global.g_LocalEvents.addEventListener("ROOM_MATCH_LINK_FIGHTSERVER_SUCCESS",onMatchLinkFightServerSuccess);
      }
      
      public function getFightId() : int
      {
         return m_fightId;
      }
      
      private function onMatchLinkFightServerSuccess(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("ROOM_MATCH_LINK_FIGHTSERVER_SUCCESS",onMatchLinkFightServerSuccess);
         this.requestEnterFightServerByFightID(param1.Parameter[0] as String,param1.Parameter[1] as String,m_fightId);
      }
      
      public function requestEnterFightServerByFightID(param1:String, param2:String, param3:int) : void
      {
         PromptControl.getInstance().debugText("向PK服务器发送Token和用户名:用户名" + param1 + " token：" + param2 + " fightId:" + param3);
         ConnectLog.getInstance().writeLog("请求登录战斗服");
         net.protocol.switchServer.Send.requestLoginPk(param1,param2,param3,RoomControl.getInstance().isAudience);
      }
      
      public function receiveAudienceEnter(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:PlayerData = GameData.g_playerList.getPlayer(param1);
         if(_loc5_.social <= 1)
         {
            m_competeData.leftVictory = param2;
         }
         else
         {
            m_competeData.rightVictory = param2;
         }
         var _loc6_:PlayerData = GameData.g_playerList.getPlayer(param3);
         if(_loc6_.social <= 1)
         {
            m_competeData.leftVictory = param4;
         }
         else
         {
            m_competeData.rightVictory = param4;
         }
         RoleInfoManager.setCompeteCount_StaticPos(this.m_competeData.leftVictory,this.m_competeData.rightVictory);
      }
   }
}

