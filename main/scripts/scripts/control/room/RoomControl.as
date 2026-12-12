package control.room
{
   import cfg.Global;
   import cfg.constCFG;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.compete.CompeteModule;
   import control.data.DataSkillControl;
   import control.pass.PassControl;
   import control.player.RolePlayerControl;
   import control.prompt.PromptWindowControl;
   import control.ui.ChatMessageControl;
   import cookie.CacheData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import data.RoleData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.loading.LoadingDataModel;
   import data.passData.LimitGroupData;
   import data.passData.PassData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import func.barracks.godCamp.GodCampControl;
   import func.chaosDemo.ChaosDemoControl;
   import func.delayMsg.DelayMsgControl;
   import func.desperatePass.DesperatePassControl;
   import func.gradualOpen.GradualOpenModule;
   import func.mission.MissionModule;
   import func.roomInvite.RoomInviteControl;
   import func.soulTalk.SoulTalkControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.superEvolution.SuperEvolutionModule;
   import module.ModuleWithProgressBar;
   import net.protocol.adventure.Send;
   import net.protocol.compete.Send;
   import net.protocol.room.Send;
   import net.protocol.switchServer.Send;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.teamHall.TeamHallControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.evaluate.TeamEvaluateControl;
   import ui.loading.FightLoadingControl;
   import ui.newReward.RewardControl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.room.CompeteRoomList;
   import ui.room.CompeteRoomPanel;
   import ui.room.CreatRoomPanel;
   import ui.room.EnterRoomPanel;
   import ui.room.PK2.PK2ChannelControler;
   import ui.room.PK2.PK2RoomList;
   import ui.room.PK2.PK2RoomPanel;
   import ui.room.PKKing.PKKingControl;
   import ui.room.PassRoomList;
   import ui.room.PassRoomPanel;
   import ui.room.RoomListPanel;
   import ui.room.RoomLoadingPanel;
   import ui.room.RoomPanel;
   import ui.room.Speed.SpeedRoomList;
   import ui.room.Speed.SpeedRoomPanel;
   import ui.room.arena.ArenaController;
   import ui.room.arena.ArenaRoomListPanel;
   import ui.room.arena.ArenaRoomPanel;
   import ui.room.hunterSoul.HunterSoulRoomList;
   import ui.room.hunterSoul.HunterSoulRoomPanel;
   import ui.room.jianzhong.JianzhongRoomListPanel;
   import ui.room.jianzhong.JianzhongRoomPanel;
   import ui.room.pk3.PK3ChannelControler;
   import ui.room.pk3.PK3RoomList;
   import ui.room.pk3.PK3RoomPanel;
   import ui.room.pkInvite.PKInviteRoomList;
   import ui.room.pkInvite.PKInviteRoomPanel;
   import ui.room.pkNewRoom.ui.PkAllRoomListPanel;
   import ui.room.pkNewRoom.ui.PkAllRoomPanel;
   import ui.room.prepareFight.PrepareFightRoomList;
   import ui.room.prepareFight.PrepareFightRoomPanel;
   import ui.soul.SoulControl;
   import ui.story.NewStoryModule;
   import utils.ConnectLog;
   import utils.DateManage;
   
   public class RoomControl extends ModuleWithProgressBar
   {
      
      private static var g_instance:RoomControl;
      
      private var m_stateData:RoomStateData;
      
      private var m_loadingPanel:RoomLoadingPanel;
      
      private var m_competeRoomPanel:CompeteRoomPanel;
      
      private var m_competeRoomListPanel:CompeteRoomList;
      
      private var m_passRoomPanel:PassRoomPanel;
      
      private var m_passRoomList:PassRoomList;
      
      private var m_speedRoomListPanel:SpeedRoomList;
      
      private var m_speedRoomPanel:SpeedRoomPanel;
      
      private var m_pk2RoomPanel:PK2RoomPanel;
      
      private var m_pk3RoomPanel:PK3RoomPanel;
      
      private var m_pkInviteRoomPanel:PKInviteRoomPanel;
      
      private var m_pkAllRoomPanel:PkAllRoomPanel;
      
      private var m_hunterSoulRoomPanel:HunterSoulRoomPanel;
      
      private var m_hunterSoulRoomList:HunterSoulRoomList;
      
      private var m_prepareFightRoomPanel:PrepareFightRoomPanel;
      
      private var m_prepareFightRoomList:PrepareFightRoomList;
      
      private var m_creatRoomPanel:CreatRoomPanel;
      
      private var m_enterPassWordPanel:EnterRoomPanel;
      
      private var m_pk2RoomList:PK2RoomList;
      
      private var m_pk3RoomList:PK3RoomList;
      
      private var m_pkInviteRoomList:PKInviteRoomList;
      
      private var m_pkAllRoomList:PkAllRoomListPanel;
      
      public var isAudience:int;
      
      private var m_sceneInfo:Array;
      
      private var m_fightId:int;
      
      private var m_timeLimitTimer:Timer;
      
      public var myBestTime:int;
      
      private var m_arenaRoomList:ArenaRoomListPanel;
      
      private var m_arenaRoomPanel:ArenaRoomPanel;
      
      public var frame60State:Array = [0,0];
      
      public var createRoomTime:Number = 0;
      
      private var m_subSelectIndex:int = -1;
      
      private var m_rootSelectIndex:int = -1;
      
      private var m_roomTempPlayerDataDic:Dictionary = new Dictionary();
      
      private var m_waitLeaveRoomFunc:Function;
      
      private var m_quickId:int = -1;
      
      private var _adventureId:int;
      
      public var _alert:Boolean = false;
      
      private var m_showSoulId:int;
      
      private var m_showHunterData:HunterData;
      
      public var m_roomListDic:Dictionary = new Dictionary();
      
      public var m_roomPanelDic:Dictionary = new Dictionary();
      
      public function RoomControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("TestRoomControl单例");
         }
         m_stateData = new RoomStateData();
         this.m_barType = 2;
      }
      
      public static function getInstance() : RoomControl
      {
         if(!g_instance)
         {
            g_instance = new RoomControl();
         }
         return g_instance;
      }
      
      public static function canEnterRoom(param1:int) : Boolean
      {
         if(!AdventureMapContorl.getInstance().checkActivityOpen(param1))
         {
            return false;
         }
         var _loc5_:PassData = GameData.g_passKeyBox.getValue(param1);
         if(GameData.me.level < _loc5_.lvS && SportGameThirdControl.getInstance().dataChiBi.checkIsChiBi(_loc5_) == false)
         {
            PromptControl.getInstance().autoDestroyText("你需要一个" + _loc5_.lvS + "级的武魂");
            return false;
         }
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc3_:Array = AdventureModel.getInstance().getDataById(param1).countList;
         var _loc4_:int = int(_loc3_[0]);
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            _loc4_ += _loc3_[1];
         }
         if(_loc2_ >= _loc4_)
         {
            if(!checkEnterAssistFight(param1))
            {
               PromptControl.getInstance().autoDestroyText("今天的进入次数到达上限");
               return false;
            }
         }
         return true;
      }
      
      public static function checkCanAssistFight(param1:int) : Boolean
      {
         return param1 == 710001 || param1 == 710002 || param1 == 710003 || param1 == 280002 || param1 == 280012 || param1 == 280022 || param1 == 280032;
      }
      
      public static function checkEnterAssistFight(param1:int) : Boolean
      {
         return GameData.me.assistFight > 0 && checkCanAssistFight(param1);
      }
      
      public static function getPassTimeStr(param1:int) : Array
      {
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         if(_loc3_ == null)
         {
            return [0,0];
         }
         var _loc4_:Array = _loc3_.countList;
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            if(_loc2_ < _loc4_[0])
            {
               _loc6_ = _loc4_[0] - _loc2_ + "/";
               _loc5_ = _loc4_[1] + "/";
            }
            else
            {
               _loc6_ = "0/";
               _loc5_ = _loc4_[0] + _loc4_[1] - _loc2_ + "/";
            }
         }
         else
         {
            _loc6_ = _loc4_[0] - _loc2_ + "/";
            _loc5_ = "0/";
         }
         _loc6_ += _loc4_[0];
         _loc5_ += _loc4_[1];
         return [_loc6_,_loc5_];
      }
      
      public function get roomTempPlayerDataDic() : Dictionary
      {
         return m_roomTempPlayerDataDic;
      }
      
      public function get subSelectIndex() : int
      {
         return m_subSelectIndex;
      }
      
      public function set subSelectIndex(param1:int) : void
      {
         m_subSelectIndex = param1;
      }
      
      public function set rootSelectIndex(param1:int) : void
      {
         m_rootSelectIndex = param1;
      }
      
      public function get rootSelectIndex() : int
      {
         return m_rootSelectIndex;
      }
      
      public function startLoadingResouece() : void
      {
         this.loadSwf("GPIntroduce_StoryRoom",false);
         this.loadSwf("GPIntroduce_Room_LeftTimes",false);
         this.loadSwf("CompeteRoomResource",false);
         this.loadSwf("RoomCommonResource",false);
         this.loadSwf("DialogPanel",false);
         this.loadSwf("CompeteAnimation",false);
         this.loadSwf("AlivePanel",false);
         this.loadSwf("PassRoomPanel",true);
      }
      
      public function get passRoomList() : PassRoomList
      {
         return this.m_passRoomList;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_competeRoomListPanel = new CompeteRoomList(null);
         m_competeRoomPanel = new CompeteRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoomPanel_Mc") as MovieClip);
         m_pk2RoomPanel = new PK2RoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoomPanel_Mc") as MovieClip);
         m_pk3RoomPanel = new PK3RoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoomPanel_Mc") as MovieClip);
         m_pkInviteRoomPanel = new PKInviteRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoomPanel_Mc") as MovieClip);
         m_pkAllRoomPanel = new PkAllRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoomPanel_Mc") as MovieClip);
         m_passRoomPanel = new PassRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_PassRoomPanel_Mc") as MovieClip,3);
         m_passRoomList = new PassRoomList(null);
         m_speedRoomListPanel = new SpeedRoomList(null);
         m_speedRoomPanel = new SpeedRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_PassRoomPanel_Mc") as MovieClip,3);
         m_hunterSoulRoomList = new HunterSoulRoomList(null);
         m_hunterSoulRoomPanel = new HunterSoulRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_PassRoomPanel_Mc") as MovieClip);
         m_prepareFightRoomList = new PrepareFightRoomList(null);
         m_prepareFightRoomPanel = new PrepareFightRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_PassRoomPanel_Mc") as MovieClip);
         m_pk2RoomList = new PK2RoomList();
         m_pkAllRoomList = new PkAllRoomListPanel();
         m_pk3RoomList = new PK3RoomList();
         m_pkInviteRoomList = new PKInviteRoomList();
         m_arenaRoomList = new ArenaRoomListPanel();
         m_arenaRoomPanel = new ArenaRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoomPanel_Mc") as MovieClip);
         Global.g_CatchCatModule.pushObjectOnContainer(69,"Sj_CatchCat_HuatuoWeapon",m_competeRoomListPanel,658,504,-1);
         if(this.m_stateData.isRoomOpen)
         {
            this.refresh();
         }
      }
      
      public function refresh() : void
      {
         if(TeamHallControl.getInstance().checkInTeamHallPanel() || DesperatePassControl.getInstance().checkInDesperatePassPanel() || ChaosDemoControl.getInstance().checkInChaosDemoPanel())
         {
            return;
         }
         if(this.m_isComplete)
         {
            this.m_stateData.isInTime = this.checkTime(this.m_stateData.roomType);
            if(this.checkHasTime(this.m_stateData.roomType))
            {
               this.setTimeLimitTimer();
            }
            else
            {
               this.removeTimeLimitTimer();
            }
            this.m_competeRoomPanel.update();
            this.m_pk2RoomPanel.update();
            this.m_pk3RoomPanel.update();
            this.m_pkInviteRoomPanel.update();
            this.m_passRoomPanel.update();
            this.m_passRoomList.update();
            this.m_speedRoomListPanel.update();
            this.m_speedRoomPanel.update();
            this.m_hunterSoulRoomList.update();
            this.m_hunterSoulRoomPanel.update();
            this.m_prepareFightRoomList.update();
            this.m_prepareFightRoomPanel.update();
            this.m_pkAllRoomList.update();
            this.m_arenaRoomList.update();
            this.m_arenaRoomPanel.update();
            updatePanel(13,1);
            updatePanel(13,2);
            this.resetRoomMateProfile();
         }
         else if(!this.m_isLoading)
         {
            if(this.m_stateData.isRoomOpen)
            {
               this.startLoadingResouece();
            }
         }
         PKKingControl.getInstance().refresh();
         GodCampControl.getInstance().update(7);
      }
      
      public function refreshSpeedCompeteRoom() : void
      {
         if(this.m_speedRoomListPanel && this.m_speedRoomListPanel.isPopUp)
         {
            this.m_speedRoomListPanel.update();
         }
      }
      
      private function setTimeLimitTimer() : void
      {
         if(!m_timeLimitTimer)
         {
            m_timeLimitTimer = new Timer(1000);
            m_timeLimitTimer.addEventListener("timer",onTimeLimitTimer);
            m_timeLimitTimer.start();
         }
      }
      
      private function removeTimeLimitTimer() : void
      {
         if(m_timeLimitTimer)
         {
            m_timeLimitTimer.removeEventListener("timer",onTimeLimitTimer);
            m_timeLimitTimer.stop();
            m_timeLimitTimer = null;
         }
      }
      
      private function onTimeLimitTimer(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = false;
         if(this.checkHasTime(this.m_stateData.roomType))
         {
            _loc2_ = this.checkTime(this.m_stateData.roomType);
            if(_loc2_ != this.m_stateData.isInTime)
            {
               this.refresh();
            }
         }
         else
         {
            this.removeTimeLimitTimer();
         }
      }
      
      public function openAllPkRoomListPanel(param1:int = 1, param2:int = 4) : void
      {
         m_rootSelectIndex = param1;
         m_subSelectIndex = param2;
         openHallPanel(11,true);
      }
      
      public function openHallPanel(param1:int = 0, param2:Boolean = false, param3:* = null) : void
      {
         if(m_passRoomList && m_passRoomList.isPopUp)
         {
            m_passRoomList.hide();
         }
         if(param1 != 0)
         {
            this.m_stateData.panelType = param1;
         }
         if(param1 == 11 && param3 != null)
         {
            m_rootSelectIndex = param3;
         }
         if(this.m_isComplete)
         {
            this.m_stateData.isRoomOpen = true;
            if(param2)
            {
               this.m_stateData.clearRoomListArr();
               this.requestRoomList(this.m_stateData.roomType);
            }
            this.refresh();
         }
         else
         {
            this.m_stateData.isRoomOpen = true;
            trace("打开roomPanel，未加载成功。");
            if(!this.m_isLoading)
            {
               this.startLoadingResouece();
            }
         }
         PKRaceControl.getInstance().getWheelInfo();
      }
      
      public function setRoomType(param1:int) : void
      {
         if(this.m_stateData.roomType != param1)
         {
            if(this.nowIsInRoom)
            {
               PromptControl.getInstance().debugText("修改房间类型，但是玩家正在房间中由" + this.m_stateData.roomType + "改成" + param1);
            }
            else
            {
               this.m_stateData.roomType = param1;
               this.requestRoomList(param1);
               this.m_stateData.clearRoomListArr();
               this.refresh();
            }
         }
      }
      
      public function get isRoomOwner() : Boolean
      {
         return this.m_stateData.isRoomOwner;
      }
      
      public function get isReady() : Boolean
      {
         return this.m_stateData.isReady;
      }
      
      public function get isStartMatch() : Boolean
      {
         return this.m_stateData.isStartMatch;
      }
      
      public function get isInRoom() : Boolean
      {
         return this.m_stateData.isInRoom;
      }
      
      public function checkInRoomType(param1:int) : Boolean
      {
         return isInRoom && param1 == this.stateData.roomType;
      }
      
      public function checkInWheelRoom() : Boolean
      {
         return isInRoom && (this.stateData.roomType == 44 || this.stateData.roomType == 45 || this.stateData.roomType == 46 || this.stateData.roomType == 47 || this.stateData.roomType == 48 || this.stateData.roomType == 49);
      }
      
      public function checkInPKWheelRoom() : Boolean
      {
         return isInRoom && (this.stateData.roomType == 46 || this.stateData.roomType == 47 || this.stateData.roomType == 48);
      }
      
      public function checkInPKWheelBeastMode() : Boolean
      {
         return checkInPKWheelRoom() && PKRaceControl.getInstance().curMode == 2;
      }
      
      public function checkInSendReportRoom() : Boolean
      {
         return isInRoom && (this.stateData.roomType == 1 || this.stateData.roomType == 4 || this.stateData.roomType == 5 || this.stateData.roomType == 7 || this.stateData.roomType == 8 || this.stateData.roomType == 11 || this.stateData.roomType == 12 || this.stateData.roomType == 13 || this.stateData.roomType == 14 || this.stateData.roomType == 18 || this.stateData.roomType == 55 || this.stateData.roomType == 56);
      }
      
      public function set isInRoom(param1:Boolean) : void
      {
         this.m_stateData.isInRoom = param1;
         if(param1)
         {
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_CHANGE_SOUL",onChangeSoul);
         }
         else
         {
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
            Global.g_LocalEvents.removeEventListener("NEW_GUIDE_CHANGE_SOUL",onChangeSoul);
         }
         if(!PKRaceControl.getInstance().checkPKRacePanelPop() && !BeastRaceControl.getInstance().checkRacePanelPop() && !TeamHallControl.getInstance().checkInTeamHallPanel() && !DesperatePassControl.getInstance().checkInDesperatePassPanel() && !ChaosDemoControl.getInstance().checkInChaosDemoPanel() && !QiHunPassControl.getInstance().checkInQiHunPassPanel)
         {
            this.refresh();
         }
         if(!param1)
         {
            if(RoomControl.getInstance().passRoomPanel)
            {
               if(RoomControl.getInstance().passRoomPanel.isPopUp)
               {
                  RoomControl.getInstance().passRoomPanel.hide();
               }
            }
         }
      }
      
      private function onChangeSoul(param1:GameEvent) : void
      {
         if(this.m_stateData.panelType == 8 && this.isInRoom)
         {
            this.refresh();
         }
      }
      
      public function get nowIsInRoom() : Boolean
      {
         return this.m_stateData.nowIsInRoom;
      }
      
      public function set nowIsInRoom(param1:Boolean) : void
      {
         this.m_stateData.nowIsInRoom = param1;
         if(!PKRaceControl.getInstance().checkPKRacePanelPop())
         {
            this.refresh();
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         RoomInviteControl.getInstance().closePanel();
         if(staticCFG.currentFightArea == 0 || staticCFG.currentFightArea == 7)
         {
            TeamEvaluateControl.getInstance().clear();
            RewardControl.getInstance().clear();
            if(staticCFG.currentFightArea == 7)
            {
               if(CacheData.getInstance().checkLookBattleStory(RoomControl.getInstance().stateData.roomType) == 1)
               {
                  net.protocol.adventure.Send.requestAIStart();
               }
            }
         }
         if(staticCFG.currentFightArea == 0)
         {
            if(this.m_stateData.isInRoom)
            {
               RewardControl.getInstance().closePanel();
               RewardControl.getInstance().clear();
               if(this.checkCurrentType() == 1)
               {
                  this.requestLeaveRoom();
               }
            }
            else
            {
               Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
            }
            this.refresh();
         }
      }
      
      public function onClickPlayer(param1:int, param2:int = 0) : void
      {
         if(this.m_stateData.isReady)
         {
            PromptControl.getInstance().autoDestroyText("你现在处于准备状态无法切换位置");
            return;
         }
         if(param1 == -1)
         {
            return;
         }
         this.requestChangePlace(param1,param2);
      }
      
      public function getMaxAudienceNum() : int
      {
         var _loc2_:int = 0;
         var _loc1_:CompeteChannelData = null;
         if(RoomControl.getInstance().stateData)
         {
            _loc2_ = RoomControl.getInstance().stateData.roomType;
            _loc1_ = CompeteChannelDataControl.getInstance().getChannelData(_loc2_);
            if(_loc1_)
            {
               return _loc1_.maxAudienceNum;
            }
         }
         return 0;
      }
      
      public function changeSiteInInvite(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         if(param1 == 0)
         {
            if(getEnablePos() == -1)
            {
               PromptControl.getInstance().autoDestroyText("参战人数已满");
            }
            else
            {
               onClickPlayer(getEnablePos(),param1);
            }
         }
         else if(stateData.audienceArr.length >= getMaxAudienceNum())
         {
            PromptControl.getInstance().autoDestroyText("座无虚席");
         }
         else if(stateData.getPlayerArr().length <= 1)
         {
            PromptControl.getInstance().autoDestroyText("参战人数不足");
         }
         else
         {
            _loc2_ = stateData.getFirstEnableAudiencePos();
            onClickPlayer(_loc2_,param1);
         }
      }
      
      private function getEnablePos() : int
      {
         var _loc2_:int = 0;
         var _loc1_:RoomPlayerItemData = null;
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            _loc1_ = stateData.getRoomPlayerByIndex(_loc2_);
            if(!_loc1_)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function checkTime(param1:int) : Boolean
      {
         return checkInTime(param1);
      }
      
      private function checkInTime(param1:int) : Boolean
      {
         var _loc6_:AdventureData = null;
         var _loc7_:Array = null;
         var _loc2_:Date = null;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc8_:int = this.checkRoomType(param1);
         if(_loc8_ == 2 || _loc8_ == 1)
         {
            _loc6_ = AdventureModel.getInstance().getDataById(param1);
            if(_loc6_.iTimeLimitType != 1)
            {
               return true;
            }
            if(_loc6_.timeList.length >= 1)
            {
               _loc2_ = DateManage.getInstance().getCheckedTime();
               _loc9_ = _loc2_.dayUTC;
               _loc5_ = _loc2_.hoursUTC;
               _loc3_ = _loc2_.minutesUTC;
               _loc4_ = false;
               for each(_loc7_ in _loc6_.timeList)
               {
                  if(!(int(_loc7_[4]) == 1 && !DateManage.getInstance().isHoliday))
                  {
                     if((_loc5_ > _loc7_[0] || _loc5_ == _loc7_[0] && _loc3_ >= _loc7_[1]) && (_loc5_ < _loc7_[2] || _loc5_ == _loc7_[2] && _loc3_ < _loc7_[3]))
                     {
                        _loc4_ = true;
                     }
                  }
               }
               if(!_loc4_)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public function checkHasTime(param1:int) : Boolean
      {
         var _loc2_:AdventureData = null;
         var _loc3_:int = this.checkRoomType(param1);
         if(_loc3_ == 2 || _loc3_ == 1)
         {
            _loc2_ = AdventureModel.getInstance().getDataById(param1);
            if(_loc2_.timeList.length >= 1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function onCreatRoom(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:String = null;
         var _loc5_:int = 0;
         if(!this.checkLevelEnough(param1,true))
         {
            return;
         }
         if(!this.checkGPEnough(param1))
         {
            return;
         }
         if(!m_creatRoomPanel)
         {
            _loc2_ = Global.g_ResourcesManager.getResForDisObj("RoomCommonResource_CreatRoomPanel_Mc") as MovieClip;
            if(!_loc2_)
            {
               return;
            }
            m_creatRoomPanel = new CreatRoomPanel(_loc2_);
            m_creatRoomPanel.x = 300;
            m_creatRoomPanel.y = 150;
         }
         var _loc4_:int = this.checkRoomType(param1);
         createRoomTime = DateManage.getInstance().getCheckedTime().time / 1000;
         if(_loc4_ == 2)
         {
            if(!checkTime(param1))
            {
               PromptControl.getInstance().autoDestroyText("开放时间未到");
            }
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(_loc4_ == 8)
         {
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(_loc4_ == 9)
         {
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(_loc4_ == 13)
         {
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(_loc4_ == 1)
         {
            if(!checkTime(param1))
            {
               PromptControl.getInstance().autoDestroyText("开放时间未到");
            }
            this.requestCreatRoom(param1,GameData.me.name + "的航船","");
         }
         else if(_loc4_ == 5)
         {
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(_loc4_ == 6)
         {
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(_loc4_ == 7)
         {
            m_creatRoomPanel.reset(param1);
            m_creatRoomPanel.show();
         }
         else if(_loc4_ == 10)
         {
            m_creatRoomPanel.reset(param1);
            this.m_creatRoomPanel.show();
         }
         else if(CompeteModule.getInstance().isPKOpen)
         {
            _loc3_ = "";
            if(GameData.me.name.length > 3)
            {
               _loc3_ = GameData.me.name;
            }
            else
            {
               _loc3_ = GameData.me.name + "在此";
            }
            if(PKKingControl.getInstance().checkIsPkking(param1))
            {
               _loc5_ = CompeteChannelDataControl.getInstance().getCurrentPkKingChannel();
               this.requestCreatRoom(_loc5_,_loc3_,"");
               PKKingControl.getInstance().channelId = _loc5_;
            }
            else
            {
               this.requestCreatRoom(param1,_loc3_,"");
            }
         }
         else
         {
            CompeteModule.getInstance().announcePKOpen();
         }
      }
      
      public function openPassWordPanel(param1:int, param2:int = 0) : void
      {
         if(!m_enterPassWordPanel)
         {
            m_enterPassWordPanel = new EnterRoomPanel(Global.g_ResourcesManager.getResForDisObj("RoomCommonResource_EnterRoomPasswordPanel_Mc") as MovieClip);
            m_enterPassWordPanel.x = 300;
            m_enterPassWordPanel.y = 150;
         }
         m_enterPassWordPanel.roomId = param1;
         m_enterPassWordPanel.siteType = param2;
         m_enterPassWordPanel.reset();
         this.m_enterPassWordPanel.show();
      }
      
      public function startLoading() : void
      {
         var _loc2_:int = 0;
         this.m_loadingPanel.clearPlayer();
         var _loc1_:Array = this.m_stateData.getPlayerArr();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            this.m_loadingPanel.addPlayer((_loc1_[_loc2_] as RoomPlayerItemData).playerData);
            _loc2_++;
         }
         Global.g_LocalEvents.addEventListener("ROOM_LINK_FIGHTSERVER_SUCCESS",onLinkFightServerSuccess);
      }
      
      private function onLinkFightServerSuccess(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("ROOM_LINK_FIGHTSERVER_SUCCESS",onLinkFightServerSuccess);
         this.requestEnterFightServerFromRoom(param1.Parameter[0] as String,param1.Parameter[1] as String);
         Global.g_LocalEvents.addEventListener("ROOM_RETURN_GAME_SERVER",onReturnGameServer);
      }
      
      private function onReturnGameServer(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("ROOM_RETURN_GAME_SERVER",onReturnGameServer);
         this.refresh();
      }
      
      public function startMatchLoading(param1:int, param2:Array) : void
      {
         var _loc6_:int = 0;
         trace("开始匹配的loading图");
         this.m_loadingPanel.clearPlayer();
         var _loc3_:Array = this.m_stateData.getPlayerArr();
         CompeteModule.getInstance().sceneId = param1;
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            this.m_loadingPanel.addPlayer((_loc3_[_loc6_] as RoomPlayerItemData).playerData);
            _loc5_.push((_loc3_[_loc6_] as RoomPlayerItemData).playerData.id);
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            this.m_loadingPanel.addPlayer(param2[_loc6_],1);
            _loc4_.push((param2[_loc6_] as PlayerData).id);
            _loc6_++;
         }
         CompeteModule.getInstance().enemyArr = _loc4_;
         CompeteModule.getInstance().friendlyArr = _loc5_;
      }
      
      public function setCompeteLoadingProgress(param1:int, param2:Number) : void
      {
         this.m_loadingPanel.playerLoadProgress(param1,param2);
      }
      
      public function setMeCompeteLoadingComplete() : void
      {
         this.m_loadingPanel.playerLoadComplete(GameData.g_id);
         this.requestLoadingComplete();
      }
      
      public function receiveSceneInfo(param1:int, param2:int, param3:int) : void
      {
         m_sceneInfo = [param1,param2,param3];
      }
      
      public function receiveGameStart() : void
      {
         trace("游戏开始");
         this.refresh();
      }
      
      public function receiveSelfLinkComplete() : void
      {
         this.m_loadingPanel.playerLinkComplete(GameData.g_id);
         CompeteModule.getInstance().receiveStartLoading();
      }
      
      public function receivePlayerLinkComplete(param1:int) : void
      {
         this.m_loadingPanel.playerLinkComplete(param1);
      }
      
      public function checkShouldSwitchLine() : Boolean
      {
         var _loc1_:int = this.checkCurrentType();
         if(_loc1_ == 8)
         {
            return true;
         }
         if(_loc1_ == 9)
         {
            return true;
         }
         return false;
      }
      
      public function receiveLeaveRoom() : void
      {
         if(checkShouldSwitchLine())
         {
            if(staticCFG.currentFightArea == 0)
            {
               PK2SwitchServerControl.getInstance().requestReturn();
            }
            else
            {
               DelayMsgControl.getInstance().pushOutSceneDelayCallBack(onSwitchMapCheckReturn);
            }
         }
         CompeteModule.getInstance().removeAudienceBuff();
         GameData.me.siteType = 0;
         for(var _loc1_ in m_roomTempPlayerDataDic)
         {
            delete m_roomTempPlayerDataDic[_loc1_];
         }
         RoomInviteControl.getInstance().closePanel();
         FightLoadingControl.getInstance().closeMe();
         this.isInRoom = false;
         PKRaceControl.getInstance().leaveRoomSuccess();
         if(!PKRaceControl.getInstance().checkPKRacePanelPop() && !TeamHallControl.getInstance().checkInTeamHallPanel() && this.m_stateData.roomType != 181852 && !QiHunPassControl.getInstance().isQiHunPassId(this.m_stateData.roomType))
         {
            this.requestRoomList(this.m_stateData.roomType);
            this.refresh();
         }
         if(m_waitLeaveRoomFunc != null)
         {
            m_waitLeaveRoomFunc();
            m_waitLeaveRoomFunc = null;
         }
      }
      
      private function onSwitchMapCheckReturn() : void
      {
         if(this.checkIsLessPlayer() && this.checkShouldSwitchLine())
         {
            PK2SwitchServerControl.getInstance().requestReturn();
         }
      }
      
      private function onSwitchMapCheckRoomReturn() : void
      {
         if(this.checkIsLessPlayer() && this.checkShouldSwitchLine())
         {
            PK2SwitchServerControl.getInstance().requestRoomReturn();
         }
      }
      
      private function checkIsLessPlayer() : Boolean
      {
         if(staticCFG.isPK2Compete)
         {
            return this.m_stateData.playerCount <= 1;
         }
         if(staticCFG.isPK3Compete)
         {
            return this.m_stateData.playerCount <= 2;
         }
         return false;
      }
      
      private function openConfirmAudienceDialog() : void
      {
         var _loc2_:String = "房间已满，是否进入旁观？";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
         _loc1_.yesLabel = "确认";
         _loc1_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function receiveEnterRoomFail(param1:int, param2:int = -1) : void
      {
         var _loc3_:AdventureData = null;
         if(param2 == -1)
         {
            param2 = this.m_stateData.roomType;
         }
         if(param2 == this.m_stateData.roomType || param2 == 0)
         {
            this.requestRoomList(this.m_stateData.roomType);
         }
         switch(param1)
         {
            case 0:
               if(this.checkCurrentType() == 3)
               {
                  creatThisRoom();
               }
               else if(this.m_stateData.roomType == 199602 || this.m_stateData.roomType == 199702)
               {
                  PromptControl.getInstance().autoDestroyText("您出战的武魂不是转生武魂");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("房间不存在");
               }
               break;
            case 1:
               if(this.checkRoomType(param2) == 2 || this.checkRoomType(param2) == 1)
               {
                  HintTextControl.getInstance().showMsgById(1608);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("房间人数已满");
               }
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("密码错误");
               break;
            case 3:
               HintTextControl.getInstance().showMsgById(1606);
               break;
            case 4:
               if(this.checkRoomType(param2) == 8 || this.checkRoomType(param2) == 9)
               {
                  PromptControl.getInstance().autoDestroyText("PK等级不符合，无法加入房间");
               }
               else
               {
                  _loc3_ = AdventureModel.getInstance().getDataById(param2);
                  if(_loc3_)
                  {
                     if(GameData.me.level > _loc3_.maxLevel)
                     {
                        HintTextControl.getInstance().showMsgByIdArg(1614,[_loc3_.maxLevel]);
                     }
                     else if(GameData.me.level < _loc3_.minLevel)
                     {
                        HintTextControl.getInstance().showMsgByIdArg(1604,[_loc3_.minLevel]);
                     }
                     else
                     {
                        PromptControl.getInstance().autoDestroyText("出战武魂等级不符");
                     }
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("出战武魂等级不符");
                  }
               }
               break;
            case 5:
               HintTextControl.getInstance().showMsgById(1603);
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("你没有出战武魂");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("你的武魂不符合关卡限制。");
               break;
            case 8:
               if(this.checkRoomType(param2) == 2 || this.checkRoomType(param2) == 1)
               {
                  HintTextControl.getInstance().showMsgById(1607);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("队伍正在战斗，无法加入");
               }
               break;
            case 9:
               HintTextControl.getInstance().showMsgByIdArg(1612,["低级木材"]);
               break;
            case 10:
               HintTextControl.getInstance().showMsgByIdArg(1612,["低级食材"]);
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("现在不是关卡开放时间。");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("已经超过每天可以进入的次数");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("兵贵神速尚未开放");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("该活动只在222线开放");
               break;
            case 15:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("阵营不符或功勋不足");
               break;
            case 16:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("先完成登月计划第一章");
               break;
            case 17:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("该场景下无法进入此副本");
               break;
            case 18:
               PromptControl.getInstance().autoDestroyText("出战武魂已过期");
         }
      }
      
      public function showCreateRoom() : void
      {
         HintTextControl.getInstance().showMsgById(1902,creatThisRoom);
      }
      
      private function creatThisRoom() : void
      {
         this.onCreatRoom(this.m_stateData.roomType);
      }
      
      public function receiveKickMyself() : void
      {
         this.m_stateData.isInRoom = false;
         this.refresh();
      }
      
      public function receiveRoomList(param1:int, param2:Array) : void
      {
         this.m_stateData.getRoomList(param1,param2);
         if(this.m_competeRoomListPanel)
         {
            this.m_competeRoomListPanel.onGetNewListArr();
         }
         if(this.m_passRoomList)
         {
            this.m_passRoomList.onGetNewListArr();
         }
         this.refresh();
      }
      
      public function receiveChangePlayerState(param1:int, param2:int) : void
      {
         this.m_stateData.changePlayerState(param1,param2);
         if(param1 == GameData.g_id)
         {
            if(param2 == 0)
            {
               Global.g_LocalEvents.removeEventListener("Pass_Loading_Prepare",onPassStartLoading);
            }
            else
            {
               Global.g_LocalEvents.addEventListener("Pass_Loading_Prepare",onPassStartLoading);
            }
         }
         this.refresh();
      }
      
      public function receiveRoomChangeOwner(param1:int) : void
      {
         this.m_stateData.changeOwner(param1);
         ArenaController.instance.onSetKillNum(0);
      }
      
      public function receiveCreatRoomMsg(param1:int, param2:int, param3:String, param4:int = 1) : void
      {
         this.m_stateData.setRoomData(param1,param2,param3,param4);
         this.m_stateData.clearPlayer();
         MissionModule.getInstance().openOrCloseTaskList(false);
         GradualOpenModule.getInstance().setPreOpenVisible(false);
         if(this.checkCurrentType() == 1)
         {
            this.m_stateData.movePlayer(GameData.me,3,2);
         }
         else
         {
            this.m_stateData.movePlayer(GameData.me,1,2);
         }
         this.isInRoom = true;
         if(m_quickId >= 0)
         {
            requestEnterPass(m_quickId);
            m_quickId = -1;
            return;
         }
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            PKRaceControl.getInstance().createRoomSuccess();
         }
         else if(this.stateData.roomType == 52)
         {
            BeastRaceControl.getInstance().createRoomSuccess();
         }
         else if(this.stateData.roomType == 53)
         {
            FairRaceControl.getInstance().createRoomSuccess();
         }
         else
         {
            this.refresh();
         }
         this.enterRoomClosePanel();
      }
      
      public function receiveCreatRoomFail() : void
      {
         this.isInRoom = false;
         if(m_quickId >= 0)
         {
            m_quickId = -1;
            return;
         }
         this.refresh();
      }
      
      public function receiveEnterRoom(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int) : void
      {
         this.m_stateData.setRoomData(param1,param2,param3,param5);
         this.m_stateData.clearPlayer();
         GameData.me.siteType = param6;
         addToRoomTempPlayer(GameData.me);
         this.m_stateData.movePlayer(GameData.me,param4,0,param6);
         MissionModule.getInstance().openOrCloseTaskList(false);
         GradualOpenModule.getInstance().setPreOpenVisible(false);
         if(this.checkRoomType(param2) == 2)
         {
            AdventureModel.getInstance().forceSetTargetId(param2);
            AdventureMapContorl.getInstance().getAdventureListFromRoom();
         }
         this.isInRoom = true;
         this.m_stateData.isRoomOpen = true;
         ChatMessageControl.getInstance().minimizeAllWindow();
         this.refresh();
         this.enterRoomClosePanel();
      }
      
      public function addToRoomTempPlayer(param1:PlayerData) : void
      {
         m_roomTempPlayerDataDic[param1.id] = param1.siteType;
      }
      
      public function receiveMovePlayer(param1:PlayerData, param2:int, param3:int = -1, param4:int = 0) : void
      {
         this.m_stateData.movePlayer(param1,param2,param3,param4);
         this.refresh();
      }
      
      public function receiveRemovePlayer(param1:int) : void
      {
         this.m_stateData.removePlayer(param1);
         delete m_roomTempPlayerDataDic[param1];
         this.refresh();
         if(this.checkShouldSwitchLine())
         {
            if(staticCFG.currentFightArea == 0)
            {
               PK2SwitchServerControl.getInstance().requestRoomReturn();
            }
            else
            {
               DelayMsgControl.getInstance().pushOutSceneDelayCallBack(onSwitchMapCheckRoomReturn);
            }
         }
         if(staticCFG.isPkMode)
         {
            RolePlayerControl.getInstance().removePlayer(param1);
         }
         ArenaController.instance.updateWinKillNum();
      }
      
      public function receiveMovePlayerById(param1:int, param2:int) : void
      {
         this.m_stateData.movePlayerById(param1,param2);
         this.refresh();
      }
      
      public function receiveMovePlayerById_new(param1:int, param2:int, param3:int = 0) : void
      {
         this.m_stateData.movePlayerById(param1,param2,param3);
         this.refresh();
      }
      
      public function receiveSwitchFightServer() : void
      {
         if(this.m_stateData.isReady || this.m_stateData.isRoomOwner)
         {
            this.startLoading();
            return;
         }
         throw new Error("玩家在未准备状态下就开始游戏了！！");
      }
      
      public function receiveChangeSite(param1:int, param2:int) : void
      {
         this.m_stateData.changeSitState(param1,param2);
         this.refresh();
      }
      
      public function receiveStart1V1Loading(param1:int, param2:int, param3:Array) : void
      {
         if(this.m_stateData.isReady || this.m_stateData.isRoomOwner)
         {
            this.m_fightId = param1;
            this.startMatchLoading(param2,param3);
            return;
         }
         throw new Error("玩家在未准备状态下就开始游戏了！！");
      }
      
      public function receiveStartMatch(param1:int = 0, param2:int = 0) : void
      {
         if(param2 == 0)
         {
            this.m_stateData.isStartMatch = true;
         }
         var _loc3_:int = this.checkCurrentType();
         if(_loc3_ == 3)
         {
            this.m_competeRoomPanel.countDown();
         }
         else if(_loc3_ == 8)
         {
            this.m_pk2RoomPanel.countDown();
         }
         else if(_loc3_ == 9)
         {
            this.m_pk3RoomPanel.countDown();
         }
         else if(_loc3_ == 12)
         {
            this.m_arenaRoomPanel.countDownArena(param1,param2);
         }
         this.refresh();
      }
      
      public function receiveCancelMatch() : void
      {
         if(this.m_stateData.clockRequestStopMatch)
         {
            requestStartMatch();
         }
         this.m_stateData.isStartMatch = false;
         this.refresh();
      }
      
      public function errorCancelMatch() : void
      {
         this.m_stateData.isStartMatch = false;
         this.refresh();
      }
      
      public function requestCreatRoom(param1:int, param2:String, param3:String, param4:Boolean = false) : void
      {
         if(!this.checkLevelEnough(param1,true))
         {
            return;
         }
         if(!this.checkGPEnough(param1))
         {
            return;
         }
         if(param1 == 49)
         {
            if(!PKRaceControl.getInstance().checkCanInvite())
            {
               return;
            }
         }
         if(param1 == 54)
         {
            if(!FairRaceControl.getInstance().checkFairSoul())
            {
               return;
            }
         }
         this.nowIsInRoom = true;
         var _loc5_:Function = null;
         if(param4)
         {
            _loc5_ = this.createRoomFail;
         }
         if(param1 == 6)
         {
            staticCFG.isPK2Compete = true;
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("CLOSE_ACTIVITY"));
         net.protocol.room.Send.requestCreatRoom(param1,param2,param3,_loc5_);
      }
      
      public function createWheelRoom(param1:int) : void
      {
         var _loc2_:Function = null;
         net.protocol.room.Send.requestCreatRoom(param1,GameData.me.name,"",_loc2_);
      }
      
      private function createRoomFail() : void
      {
         this.requestLeaveRoom();
      }
      
      public function requestChangeReadyState(param1:int) : void
      {
         if(!checkTime(this.m_stateData.roomType))
         {
            PromptControl.getInstance().autoDestroyText("开放时间未到");
            return;
         }
         if(param1 == 1 && this.m_stateData.roomType == 54)
         {
            if(!FairRaceControl.getInstance().checkFairSoul())
            {
               return;
            }
         }
         if(this.m_stateData.state + param1 == 1)
         {
            if(param1 == 1 && (this.checkCurrentType() == 1 || this.checkCurrentType() == 2) && GameData.me.nowVit < AdventureModel.getInstance().curTarget.vit)
            {
               HintTextControl.getInstance().showMsgById(1606);
            }
            else
            {
               net.protocol.room.Send.requestChangeReadyState(param1);
            }
            if(param1 == 1)
            {
               Global.g_LocalEvents.addEventListener("Pass_Loading_Prepare",onPassStartLoading);
            }
            else
            {
               Global.g_LocalEvents.removeEventListener("Pass_Loading_Prepare",onPassStartLoading);
            }
         }
      }
      
      public function getAdventureTimesDes(param1:int, param2:Boolean = false) : String
      {
         var _loc9_:String = null;
         var _loc5_:AdventureData = null;
         var _loc4_:int = int(AdventureModel.getInstance().getLimitCount(param1));
         var _loc3_:Array = AdventureModel.getInstance().getDataById(param1).countList;
         var _loc8_:PassData = GameData.g_passKeyBox.getValue(param1) as PassData;
         var _loc10_:String = "";
         var _loc7_:String = "";
         if(_loc3_ && _loc3_.length > 1)
         {
            if(_loc3_[1] > 0)
            {
               _loc7_ = "GP+" + _loc3_[1] + "次";
            }
            if(_loc3_ && _loc3_.length > 2 && _loc3_[2] > 0)
            {
               if(_loc3_[1] > 0)
               {
                  _loc7_ += "、";
               }
               _loc7_ += "周末+" + _loc3_[2] + "次";
            }
            if(_loc7_ != "")
            {
               _loc7_ = "(" + _loc7_ + ")";
            }
            _loc9_ = "";
            if(checkCanAssistFight(param1))
            {
               _loc9_ = " 助战:" + GameData.me.assistFight + "/5";
            }
            if(param2)
            {
               return "次数:" + getAdventuneTime(param1) + "/" + _loc4_ + "" + _loc9_;
            }
            _loc10_ = "次数:" + getAdventuneTime(param1) + "/" + _loc4_ + _loc7_ + _loc9_;
         }
         else
         {
            _loc5_ = AdventureModel.getInstance().getDataById(param1);
            _loc10_ = "所需活力:" + _loc5_.vit;
         }
         var _loc6_:String = "";
         if(AdventureModel.getInstance().getDataById(param1).weekendDouble)
         {
            _loc6_ = "  周末双倍奖励";
         }
         return _loc10_ + _loc6_;
      }
      
      public function requestStartGame() : void
      {
         if(!checkTime(this.m_stateData.roomType))
         {
            PromptControl.getInstance().autoDestroyText("开放时间未到");
            return;
         }
         if((this.checkCurrentType() == 1 || this.checkCurrentType() == 2) && GameData.me.nowVit < AdventureModel.getInstance().curTarget.vit)
         {
            HintTextControl.getInstance().showMsgById(1606);
         }
         else
         {
            net.protocol.room.Send.requestStartGame();
         }
      }
      
      public function receiveSpecialPassInfo(param1:int, param2:int) : void
      {
         m_stateData.receiveSpecialPassInfo(param1,param2);
      }
      
      public function requestRoomList(param1:int) : void
      {
         var _loc2_:int = m_stateData.roomType;
         var _loc3_:int = this.checkRoomType(_loc2_);
         if(_loc3_ != 1)
         {
            trace("请求房间列表");
            if(!PKRaceControl.getInstance().checkPKRacePanelPop())
            {
               net.protocol.room.Send.requestRoomList(_loc2_);
            }
         }
      }
      
      public function getAdventuneTime(param1:*) : int
      {
         var _loc5_:int = 0;
         var _loc3_:LimitGroupData = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:PassData = GameData.g_passKeyBox.getValue(param1) as PassData;
         if(_loc7_ && _loc7_.limitGroup > 0)
         {
            _loc3_ = GameData.g_limitGroupBox.getValue(_loc7_.limitGroup) as LimitGroupData;
            _loc8_ = 0;
            _loc2_ = 0;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.passIdArr.length)
            {
               _loc4_ = int(_loc3_.passIdArr[_loc6_]);
               _loc8_ += GameData.g_comPassList.getPassComCount(_loc4_);
               _loc6_++;
            }
            if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
            {
               _loc2_ = _loc3_.maxCnt + _loc3_.gpExtra;
            }
            else
            {
               _loc2_ = int(_loc3_.maxCnt);
            }
            if(GameData.holiday)
            {
               _loc2_ += _loc3_.holidayExtra;
            }
            _loc5_ = Math.max(_loc2_ - _loc8_,0);
         }
         return _loc5_;
      }
      
      public function requestChangeSite(param1:int, param2:int) : void
      {
         if(m_stateData.isAudience)
         {
            PromptControl.getInstance().autoDestroyText("请乖乖呆在你的观众席上");
         }
         else
         {
            net.protocol.room.Send.requestSetSiteState(param1,param2);
         }
      }
      
      public function requestKickPlayer(param1:int) : void
      {
         net.protocol.room.Send.requestKickPlayer(param1);
      }
      
      public function requestChangePlace(param1:int, param2:int = 0) : void
      {
         net.protocol.room.Send.requestChangePlace(param1,param2);
      }
      
      public function requestEnterRoom(param1:int, param2:String, param3:int = 0) : void
      {
         net.protocol.room.Send.requestEnterRoom(param1,param2,param3);
      }
      
      public function requestLeaveRoom() : void
      {
         this.nowIsInRoom = false;
         net.protocol.room.Send.requestLeaveRoom();
      }
      
      public function requestLeaveRoom_ForAwake(param1:Function) : void
      {
         if(isInRoom)
         {
            m_waitLeaveRoomFunc = param1;
            requestLeaveRoom();
         }
         else
         {
            param1();
         }
      }
      
      public function requestEnterFightServerFromRoom(param1:String, param2:String) : void
      {
         net.protocol.switchServer.Send.requestEnterFightServerFromRoom(this.m_stateData.roomData.serialNumber,param1,param2);
      }
      
      public function requestStartPK() : void
      {
         net.protocol.room.Send.requestStart1V1PK();
      }
      
      public function requestStartMatch() : void
      {
         net.protocol.room.Send.requestStart1V1Match();
      }
      
      public function requestStopMatch() : void
      {
         net.protocol.room.Send.requestStop1V1Match();
      }
      
      public function requestLoadingComplete() : void
      {
         net.protocol.room.Send.sendLoadingComplete();
      }
      
      public function checkCanEnter(param1:*) : Boolean
      {
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         var _loc2_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         if(_loc3_)
         {
            if(_loc3_.ilimitZhuan != 0)
            {
               if(_loc4_.ball.soulRebirth == 0)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂不是转生武魂");
                  return false;
               }
            }
            if(_loc3_.ilimitBeast != 0)
            {
               if(_loc4_.ball.beastId == 0)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂未携带天命兽");
                  return false;
               }
               if(_loc4_.ball.soulBallLv != 100)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂天命兽未激活");
                  return false;
               }
            }
            if(_loc4_.ball.stagePayOver || Boolean(_loc4_.ball.veteranOver))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("出战武魂已过期");
               return false;
            }
            if(_loc3_.countList.length > 1)
            {
               if(RoomControl.getInstance().getAdventuneTime(param1) == 0)
               {
                  if(!checkEnterAssistFight(_loc3_.id))
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("您的副本挑战次数不足");
                     return false;
                  }
               }
            }
         }
         return true;
      }
      
      public function requestEnterPass(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:AdventureData = null;
         var _loc4_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         PromptControl.getInstance().debugText("房间内部请求进入关卡：" + param1);
         if(checkCanEnter(param1))
         {
            if((this.checkCurrentType() == 1 || this.checkCurrentType() == 2) && AdventureModel.getInstance().curTarget && GameData.me.nowVit < AdventureModel.getInstance().curTarget.vit)
            {
               HintTextControl.getInstance().showMsgById(1606);
            }
            else
            {
               _loc3_ = false;
               _loc2_ = AdventureModel.getInstance().getDataById(param1);
               if(_loc2_)
               {
                  if(_loc2_.countList.length > 1)
                  {
                     if(RoomControl.getInstance().getAdventuneTime(param1) == 0)
                     {
                        if(!checkEnterAssistFight(_loc2_.id))
                        {
                           PromptControl.getInstance().autoDestroyText("今天的进入次数到达上限");
                           return;
                        }
                        if(!RoomControl.g_instance.stateData.checkRoomPlaerRewardCount())
                        {
                           _loc3_ = true;
                        }
                     }
                  }
               }
               if(_loc3_)
               {
                  _loc4_ = "队伍中不存在可获取副本奖励的队员，本次挑战不会获得奖励，是否继续？";
                  _loc5_ = new PromptMsgCanCallBack(_loc4_,"提示",4);
                  _loc5_.yesLabel = "确定";
                  _loc5_.yesCallBack = doEnterPass;
                  _loc5_.noLabel = "取消";
                  PromptWindowControl.getInstance().prompt(_loc5_);
               }
               else
               {
                  doEnterPass();
               }
            }
         }
      }
      
      private function doEnterPass() : void
      {
         net.protocol.room.Send.prepareLoad();
         Global.g_LocalEvents.addEventListener("Pass_Loading_Prepare",onPassStartLoading);
      }
      
      private function onPassStartLoading(param1:Event) : void
      {
         Global.g_LocalEvents.removeEventListener("Pass_Loading_Prepare",onPassStartLoading);
         if(this.isInRoom)
         {
            this.addAwakeMovieRes();
            FightLoadingControl.getInstance().type = 1;
            FightLoadingControl.getInstance().start(net.protocol.room.Send.onLoadingResCompleted,true);
            Global.g_LocalEvents.addEventListener("Pass_Loading_AllCompleted",onPassAllCompleted);
            Global.g_LocalEvents.addEventListener("Pass_Loading_Failure",onPassLoadingFailure);
         }
      }
      
      public function addAwakeMovieRes() : void
      {
         var _loc3_:SoulSlotXmlData = null;
         var _loc2_:Object = null;
         var _loc4_:Array = m_stateData.getPlayerArr();
         for each(var _loc1_:RoomPlayerItemData in _loc4_)
         {
            if(_loc1_ && _loc1_.playerData && _loc1_.playerData.awakeLevel >= 5)
            {
               _loc3_ = GameData.g_soulKeyBox.getValue(_loc1_.playerData.soulID);
               if(_loc3_)
               {
                  _loc2_ = DataSkillControl.getInstance().getAwakeSkillObjBySkillId(_loc3_.awakeSkill);
                  if(_loc2_)
                  {
                     FightLoadingControl.getInstance().pusRes(_loc2_.MovieName);
                  }
               }
            }
         }
      }
      
      private function onPassAllCompleted(param1:Event) : void
      {
         ConnectLog.getInstance().writeLog("onPassAllCompleted");
         Global.g_LocalEvents.removeEventListener("Pass_Loading_AllCompleted",onPassAllCompleted);
         Global.g_LocalEvents.removeEventListener("Pass_Loading_Failure",onPassLoadingFailure);
         if(this.isRoomOwner)
         {
            ConnectLog.getInstance().writeLog("onPassAllCompleted this.checkCurrentType() = " + this.checkCurrentType());
            if(this.checkCurrentType() == 5)
            {
               net.protocol.room.Send.requestStartSpeedCompete();
            }
            else if(this.checkCurrentType() == 6)
            {
               net.protocol.room.Send.requestStartHunter();
            }
            else
            {
               net.protocol.room.Send.requestStartAdventure();
            }
         }
      }
      
      private function onPassLoadingFailure(param1:Event) : void
      {
         Global.g_LocalEvents.removeEventListener("Pass_Loading_AllCompleted",onPassAllCompleted);
         Global.g_LocalEvents.removeEventListener("Pass_Loading_Failure",onPassLoadingFailure);
         FightLoadingControl.getInstance().closeMe();
         HintTextControl.getInstance().showMsgById(1602);
      }
      
      public function receivePlayerLoadingComplete(param1:int) : void
      {
         this.m_loadingPanel.playerLoadComplete(param1);
      }
      
      public function receiveStartAdventure(param1:int) : void
      {
         var _loc2_:AdventureData = null;
         if(param1 == 0)
         {
            this.requestChangeReadyState(0);
            FightLoadingControl.getInstance().closeMe();
            if(CacheData.getInstance().checkLookBattleStory(RoomControl.getInstance().stateData.roomType) == 0)
            {
               NewStoryModule.getInstance().startStory(this.m_stateData.roomType);
            }
            this.refresh();
         }
         else
         {
            switch(param1)
            {
               case 2:
                  PromptControl.getInstance().autoDestroyText("还没到开启时间");
                  break;
               case 3:
                  HintTextControl.getInstance().showMsgById(1606);
                  break;
               case 4:
                  _loc2_ = AdventureModel.getInstance().getDataById(this.stateData.roomType);
                  if(_loc2_)
                  {
                     if(GameData.me.level > _loc2_.maxLevel)
                     {
                        HintTextControl.getInstance().showMsgByIdArg(1614,[_loc2_.maxLevel]);
                     }
                     else if(GameData.me.level < _loc2_.minLevel)
                     {
                        HintTextControl.getInstance().showMsgByIdArg(1604,[_loc2_.minLevel]);
                     }
                     else
                     {
                        PromptControl.getInstance().autoDestroyText("出战武魂等级不符");
                     }
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("出战武魂等级不符");
                  }
                  break;
               case 5:
                  HintTextControl.getInstance().showMsgById(1603);
                  break;
               case 12:
                  PromptControl.getInstance().autoDestroyText("已经超过每天可以进入的次数");
                  this.requestChangeReadyState(0);
                  FightLoadingControl.getInstance().closeMe();
                  break;
               case 31:
                  PromptControl.getInstance().autoDestroyText("出战阵容武魂不够3个");
                  break;
               case 32:
                  PromptControl.getInstance().autoDestroyText("设置了相同的武魂出战阵容");
            }
         }
      }
      
      public function receiveStartSpeedCompete(param1:int) : void
      {
         if(param1 == 0)
         {
            this.requestChangeReadyState(0);
            FightLoadingControl.getInstance().closeMe();
            this.refresh();
         }
         else
         {
            switch(param1 - 2)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("还没到开放时间");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("兵贵神速，活力值不够");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("兵贵神速，等级不够");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("兵贵神速，未完成前提条件");
            }
         }
      }
      
      public function receiveCompeteMatchSuccess(param1:Array) : void
      {
         CompeteModule.getInstance().receiveStartLoading();
         PromptControl.getInstance().debugText("收到匹配成功的消息");
         ConnectLog.getInstance().writeLog("匹配成功，开始Loading资源");
         trace("收到匹配成功的消息");
         if(staticCFG.isPKInviteCompete)
         {
            startInvite1v1Loading();
         }
         else
         {
            startNormal1v1Loading();
         }
         this.m_stateData.isStartMatch = false;
         this.refresh();
      }
      
      private function startNormal1v1Loading() : void
      {
         LoadingDataModel.getInstance().updateOtherSoulId(10013);
         FightLoadingControl.getInstance().type = 2;
         FightLoadingControl.getInstance().setCompeteLoadingEnding(2);
         FightLoadingControl.getInstance().pusRes("CompeteAnimation");
         FightLoadingControl.getInstance().pushBodyRes(GameData.me.soulID);
         FightLoadingControl.getInstance().start(onSelfLoadingComplete,true);
      }
      
      private function startInvite1v1Loading() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = this.stateData.getPlayerArr();
         var _loc1_:Vector.<PlayerData> = new Vector.<PlayerData>();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_.push((_loc3_[_loc2_] as RoomPlayerItemData).playerData);
            _loc2_++;
         }
         LoadingDataModel.getInstance().pushLoadingSoul(_loc1_);
         FightLoadingControl.getInstance().type = 0;
         FightLoadingControl.getInstance().pusRes("CompeteAnimation");
         FightLoadingControl.getInstance().start(onSelfLoadingComplete,true);
      }
      
      private function onSelfLoadingComplete() : void
      {
         this.requestLoadingComplete();
      }
      
      public function checkRoomType(param1:int) : int
      {
         if(int(param1 / 10000) == 70 || constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(param1) >= 0)
         {
            return 5;
         }
         if(param1 == 44)
         {
            return 44;
         }
         if(param1 == 45)
         {
            return 45;
         }
         if(param1 == 46)
         {
            return 46;
         }
         if(param1 == 47)
         {
            return 47;
         }
         if(param1 == 48)
         {
            return 48;
         }
         if(param1 == 52)
         {
            return 52;
         }
         if(param1 == 53)
         {
            return 53;
         }
         if(int(param1 / 10000) == 71)
         {
            return 7;
         }
         if(int(param1 / 10000) == 73)
         {
            return 13;
         }
         if(param1 >= 800000 && param1 <= 800007)
         {
            return 6;
         }
         if(param1 > 100000)
         {
            if(param1 % 10 == 1)
            {
               return 1;
            }
            return 2;
         }
         if(PKKingControl.getInstance().checkIsPkking(param1))
         {
            return 4;
         }
         if(param1 <= 3)
         {
            return 3;
         }
         if(PK2ChannelControler.checkIsPK2Room(param1))
         {
            return 8;
         }
         if(PK3ChannelControler.checkIsPK3Room(param1))
         {
            return 9;
         }
         if(param1 == 18 || param1 == 49 || param1 == 54)
         {
            return 10;
         }
         if(CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR.indexOf(param1) > 0)
         {
            return 12;
         }
         return 3;
      }
      
      public function checkCurrentType() : int
      {
         return this.checkRoomType(this.m_stateData.roomType);
      }
      
      public function get stateData() : RoomStateData
      {
         return this.m_stateData;
      }
      
      public function receiveStartCompete() : void
      {
         this.refresh();
      }
      
      public function set hideAll(param1:Boolean) : void
      {
         this.m_stateData.isHideAll = param1;
         this.refresh();
      }
      
      public function set firstIndex(param1:int) : void
      {
         this.m_stateData.firstIndex = param1;
         this.refresh();
      }
      
      public function get firstIndex() : int
      {
         return this.m_stateData.firstIndex;
      }
      
      public function get isAllReady() : Boolean
      {
         return this.m_stateData.isAllReady;
      }
      
      override public function closePanel() : void
      {
         this.m_stateData.isRoomOpen = false;
         this.m_stateData.roomType = 0;
         staticCFG.isPK2Compete = false;
         staticCFG.isPK3Compete = false;
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         this.refresh();
      }
      
      public function receiveCompeteLoadingFail() : void
      {
         HintTextControl.getInstance().showMsgById(1903);
         CompeteModule.getInstance().onLoadingFail();
      }
      
      public function addChatMsgToPlayer(param1:int, param2:DataChatMsg) : void
      {
         if(!this.isInRoom || this.stateData.isInBattle)
         {
            return;
         }
         if(this.stateData.panelType == 3)
         {
            if(this.m_competeRoomPanel)
            {
               this.m_competeRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 8)
         {
            if(m_pk2RoomPanel)
            {
               this.m_pk2RoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 10)
         {
            if(m_pkInviteRoomPanel)
            {
               this.m_pkInviteRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 9)
         {
            if(m_pk3RoomPanel)
            {
               this.m_pk3RoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 1)
         {
            if(this.m_passRoomPanel)
            {
               this.m_passRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 5)
         {
            if(this.m_speedRoomPanel)
            {
               this.m_speedRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 6)
         {
            if(this.m_hunterSoulRoomPanel)
            {
               this.m_hunterSoulRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 7)
         {
            if(this.m_prepareFightRoomPanel)
            {
               this.m_prepareFightRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
         else if(this.stateData.panelType == 13)
         {
            getRoomPanel(13).addChatMsgToPlayer(param1,param2);
         }
         else if(this.stateData.panelType == 12)
         {
            if(m_arenaRoomPanel)
            {
               this.m_arenaRoomPanel.addChatMsgToPlayer(param1,param2);
            }
         }
      }
      
      public function updateMenberProfile(param1:RoleData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RoomPlayerItemData = null;
         if(this.nowIsInRoom && this.m_stateData.isInBattle && param1.id != GameData.g_id)
         {
            _loc3_ = this.m_stateData.checkOtherPlayerIndex(param1.id);
            if(_loc3_ != 0)
            {
               RoleInfoManager.updatePassRoomMateProfile(_loc3_,param1);
               _loc2_ = this.m_stateData.getRoomPlayerById(param1.id);
               _loc2_.playerData = param1 as PlayerData;
               if(this.m_stateData.getPlayerArr().length < 3)
               {
                  RoleInfoManager.updatePassRoomMateProfile(2,null);
               }
            }
         }
      }
      
      public function resetRoomMateProfile() : void
      {
         var _loc2_:Array = null;
         var _loc1_:RoomPlayerItemData = null;
         if(this.nowIsInRoom && this.m_stateData.isInBattle && !staticCFG.isPK3Compete && !staticCFG.isPK2Compete)
         {
            _loc2_ = this.m_stateData.getPlayerArr();
            if(_loc2_.length == 1)
            {
               RoleInfoManager.updatePassRoomMateProfile(1,null);
               RoleInfoManager.updatePassRoomMateProfile(2,null);
            }
            else
            {
               for each(_loc1_ in _loc2_)
               {
                  this.updateMenberProfile(_loc1_.playerData);
               }
            }
         }
      }
      
      public function checkCurrentLevelEnough(param1:Boolean) : Boolean
      {
         return this.checkLevelEnough(this.m_stateData.roomType);
      }
      
      public function checkLevelEnough(param1:int, param2:Boolean = true) : Boolean
      {
         var _loc3_:AdventureData = null;
         var _loc4_:int = this.checkRoomType(param1);
         if(param1 == 181852 || param1 == 182342 || QiHunPassControl.getInstance().isQiHunPassId(param1))
         {
            return true;
         }
         if(_loc4_ == 2 || _loc4_ == 1 || _loc4_ == 5 || _loc4_ == 7)
         {
            _loc3_ = AdventureModel.getInstance().getDataById(param1);
            if(_loc3_)
            {
               if(_loc3_.passId == 142101 || _loc3_.passId == 143101 || _loc3_.passId == 144101 || _loc3_.passId == 146101 || _loc3_.passId == 147101 || _loc3_.passId == 148101 || _loc3_.passId == 149101 || _loc3_.passId == 150101)
               {
                  return true;
               }
               if(GameData.me.level < _loc3_.minLevel)
               {
                  if(param2)
                  {
                     HintTextControl.getInstance().showMsgByIdArg(1604,[_loc3_.minLevel]);
                  }
                  return false;
               }
               if(GameData.me.level > _loc3_.maxLevel)
               {
                  if(param2)
                  {
                     HintTextControl.getInstance().showMsgByIdArg(1614,[_loc3_.maxLevel]);
                  }
                  return false;
               }
            }
         }
         return true;
      }
      
      public function switchRoomType(param1:int) : void
      {
         this.m_stateData.roomType = param1;
         if(PKKingControl.getInstance().checkIsPkking(param1))
         {
            PKKingControl.getInstance().refresh();
            PKKingControl.getInstance().channelId = param1;
         }
      }
      
      public function get quickId() : int
      {
         return m_quickId;
      }
      
      public function requestAccessToOnePass(param1:int) : void
      {
         var _loc3_:AdventureData = null;
         var _loc2_:int = 0;
         var _loc5_:SoulSlotData = null;
         var _loc4_:PromptMsgCanCallBack = null;
         if(this.isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("在房间内无法进入战斗。");
            return;
         }
         m_quickId = param1;
         AdventureModel.getInstance().forceSetTargetId(param1);
         if(AdventureModel.getInstance().curTarget)
         {
            _adventureId = AdventureModel.getInstance().curTarget.id;
         }
         else
         {
            _adventureId = param1;
         }
         if(checkCanEnter(_adventureId))
         {
            _loc3_ = AdventureModel.getInstance().getDataById(_adventureId);
            if(_loc3_ && _loc3_.ilimitBeast == 1)
            {
               _loc2_ = int(SoulModel.getInstance().getCurSoulId());
               _loc5_ = SoulModel.getInstance().getSoul(_loc2_);
               if(!_alert)
               {
                  if(_loc5_.ball.beastLvl < _loc3_.beastTipLv)
                  {
                     _loc4_ = new PromptMsgCanCallBack("当前地域很危险，您的天命兽等级不够，建议升级后再进入冒险。","系统提示",2,onGo);
                     _loc4_.checkLabel = "本次登录不再提示";
                     _loc4_.checkBoxCallBack = onCheckBoxCallBack;
                     PromptWindowControl.getInstance().prompt(_loc4_);
                  }
                  else
                  {
                     this.requestCreatRoom(_adventureId,GameData.me.name + "的航船","");
                  }
               }
               else
               {
                  this.requestCreatRoom(_adventureId,GameData.me.name + "的航船","");
               }
            }
            else
            {
               this.requestCreatRoom(_adventureId,GameData.me.name + "的航船","");
            }
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         _alert = param1;
      }
      
      private function onGo() : void
      {
         this.requestCreatRoom(_adventureId,GameData.me.name + "的航船","");
      }
      
      public function get showSoulId() : int
      {
         return m_showSoulId;
      }
      
      public function get hunterData() : HunterData
      {
         return m_showHunterData;
      }
      
      public function openHunterSoulRoom(param1:int) : void
      {
         m_showSoulId = param1;
         m_showHunterData = HunterDataModel.getInstance().getHunterDataBySoulId(param1);
         LoadingDataModel.getInstance().updateOtherSoulId(m_showHunterData.itemId,m_showHunterData.level);
         trace("打开战魂殿");
         this.setRoomType(m_showHunterData.passID);
         this.openHallPanel(6,true);
      }
      
      public function receiveStartHunter(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               this.requestChangeReadyState(0);
               FightLoadingControl.getInstance().closeMe();
               Global.g_LocalEvents.addEventListener("NEW_GUIDE_FIGHT_LOADING_CLOSE",onCloseLoadingEnd);
               this.refresh();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("开始游戏失败");
               PromptControl.getInstance().debugText("惊现错误码" + param1);
         }
      }
      
      private function onCloseLoadingEnd(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 3)
         {
            checkToShowTip();
            Global.g_LocalEvents.removeEventListener("NEW_GUIDE_FIGHT_LOADING_CLOSE",onCloseLoadingEnd);
         }
      }
      
      private function checkToShowTip() : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:PassData = PassControl.getInstance().cachePassData;
         var _loc1_:HunterData = HunterDataModel.getInstance().getHunterDataByPassId(_loc3_.id);
         if(_loc1_)
         {
            _loc4_ = int(_loc1_.itemId);
            _loc2_ = _loc1_.soulTalk;
            SoulTalkControl.getInstance().showRight(_loc4_,_loc2_);
         }
      }
      
      public function checkCanChangeSoul(param1:SoulSlotData) : Boolean
      {
         if(this.isStartMatch)
         {
            PromptControl.getInstance().autoDestroyText("你已经开始匹配，不能更换武魂。");
            return false;
         }
         return true;
      }
      
      public function open1V1Room() : Boolean
      {
         if(!MissionModule.getInstance().getFunctionOpen(3))
         {
            MissionModule.getInstance().showFunctionHint(3);
            return false;
         }
         net.protocol.compete.Send.requestIsCompeteOpen();
         if(!CompeteModule.getInstance().isPKOpen)
         {
            CompeteModule.getInstance().announcePKOpen();
            return false;
         }
         this.openAllPkRoomListPanel(-1,-1);
         return true;
      }
      
      private function enterRoomClosePanel() : void
      {
         SuperEvolutionModule.getInstance().closeAll();
         SoulSkillControl.getInstance().closePanel();
         SoulControl.getInstance().closePanel();
         TeamHallControl.getInstance().closeSelectPass();
      }
      
      public function get panelType() : int
      {
         return m_stateData.panelType;
      }
      
      public function getTempSiteType(param1:int) : int
      {
         if(m_roomTempPlayerDataDic[param1] != null)
         {
            return m_roomTempPlayerDataDic[param1] as int;
         }
         return 0;
      }
      
      public function addChatMsgToAudience(param1:int, param2:DataChatMsg) : void
      {
         if(!this.isInRoom || this.stateData.isInBattle)
         {
            return;
         }
         if(this.stateData.panelType == 10)
         {
            if(m_pkInviteRoomPanel)
            {
               this.m_pkInviteRoomPanel.addChatMsgToAudience(param1,param2);
            }
         }
         else if(this.stateData.panelType == 12)
         {
            if(m_pkInviteRoomPanel)
            {
               this.m_arenaRoomPanel.addChatMsgToAudience(param1,param2);
            }
         }
      }
      
      public function isShowAudience() : Boolean
      {
         if(staticCFG.currentFightArea == 13)
         {
            return true;
         }
         if(RoomControl.getInstance().checkCurrentType() == 12)
         {
            return true;
         }
         if(m_stateData.roomType == 48)
         {
            return true;
         }
         return false;
      }
      
      public function isRoomList() : Boolean
      {
         var _loc1_:int = 0;
         if(this.m_stateData)
         {
            if(this.m_stateData.nowIsInRoom)
            {
               return false;
            }
            _loc1_ = RoomControl.getInstance().checkCurrentType();
            switch(_loc1_ - 3)
            {
               case 0:
                  return true;
               case 1:
                  return true;
               case 2:
                  return true;
               case 3:
                  return true;
               case 4:
                  return true;
               case 5:
                  return true;
               case 7:
                  return true;
            }
         }
         return false;
      }
      
      public function checkGPEnough(param1:int) : Boolean
      {
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         if(_loc2_)
         {
            if(_loc2_.iGPOnly == 1)
            {
               if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
               {
                  return true;
               }
               PromptControl.getInstance().autoDestroyTextAtMousePosition("只有GP才能玩该副本哦");
               return false;
            }
         }
         return true;
      }
      
      public function onCancleMatch() : void
      {
         if(m_passRoomList)
         {
            m_passRoomList.onCancelMatch();
         }
      }
      
      public function updateWeaponPass() : void
      {
         if(m_passRoomList)
         {
            m_passRoomList.updateWeaponPassInfo();
         }
      }
      
      public function updatePanel(param1:int, param2:int) : void
      {
         switch(param2)
         {
            case 0:
               break;
            case 1:
               getListPanel(param1).update();
               break;
            case 2:
               getRoomPanel(param1).update();
         }
      }
      
      public function getListPanel(param1:int = -1, param2:int = -1) : RoomListPanel
      {
         var _loc3_:RoomListPanel = null;
         if(param1 == -1)
         {
            param1 = checkRoomType(param2);
         }
         if(m_roomListDic[param1])
         {
            return m_roomListDic[param1];
         }
         switch(param1 - 13)
         {
            case 0:
               _loc3_ = new JianzhongRoomListPanel(null);
         }
         m_roomListDic[param1] = _loc3_;
         return m_roomListDic[param1];
      }
      
      public function getRoomPanel(param1:int = -1, param2:int = -1) : RoomPanel
      {
         var _loc3_:RoomPanel = null;
         if(param1 == -1)
         {
            param1 = checkRoomType(param2);
         }
         if(m_roomPanelDic[param1])
         {
            return m_roomPanelDic[param1];
         }
         switch(param1 - 13)
         {
            case 0:
               _loc3_ = new JianzhongRoomPanel(Global.g_ResourcesManager.getResForDisObj("Fla_PassRoomPanel_Mc") as MovieClip);
         }
         m_roomPanelDic[param1] = _loc3_;
         return m_roomPanelDic[param1];
      }
      
      public function get passRoomPanel() : PassRoomPanel
      {
         return m_passRoomPanel;
      }
   }
}

