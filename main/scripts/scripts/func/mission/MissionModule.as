package func.mission
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.JumpToModuleControl;
   import control.catchCat.CatchCatModule;
   import control.data.DataSoulPalace;
   import control.gp.GPControl;
   import control.practiceTower.PracticeTowerControl;
   import control.room.PK2Control;
   import control.room.RoomControl;
   import data.GameData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.newTask.NewSubTaskData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import func.PKRace.PKRaceControl;
   import func.barracks.BarracksModule;
   import func.dragonBoat.typingGame.DragonBoatController;
   import func.handBook.HandBookModule;
   import func.kingdom.KingdomModule;
   import func.mission.gradualTask.GradualTaskList;
   import func.mission.missionGuide.MissionGuideControl;
   import func.nation.UnitedNationsModule;
   import func.nation.invest.NationInvestControl;
   import func.newOrbment.NewOrbmentControl;
   import func.soulWalked.SoulWalkedControl;
   import module.AbsModule;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.newTask.Send;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.trainingCamp.TrainingCampControl;
   import ui.PopUpControl;
   import ui.adventure.AdventureMapContorl;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.GodCatchControl;
   import ui.mainUI.MainUIContorl;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.CommonUtils;
   import utils.DisplayObjectUtils;
   import wx.core.UIComponent;
   
   public class MissionModule extends AbsModule
   {
      
      public static const TOWER_OPEN:int = 0;
      
      public static const ADVENTURE_OPEN:int = 1;
      
      public static const WOLONG_OPEN:int = 2;
      
      public static const COMPETE_OPEN:int = 3;
      
      public static const COMPETE_MIDDLE_OPEN:int = 4;
      
      public static const COMPETE_HIGN_OPEN:int = 5;
      
      public static const CONQUER_OPEN:int = 6;
      
      private static var g_instance:MissionModule;
      
      public static const PANEL_ADVENTURE_TIP:int = 0;
      
      public static const PANEL_ADVENTURE_ROOM_TIP:int = 1;
      
      private var m_stateData:MissionStateData;
      
      private var m_taskListPanel:MissionListPanel;
      
      private var m_taskInfoPanel:MissionInfoPanel;
      
      private var m_taskRewardPanel:MissionCompletePanel;
      
      private var m_testPanelToBeOpen:Boolean;
      
      private var m_taskTestPanel:MissionTestPanel;
      
      private var m_gradualTaskPanel:GradualTaskList;
      
      private var m_gradualToBeOpen:Boolean;
      
      private var m_functionArr:Array;
      
      private var m_preTaskArr:Array = [];
      
      public var subTaskData:NewSubTaskData;
      
      private var m_tipDic:Dictionary;
      
      private var m_gradualArr:Array;
      
      private var m_preTaskListVisible:Boolean = true;
      
      private var m_taskListVisible:Boolean = true;
      
      private var m_soulNationArr:Array;
      
      private var m_jumpInfo:Object;
      
      public function MissionModule()
      {
         var _loc1_:int = 0;
         super();
         if(g_instance)
         {
            throw new Error("MissionModule是单例");
         }
         m_stateData = new MissionStateData();
         m_functionArr = [];
         _loc1_ = 0;
         while(_loc1_ <= 6)
         {
            m_functionArr[_loc1_] = true;
            _loc1_++;
         }
      }
      
      public static function getInstance() : MissionModule
      {
         if(g_instance == null)
         {
            g_instance = new MissionModule();
         }
         return g_instance;
      }
      
      private function get tipDic() : Dictionary
      {
         if(m_tipDic == null)
         {
            m_tipDic = new Dictionary();
         }
         return m_tipDic;
      }
      
      public function pushMissionTip(param1:int, param2:MovieClip) : void
      {
         tipDic[param1] = param2;
      }
      
      public function showMissionGuideTip(param1:int) : void
      {
         for(var _loc2_ in tipDic)
         {
            hideMissionGuideTip(_loc2_);
         }
         if(tipDic[param1])
         {
            tipDic[param1].visible = true;
            DisplayObjectUtils.playMovieClip(tipDic[param1]);
         }
      }
      
      public function hideMissionGuideTip(param1:int) : void
      {
         if(tipDic[param1])
         {
            tipDic[param1].visible = false;
            DisplayObjectUtils.stopMovieClip(tipDic[param1]);
         }
      }
      
      public function startLoad() : void
      {
         this.loadSwf("NewTask",true);
      }
      
      public function hideMissionListPanel() : void
      {
         if(this.m_taskListPanel)
         {
            this.m_taskListPanel.onHide(null);
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         this.m_taskListPanel = new MissionListPanel();
         this.m_taskListPanel.visible = m_taskListVisible;
         this.m_taskInfoPanel = new MissionInfoPanel();
         this.m_taskRewardPanel = new MissionCompletePanel();
         this.refresh();
         if(this.m_testPanelToBeOpen)
         {
            this.openTestPanel();
         }
         if(m_gradualToBeOpen)
         {
            this.openGradualList();
         }
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         this.refresh();
      }
      
      public function showTaskInfo(param1:int) : void
      {
         this.m_stateData.openInfoPanel(param1);
         this.refresh();
      }
      
      public function showNationTaskInfo(param1:String, param2:String) : void
      {
         this.m_stateData.openNationInfoPanel(param1,param2);
         this.refresh();
      }
      
      public function showTaskInfoByIndex(param1:int) : void
      {
         if(PKRaceControl.getInstance().matching)
         {
            PromptControl.getInstance().autoDestroyText("匹配状态下不能进行此操作");
            return;
         }
         var _loc2_:MissionData = this.m_stateData.getMissionDataByIndex(param1);
         switch(_loc2_.taskId - -4)
         {
            case 0:
            case 1:
            case 2:
               break;
            case 3:
               UnitedNationsModule.getInstance().switchTab(2,2);
               break;
            default:
               this.showTaskInfo(_loc2_.taskId);
         }
      }
      
      public function updateGuanfengTask() : void
      {
         this.m_stateData.updateGuanfengTask();
         this.refresh();
      }
      
      public function checkNewTask(param1:Array, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = param1.concat(param2);
         var _loc6_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc7_.length)
         {
            _loc6_[_loc7_[_loc4_]] = true;
            if(!m_preTaskArr[_loc7_[_loc4_]])
            {
               _loc5_ = int(_loc7_[_loc4_]);
               if(_loc5_ != 0)
               {
                  _loc3_ = checkGuide(_loc5_);
                  if(_loc3_ > 0)
                  {
                     MissionGuideControl.getInstance().showGuide(_loc3_);
                  }
               }
            }
            _loc4_++;
         }
         m_preTaskArr = _loc6_;
      }
      
      public function receiveTaskArr(param1:Array, param2:Array) : void
      {
         this.checkNewTask(param1,param2);
         param2.sort();
         m_gradualArr = param2;
         this.m_stateData.getMissionArr(param1,param2);
         this.refresh();
      }
      
      public function doWhenFirstTaskChange(param1:int) : void
      {
         if(GameData.me.maxSoulLevel < 20)
         {
            showTaskInfo(param1);
         }
      }
      
      public function getReceiveTaskArrLength() : int
      {
         if(m_gradualArr)
         {
            return m_gradualArr.length;
         }
         return 0;
      }
      
      public function receiveChangeTaskState(param1:int, param2:int) : void
      {
         var _loc3_:MissionData = DataMissionControl.getInstance().getMissionData(param1);
         if(_loc3_)
         {
            _loc3_.state = param2;
            if(_loc3_.preState != 2)
            {
               this.showTaskInfo(param1);
            }
            this.refresh();
         }
      }
      
      public function setNationTaskState(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         this.m_stateData.setNationTaskState(0,param2,param3,param4);
         this.refresh();
      }
      
      public function setHellTaskState(param1:int, param2:int) : void
      {
         this.m_stateData.setHellTaskState(param1,param2);
      }
      
      public function setNationTaskNation(param1:int) : void
      {
         this.m_stateData.setNationTaskNation(param1);
         this.refresh();
      }
      
      public function removeTask(param1:int) : void
      {
         this.m_stateData.removeTask(param1);
         this.refresh();
      }
      
      public function addTask(param1:int) : void
      {
         this.m_stateData.addTask(param1);
         this.refresh();
      }
      
      public function closeTaskInfo() : void
      {
         this.m_stateData.closeInfoPanel();
         this.openOrCloseTaskList(true);
         this.refresh();
      }
      
      public function get stateData() : MissionStateData
      {
         return this.m_stateData;
      }
      
      public function checkOpenPanelMission(param1:int) : Boolean
      {
         return m_stateData.checkOpenPanelMission(param1) || this.checkGradualOpenMission(param1);
      }
      
      private function checkGradualOpenMission(param1:int) : Boolean
      {
         var _loc3_:MissionData = null;
         for each(var _loc2_:int in m_gradualArr)
         {
            _loc3_ = DataMissionControl.getInstance().getMissionData(_loc2_);
            if(_loc3_.state != 2 && _loc3_.subTaskVec && _loc3_.subTaskVec[0].type == 13 && _loc3_.subTaskVec[0].content == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function receiveSubTaskProcess(param1:int, param2:int) : void
      {
         this.m_stateData.setSubTaskProcess(param1,param2);
         this.refresh();
      }
      
      public function openTestPanel() : void
      {
         if(this.m_isComplete)
         {
            if(!this.m_taskTestPanel)
            {
               this.m_taskTestPanel = new MissionTestPanel();
            }
            this.m_taskTestPanel.show();
         }
         else
         {
            m_testPanelToBeOpen = true;
            if(!this.m_isLoading)
            {
               this.startLoad();
            }
         }
      }
      
      public function openGradualList() : void
      {
         if(m_isComplete)
         {
            if(!m_gradualTaskPanel)
            {
               m_gradualTaskPanel = new GradualTaskList();
            }
            m_gradualTaskPanel.setTaskData(m_gradualArr);
            m_gradualTaskPanel.show();
         }
         else
         {
            m_gradualToBeOpen = true;
            if(!m_isLoading)
            {
               startLoad();
            }
         }
      }
      
      public function closeGradualList() : void
      {
         if(m_gradualTaskPanel && m_gradualTaskPanel.isPopUp)
         {
            m_gradualTaskPanel.hide();
         }
      }
      
      public function getFunctionArr(param1:Array) : void
      {
         this.m_functionArr = param1;
         this.refreshFunction();
      }
      
      public function openFunction(param1:int) : void
      {
         this.m_functionArr[param1] = true;
         this.refreshFunction();
      }
      
      public function closeFunction(param1:int) : void
      {
         this.m_functionArr[param1] = false;
         this.refreshFunction();
      }
      
      public function getFunctionOpen(param1:int) : Boolean
      {
         if(param1 == 0)
         {
            return this.m_functionArr[2] || this.m_functionArr[6];
         }
         return this.m_functionArr[param1];
      }
      
      public function refreshFunction() : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("TASK_REFRESH_FUNCTION"));
      }
      
      private function refresh() : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_OVER",onNewGuideOver);
            return;
         }
         if(this.m_isComplete)
         {
            m_taskListPanel.topPopUp();
            this.m_taskListPanel.refresh();
            this.m_taskInfoPanel.refresh();
            this.m_taskRewardPanel.refresh();
            AdventureMapContorl.getInstance().resetGuide();
         }
         else if(!this.m_isLoading)
         {
            this.startLoad();
         }
      }
      
      public function taskListPanelRefresh() : void
      {
         if(this.m_taskListPanel)
         {
            this.m_taskListPanel.refresh();
         }
      }
      
      private function onNewGuideOver(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OVER",onNewGuideOver);
         this.refresh();
      }
      
      public function showFunctionHint(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = "";
         var _loc5_:String = "";
         switch(param1)
         {
            case 0:
               _loc3_ = "试练塔";
               _loc2_ = this.getFunctionTaskId(2);
               break;
            case 1:
               _loc3_ = "渡口";
               _loc2_ = this.getFunctionTaskId(1);
               break;
            case 2:
               _loc3_ = "卧龙塔";
               _loc2_ = this.getFunctionTaskId(2);
               break;
            case 3:
               _loc3_ = "校场";
               _loc2_ = this.getFunctionTaskId(3);
               break;
            case 6:
               _loc3_ = "过关斩将";
               _loc2_ = this.getFunctionTaskId(6);
               break;
            default:
               return;
         }
         var _loc4_:MissionData = DataMissionControl.getInstance().getMissionData(_loc2_);
         if(_loc4_)
         {
            _loc5_ = _loc4_.taskName;
            HintTextControl.getInstance().showMsgByIdArg(2101,[_loc3_,_loc5_]);
         }
      }
      
      private function getFunctionTaskId(param1:int) : int
      {
         var _loc2_:MissionData = null;
         for each(_loc2_ in DataMissionControl.getInstance().taskArr)
         {
            if(_loc2_.valid != 0 && _loc2_.newSystem == param1)
            {
               return _loc2_.taskId;
            }
         }
         return 0;
      }
      
      public function openOrCloseTaskList(param1:Boolean, param2:UIComponent = null) : void
      {
         m_preTaskListVisible = m_stateData.taskListVisible;
         if(param2)
         {
            param2.addEventListener("close",onRecoverVisible);
         }
         this.m_stateData.taskListVisible = param1;
         this.refresh();
      }
      
      private function onRecoverVisible(param1:Event) : void
      {
         openOrCloseTaskList(m_preTaskListVisible);
      }
      
      public function set taskListVisible(param1:Boolean) : void
      {
         if(m_taskListPanel)
         {
            this.m_taskListPanel.visible = param1;
         }
         else
         {
            m_taskListVisible = param1;
         }
      }
      
      public function hasUnfinishTask(param1:int) : Boolean
      {
         var _loc2_:MissionData = DataMissionControl.getInstance().getMissionData(param1);
         if(_loc2_ && _loc2_.state == 1)
         {
            return true;
         }
         return false;
      }
      
      public function checkTaskDoing(param1:int) : void
      {
         var _loc2_:MissionData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = MissionModule.getInstance().stateData.getMissionDataByIndex(_loc3_);
            if(_loc2_ && param1 == _loc2_.taskId)
            {
               if(this.hasUnfinishTask(_loc2_.taskId))
               {
                  Send.sendCheckMissionBranchLine(param1);
                  break;
               }
            }
            _loc3_++;
         }
      }
      
      public function hasUnfinishSubTaskTypeAndParam(param1:int, param2:int = 0) : Boolean
      {
         var _loc5_:MissionData = null;
         var _loc3_:Vector.<NewSubTaskData> = undefined;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = this.m_stateData.getTaskCount();
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this.m_stateData.getMissionDataByIndex(_loc6_);
            if(_loc5_.state == 1)
            {
               _loc3_ = _loc5_.subTaskVec;
               if(_loc3_)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc3_.length)
                  {
                     if(_loc3_[_loc7_].type == param1 && (_loc3_[_loc7_].progress == 0 || _loc3_[_loc7_].progress < _loc3_[_loc7_].totalProgress))
                     {
                        if(param2 == 0 || _loc3_[_loc7_].content == param2)
                        {
                           return true;
                        }
                     }
                     _loc7_++;
                  }
               }
            }
            _loc6_++;
         }
         return false;
      }
      
      public function checkGuide(param1:int) : int
      {
         var _loc2_:MissionData = DataMissionControl.getInstance().getMissionData(param1);
         if(_loc2_.subTaskVec[0].type == 3 && _loc2_.subTaskVec[0].content > 0)
         {
            return 12;
         }
         return 0;
      }
      
      private function initNationArr() : void
      {
         var _loc2_:SoulSlotXmlData = null;
         m_soulNationArr = [];
         var _loc3_:Dictionary = HunterDataModel.getInstance().getDic(0);
         for each(var _loc1_:HunterData in _loc3_)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(_loc1_.itemId);
            if(!m_soulNationArr[_loc2_.country])
            {
               m_soulNationArr[_loc2_.country] = [];
            }
            m_soulNationArr[_loc2_.country].push(_loc1_.itemId);
         }
      }
      
      private function getSoulIdByNation(param1:int) : int
      {
         if(!m_soulNationArr)
         {
            initNationArr();
         }
         if(m_soulNationArr[param1])
         {
            return m_soulNationArr[param1][int(Math.random() * 4)];
         }
         return 10080;
      }
      
      private function confirmToJump() : void
      {
         this.missionJumpModule(m_jumpInfo.subTaskData,m_jumpInfo.taskId,m_jumpInfo.closePanel);
      }
      
      public function missionJumpModule(param1:NewSubTaskData, param2:int = 0, param3:Boolean = true) : Boolean
      {
         var _loc4_:int = 0;
         if(!param1.type)
         {
            return false;
         }
         subTaskData = param1;
         if(RoomControl.getInstance().nowIsInRoom)
         {
            m_jumpInfo = {
               "subTaskData":param1,
               "taskId":param2,
               "closePanel":param3
            };
            RoomControl.getInstance().requestLeaveRoom_ForAwake(confirmToJump);
            return true;
         }
         if(staticCFG.is_catching)
         {
            PromptControl.getInstance().autoDestroyText("猎魂中无法自动跳转");
            return false;
         }
         if(staticCFG.currentFightArea != 0)
         {
            PromptControl.getInstance().autoDestroyText("副本中无法跳转");
            return false;
         }
         if(param2 != 0)
         {
            _loc4_ = MissionModule.getInstance().checkGuide(param2);
            if(_loc4_ > 0)
            {
               MissionGuideControl.getInstance().showGuide(_loc4_);
            }
         }
         checkShowOrHideMission(param2);
         if(_loc4_ == 1 || _loc4_ == 11)
         {
            CommonUtils.closeAllPanel();
         }
         else
         {
            if(param3)
            {
               ModuleManager.getInstance().closePanel(StaticModule.name_HunterSoul);
               ModuleManager.getInstance().closePanel(StaticModule.name_SoulPalace);
               PracticeTowerControl.getInstance().closePanel();
               GPControl.getInstance().closePanel();
               if(param1.type != 7 && param1.type != 8)
               {
                  AdventureMapContorl.getInstance().closePanel();
                  RoomControl.getInstance().closePanel();
               }
               ModuleManager.getInstance().closePanel(StaticModule.name_SoulCatch);
               ModuleManager.getInstance().closePanel(StaticModule.name_SkillLearn);
               ModuleManager.getInstance().closePanel(StaticModule.name_SoulLevelUp);
               PopUpControl.closeAllPopUpPanel();
               MainUIContorl.getInstance().openPanel();
            }
            if(GameData.g_isClassicMode)
            {
               this.classicModeJump(param1,param2);
            }
            else
            {
               sceneModeJump(param1,param2);
            }
         }
         return true;
      }
      
      private function sceneModeJump(param1:NewSubTaskData, param2:int) : void
      {
         switch(param1.type)
         {
            case 1:
               NewGuideControl.getInstance().autoWalkTask(2000075);
               break;
            case 2:
               NewGuideControl.getInstance().autoWalkTask(2000074);
               break;
            case 3:
               DataSoulPalace.getInstance().openSkill(false,param2);
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               break;
            case 4:
               DataSoulPalace.getInstance().openLevelUp();
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               break;
            case 5:
            case 6:
            case 12:
            case 20:
               NewGuideControl.getInstance().autoWalkTask(2000078);
               break;
            case 7:
            case 8:
               NewGuideControl.getInstance().autoWalkTask(2000079);
               break;
            case 9:
            case 19:
               NewGuideControl.getInstance().autoWalkTask(2000077);
               break;
            case 10:
               GPControl.getInstance().openPanel();
               break;
            case 13:
               switch(param1.content - 1001)
               {
                  case 0:
                     NationInvestControl.getInstance().autoChooseToOpen();
                     break;
                  case 2:
                     NewOrbmentControl.getInstance().openOrbmentPanel();
                     NewOrbmentControl.getInstance().setCurrentPanel(2);
                     break;
                  case 3:
                     BarracksModule.getInstance().prepareToOpen();
               }
               break;
            case 14:
               NewOrbmentControl.getInstance().openOrbmentPanel();
               NewOrbmentControl.getInstance().setCurrentPanel(1);
               break;
            case 15:
               NewOrbmentControl.getInstance().openOrbmentPanel();
               NewOrbmentControl.getInstance().setCurrentPanel(2);
               break;
            case 16:
               HandBookModule.getInstance().switchTab(2);
               break;
            case 17:
               HandBookModule.getInstance().switchTab(1);
               break;
            case 18:
            case 25:
               NewGuideControl.getInstance().autoWalkTask(2000073);
               break;
            case 24:
               CatchCatModule.getInstance().openPanel();
               break;
            case 26:
               break;
            case 27:
               GodCatchControl.instance.onOpenCatchPanel();
               break;
            case 28:
               GodSelectedControl.getInstance().openPanelSearch();
               break;
            case 29:
               GodSelectedControl.getInstance().openPanelSynth();
               break;
            case 30:
               DragonBoatController.instance.onOpenStartPanel();
               break;
            case 31:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case 32:
               SoulWalkedControl.getInstance().openPlan();
               MissionModule.getInstance().checkTaskDoing(100003);
               break;
            case 33:
               TrainingCampControl.getInstance().openPanel();
               MissionModule.getInstance().checkTaskDoing(100004);
               break;
            case 34:
               SoulControl.getInstance().openPanel();
               SoulControl.getInstance().switchTab(2);
               break;
            case 35:
               SoulControl.getInstance().openInscriptionFlag = true;
               SoulControl.getInstance().openPanel();
               SoulControl.getInstance().switchTab(3);
               break;
            case 36:
               PracticeTowerControl.getInstance().onOpenJianzhong();
               MissionModule.getInstance().checkTaskDoing(100008);
               break;
            case 37:
               BeastWorldControl.getInstance().openPanel();
         }
      }
      
      private function classicModeJump(param1:NewSubTaskData, param2:int) : void
      {
         switch(param1.type)
         {
            case 1:
               if(param1.content > 10000)
               {
                  JumpToModuleControl.jumpToHunterSoul(param1.content,1);
               }
               else if(param1.id == 3002)
               {
                  JumpToModuleControl.jumpToHunterSoul(10044,1);
               }
               else
               {
                  JumpToModuleControl.jumpToHunterSoul(getSoulIdByNation(param1.content),1);
               }
               break;
            case 2:
               JumpToModuleControl.jumpToCatchSoul(param1.content);
               break;
            case 3:
               DataSoulPalace.getInstance().openSkill(false,param2);
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               break;
            case 4:
               DataSoulPalace.getInstance().openLevelUp();
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               break;
            case 5:
               PracticeTowerControl.getInstance().onOpenWolong();
               break;
            case 6:
               PracticeTowerControl.getInstance().onOpenConquer();
               break;
            case 7:
            case 8:
               if(param1.content < 100000)
               {
                  AdventureMapContorl.getInstance().openToPass(param1.content * 10 + 2);
               }
               else
               {
                  AdventureMapContorl.getInstance().openToPass(param1.content);
               }
               break;
            case 9:
               MainUIContorl.getInstance().mainUIView.onPK(null);
               break;
            case 10:
               GPControl.getInstance().openPanel();
               break;
            case 12:
               PracticeTowerControl.getInstance().onOpenSpeed();
               break;
            case 13:
               switch(param1.content - 1001)
               {
                  case 0:
                     NationInvestControl.getInstance().autoChooseToOpen();
                     break;
                  case 2:
                     NewOrbmentControl.getInstance().openOrbmentPanel();
                     NewOrbmentControl.getInstance().setCurrentPanel(2);
                     break;
                  case 3:
                     BarracksModule.getInstance().prepareToOpen();
               }
               break;
            case 14:
               NewOrbmentControl.getInstance().openOrbmentPanel();
               NewOrbmentControl.getInstance().setCurrentPanel(1);
               break;
            case 15:
               NewOrbmentControl.getInstance().openOrbmentPanel();
               NewOrbmentControl.getInstance().setCurrentPanel(2);
               break;
            case 16:
               HandBookModule.getInstance().switchTab(2);
               break;
            case 17:
               HandBookModule.getInstance().switchTab(1);
               break;
            case 18:
               KingdomModule.getInstance().openPanel();
               MissionModule.getInstance().checkTaskDoing(100005);
               break;
            case 19:
               PK2Control.getInstance().openPK2RoomList();
               break;
            case 20:
               PracticeTowerControl.getInstance().openPrepareFight();
               break;
            case 24:
               CatchCatModule.getInstance().openPanel();
               break;
            case 25:
               KingdomModule.getInstance().openPanel();
               break;
            case 26:
               break;
            case 27:
               GodCatchControl.instance.onOpenCatchPanel();
               break;
            case 28:
               GodSelectedControl.getInstance().openPanelSearch();
               break;
            case 29:
               GodSelectedControl.getInstance().openPanelSynth();
               break;
            case 30:
               DragonBoatController.instance.onOpenStartPanel();
               break;
            case 31:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case 32:
               SoulWalkedControl.getInstance().openPlan();
               MissionModule.getInstance().checkTaskDoing(100003);
               break;
            case 33:
               TrainingCampControl.getInstance().openPanel();
               MissionModule.getInstance().checkTaskDoing(100004);
               break;
            case 34:
               SoulControl.getInstance().openPanel();
               SoulControl.getInstance().switchTab(2);
               break;
            case 35:
               SoulControl.getInstance().openInscriptionFlag = true;
               SoulControl.getInstance().openPanel();
               SoulControl.getInstance().switchTab(3);
               break;
            case 36:
               PracticeTowerControl.getInstance().onOpenJianzhong();
               MissionModule.getInstance().checkTaskDoing(100008);
               break;
            case 37:
               BeastWorldControl.getInstance().openPanel();
         }
      }
      
      public function missionJumpModuleCompleteWalk() : Boolean
      {
         if(subTaskData && subTaskData.type)
         {
            switch(subTaskData.type)
            {
               case 1:
                  if(subTaskData.content > 10000)
                  {
                     JumpToModuleControl.jumpToHunterSoul(subTaskData.content,1);
                  }
                  else if(subTaskData.id == 3002)
                  {
                     JumpToModuleControl.jumpToHunterSoul(10044,1);
                  }
                  else
                  {
                     JumpToModuleControl.jumpToHunterSoul(getSoulIdByNation(_subTaskData.content),1);
                  }
                  break;
               case 2:
                  JumpToModuleControl.jumpToCatchSoul(subTaskData.content);
                  break;
               case 5:
                  PracticeTowerControl.getInstance().onOpenWolong();
                  break;
               case 6:
                  PracticeTowerControl.getInstance().onOpenConquer();
                  break;
               case 7:
               case 8:
                  if(subTaskData.content < 100000)
                  {
                     AdventureMapContorl.getInstance().openToPass(subTaskData.content * 10 + 2);
                  }
                  else
                  {
                     AdventureMapContorl.getInstance().openToPass(subTaskData.content);
                  }
                  break;
               case 9:
                  MainUIContorl.getInstance().mainUIView.onPK(null);
                  break;
               case 12:
                  PracticeTowerControl.getInstance().onOpenSpeed();
                  break;
               case 19:
                  PK2Control.getInstance().openPK2RoomList();
                  break;
               case 20:
                  PracticeTowerControl.getInstance().openPrepareFight();
                  break;
               case 18:
               case 25:
                  KingdomModule.getInstance().openPanel();
                  MissionModule.getInstance().checkTaskDoing(100005);
            }
         }
         return undefined;
      }
      
      private function checkShowOrHideMission(param1:int) : void
      {
         var _loc2_:Array = [401];
         if(_loc2_.indexOf(param1) != -1)
         {
            MissionModule.getInstance().openOrCloseTaskList(false);
         }
      }
      
      public function addUnshowMission(param1:Array) : void
      {
         this.m_stateData.addUnshowMission(param1);
      }
   }
}

