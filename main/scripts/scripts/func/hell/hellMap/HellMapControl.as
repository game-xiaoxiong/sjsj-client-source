package func.hell.hellMap
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import func.delayMsg.DelayMsgControl;
   import func.hell.hellMap.data.HellMapConfigData;
   import func.hell.hellMap.data.HellMapConfigDataItem;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMap.featsreward.FeatsRewardPanel;
   import func.hell.hellMap.protocal.HellMapSend;
   import func.hell.hellMap.ui.HellMapPanel;
   import func.hell.hellMap.ui.HellMapTest;
   import func.hell.hellMission.HellMissionHall;
   import func.hell.hellMission.HellMissionMainView;
   import func.hell.hellMission.HellMissionMarket;
   import func.hell.hellMission.HellMissionTask;
   import func.hell.hellMission.data.HellMissionData;
   import func.mission.MissionModule;
   import func.springSoulBack.QuestionBtnControl;
   import net.protocol.adventure.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   
   public class HellMapControl
   {
      
      public static const STATUS_OPEN:int = 1;
      
      public static const STATUS_READY:int = 2;
      
      public static const STATUS_HIDE:int = 3;
      
      public static const STATUS_FUTURE:int = 4;
      
      public static const STATUS_NEED_CAMP:int = 5;
      
      public static const STATUS_NEED_REPUTATION:int = 6;
      
      private static const m_passId:int = 102021;
      
      private static var g_instance:HellMapControl;
      
      public static const BuilderNameArr:Array = ["城主大厅","任务大厅","功勋市场"];
      
      public static const BuilderTalkArr:Array = ["功勋越高\n每天奖励越丰富哦","完成我委托的任务就可以提升功勋","哼，强者才有资格在我这兑换好东西"];
      
      public static const SoulIdArr:Array = [[10154,10152,10052],[10014,10049,10021]];
      
      private var m_mapPanel:HellMapPanel;
      
      private var m_testPanel:HellMapTest;
      
      private var m_funcData:HellMapData;
      
      private var m_isMapPointInit:Boolean = false;
      
      private var m_hellMissionPanel:HellMissionMainView;
      
      private var m_hellMissionHall:HellMissionHall;
      
      private var m_hellMissionTask:HellMissionTask;
      
      private var m_hellMissionMarket:HellMissionMarket;
      
      private var m_missionSubPanel:Array = [];
      
      private var m_missionSubClass:Array = [HellMissionHall,HellMissionTask,HellMissionMarket];
      
      private var m_btnMessage:MovieClip;
      
      private var m_isShowBtn:Boolean;
      
      public var curOverPoint:int;
      
      private var m_featsReward:FeatsRewardPanel;
      
      public function HellMapControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_mapPanel = new HellMapPanel();
         m_funcData = new HellMapData();
         m_testPanel = new HellMapTest();
         m_hellMissionPanel = new HellMissionMainView();
         TimeManage.getInstance().add(2000,updateTickCount);
      }
      
      public static function getInstance() : HellMapControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new HellMapControl();
         return g_instance;
      }
      
      public function get funcData() : HellMapData
      {
         return m_funcData;
      }
      
      public function openMapPanel() : void
      {
         m_mapPanel.show();
         showMovie();
      }
      
      public function closeMapPanel() : void
      {
         if(m_mapPanel == null)
         {
            return;
         }
         m_mapPanel.hide();
      }
      
      public function openTestPanel() : void
      {
         m_testPanel.show();
      }
      
      public function choose(param1:int) : void
      {
      }
      
      public function requestTestResult() : void
      {
         PromptControl.getInstance().debugText("请求测试结果");
         HellMapSend.request_hell_map_suggest_camp();
      }
      
      public function testMap() : void
      {
         requestMainData();
      }
      
      public function testTest() : void
      {
         m_funcData.testStatus = 2;
         m_testPanel.readyToUpdateWhenMainData();
      }
      
      public function receive_adventureList() : void
      {
         m_mapPanel.readyToUpdateWhenMainData();
         if(AdventureModel.getInstance().checkAdventureOpenStatus(102021))
         {
            if(m_mapPanel.isPopUp && m_funcData.testStatus < 3)
            {
               DelayMsgControl.getInstance().pushOutSceneDelayCallBack(openTestPanel);
            }
         }
      }
      
      public function checkCanTest() : Boolean
      {
         return AdventureModel.getInstance().checkAdventureOpenStatus(102021);
      }
      
      private function initMapPoint() : void
      {
         if(m_isMapPointInit)
         {
            return;
         }
         m_isMapPointInit = true;
         m_mapPanel.initMapPoint();
      }
      
      public function receive_MainData(param1:int, param2:int, param3:int, param4:Array, param5:Array, param6:int, param7:int, param8:int, param9:int, param10:Array) : void
      {
         m_funcData.camp = 0;
         m_funcData.isReady = true;
         if(param1 < 0)
         {
            m_funcData.testStatus = 2;
            m_funcData.recommendCamp = Math.abs(param1);
         }
         else if(param1 == 0)
         {
            m_funcData.testStatus = 1;
         }
         else
         {
            m_funcData.testStatus = 3;
            m_funcData.camp = param1;
         }
         m_funcData.reputation = param2;
         m_funcData.exchangeNum = param3;
         m_funcData.selectedList = param4;
         m_funcData.selectableList = param5;
         m_funcData.finishedCount = param6;
         m_funcData.refreshedCount = param7;
         m_funcData.refreshStamp = param8;
         m_funcData.getReputationReward = param9;
         m_funcData.exchangeStateIds = param10;
         m_testPanel.readyToUpdateWhenMainData();
         m_mapPanel.readyToUpdateWhenMainData();
         this.updateHellMissionPanel();
      }
      
      public function receive_reputation_reward() : void
      {
         m_funcData.getReputationReward = 1;
         this.updateHellMissionPanel();
      }
      
      public function requestMainData() : void
      {
         HellMapSend.request_hell_map_data();
      }
      
      public function requestGetRecommend() : void
      {
         HellMapSend.request_hell_map_suggest_camp();
      }
      
      public function requestChooseCamp(param1:int) : void
      {
         HellMapSend.request_hell_map_select_camp(param1);
      }
      
      public function receive_SelectCamp(param1:int) : void
      {
         if(m_testPanel.isPopUp)
         {
            m_testPanel.hide();
         }
      }
      
      public function openHellMissionSubPanel(param1:int) : void
      {
         if(m_missionSubPanel.length == 0)
         {
            m_missionSubPanel = [m_hellMissionHall,m_hellMissionTask,m_hellMissionMarket];
         }
         if(m_missionSubPanel[param1] == null)
         {
            m_missionSubPanel[param1] = new m_missionSubClass[param1]();
            (m_missionSubPanel[param1] as CommonWindow).show();
         }
         else
         {
            (m_missionSubPanel[param1] as CommonWindow).show();
         }
         m_hellMissionHall = m_missionSubPanel[0];
         m_hellMissionTask = m_missionSubPanel[1];
         m_hellMissionMarket = m_missionSubPanel[2];
      }
      
      public function openHellMissionPanel() : void
      {
         if(m_funcData.camp != 1 && m_funcData.camp != 2)
         {
            PromptControl.getInstance().autoDestroyText("你没有加入任何阵营");
            return;
         }
         if(!m_hellMissionPanel)
         {
            m_hellMissionPanel = new HellMissionMainView();
         }
         if(!m_hellMissionPanel.isPopUp)
         {
            MissionModule.getInstance().openOrCloseTaskList(false);
            m_hellMissionPanel.show();
         }
      }
      
      public function closeHellMissionPanel() : void
      {
         if(m_hellMissionPanel && m_hellMissionPanel.isPopUp)
         {
            m_hellMissionPanel.hide();
         }
      }
      
      public function updateHellMissionPanel() : void
      {
         if(m_hellMissionPanel)
         {
            m_hellMissionPanel.readyToUpdateWhenMainData();
         }
         if(m_hellMissionHall)
         {
            m_hellMissionHall.readyToUpdateWhenMainData();
         }
         if(m_hellMissionMarket)
         {
            m_hellMissionMarket.readyToUpdateWhenMainData();
         }
         if(m_hellMissionTask)
         {
            m_hellMissionTask.readyToUpdateWhenMainData();
         }
      }
      
      public function tryGetTask(param1:HellMissionData) : void
      {
         if(m_funcData.selectedList.length >= 3)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("最多可同时领取3个任务");
            return;
         }
         if(m_funcData.finishedCount + m_funcData.selectedList.length >= 20)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("每天最多可领取20个任务");
            return;
         }
         if(m_funcData.checkMissionSelected(param1.condId))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("已领取相同任务，请完成后再来领取");
            return;
         }
         HellMapSend.request_hell_map_get_task(param1.index);
      }
      
      public function tryRefresh(param1:Boolean) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_funcData.finishedCount + m_funcData.selectedList.length >= 20)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("每天最多可领取20个任务");
            return;
         }
         if(param1)
         {
            HellMapSend.request_hell_map_refresh_task();
            return;
         }
         if(m_funcData.checkHasHighQualityTask())
         {
            _loc3_ = "当前有金色任务可领取，仍然要刷新吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",2,HellMapSend.request_hell_map_refresh_task);
            _loc2_.tipContent = "每次刷新需要消耗2元宝";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         _loc3_ = "本次刷新需要消耗2元宝，是否刷新？";
         _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
         _loc2_.yesLabel = "确认";
         _loc2_.noLabel = "取消";
         _loc2_.yesCallBack = HellMapSend.request_hell_map_refresh_task;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function tryGetReward(param1:int) : void
      {
         HellMapSend.request_hell_map_get_cond_reward(param1);
      }
      
      public function tryGetDailyReward() : void
      {
         HellMapSend.request_hell_map_reputation_reward();
      }
      
      public function showMask(param1:Boolean) : void
      {
         m_mapPanel.resetMask(param1);
      }
      
      public function updateCurPage() : void
      {
         if(!m_hellMissionPanel)
         {
            return;
         }
         if(m_hellMissionPanel.isPopUp)
         {
            m_hellMissionPanel.readyToUpdateWhenMainData();
         }
      }
      
      public function showMovie() : void
      {
         var _loc1_:int = int(CacheData.getInstance().seeHellStory);
         if(_loc1_ != 1)
         {
            CacheData.getInstance().seeHellStory = 1;
            NewStoryModule.getInstance().onPlayStoryMovie("Hell",null,true,552,82,0,0.2);
         }
      }
      
      public function isHasCompTask() : Boolean
      {
         var _loc1_:HellMissionData = null;
         if(m_funcData)
         {
            if(m_funcData.selectedList)
            {
               for each(_loc1_ in m_funcData.selectedList)
               {
                  if(_loc1_)
                  {
                     if(_loc1_.subCond.state == 1)
                     {
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
      
      private function updateTickCount() : void
      {
         if(m_isShowBtn)
         {
            if(!isHasCompTask())
            {
               if(m_btnMessage)
               {
                  m_isShowBtn = false;
                  QuestionBtnControl.getInstance().removeBtn(m_btnMessage);
               }
            }
            return;
         }
         if(!isHasCompTask())
         {
            return;
         }
         if(staticCFG.currentFightArea != 0)
         {
            return;
         }
         m_isShowBtn = true;
         if(!m_btnMessage)
         {
            m_btnMessage = Global.g_ResourcesManager.getResForDisObj("NewInterface_HellTask_Btn") as MovieClip;
            m_btnMessage.buttonMode = true;
            QuestionBtnControl.getInstance().pushDispObj(m_btnMessage,openGuidePanel,true);
         }
         else
         {
            QuestionBtnControl.getInstance().pushDispObj(m_btnMessage,openGuidePanel,true);
         }
      }
      
      public function openGuidePanel() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            PromptControl.getInstance().autoDestroyText("你有任务完成了，请到冥界领取");
            return;
         }
         m_isShowBtn = false;
         this.openHellMissionPanel();
         this.openHellMissionSubPanel(1);
      }
      
      public function receiveExitRoom() : void
      {
         Send.getAdventureList();
      }
      
      public function updateRoute(param1:int) : void
      {
         m_mapPanel.updateRoute(param1);
      }
      
      public function openToPass(param1:int) : void
      {
         if(m_funcData.camp == 0)
         {
            this.openMapPanel();
            return;
         }
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         AdventureModel.getInstance().setGroupId(_loc2_.groupId);
         AdventureModel.getInstance().forceSetTargetByPassId(param1);
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 3;
         HellMapControl.getInstance().openMapPanel();
         RoomControl.getInstance().openHallPanel(1);
      }
      
      private function checkLastPointEnable(param1:int) : Boolean
      {
         var _loc3_:HellMapConfigDataItem = null;
         var _loc5_:HellMapConfigDataItem = HellMapConfigData.getInstance().getItem(param1);
         var _loc4_:Array = HellMapConfigData.getInstance().getCampArr(m_funcData.camp);
         var _loc2_:int = _loc4_.indexOf(_loc5_);
         if(_loc2_ != -1)
         {
            _loc3_ = _loc4_[_loc2_ - 1];
            if(_loc3_)
            {
               if(checkIsEnable(_loc3_.pointId) == false)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public function checkIsEnable(param1:int) : Boolean
      {
         var _loc5_:HellMapConfigDataItem = HellMapConfigData.getInstance().getItem(param1);
         var _loc2_:Array = AdventureModel.getInstance().adventureList;
         var _loc3_:AdventureGroup = _loc2_[_loc5_.pointGroup];
         var _loc4_:Boolean = Boolean(_loc3_.getList()[0].enabled);
         if(_loc4_ && _loc5_.specialLimit != 1 && m_funcData.reputation >= _loc5_.reputation)
         {
            if(_loc5_.camp > 0 && m_funcData.testStatus >= 3)
            {
               if(checkLastPointEnable(param1))
               {
                  return true;
               }
               return false;
            }
            if(_loc5_.camp == 0)
            {
               return true;
            }
         }
         return false;
      }
      
      public function checkPointStatus(param1:int) : int
      {
         var _loc5_:Boolean = false;
         var _loc6_:HellMapConfigDataItem = HellMapConfigData.getInstance().getItem(param1);
         var _loc2_:Array = AdventureModel.getInstance().adventureList;
         var _loc3_:AdventureGroup = _loc2_[_loc6_.pointGroup];
         if(checkIsEnable(param1))
         {
            return 1;
         }
         var _loc4_:HellMapConfigDataItem = HellMapConfigData.getInstance().getCampArr(m_funcData.camp)[_loc6_.route - 1];
         if(_loc4_ == null)
         {
            return 1;
         }
         if(checkIsEnable(_loc4_.pointId))
         {
            if(_loc6_.specialLimit == 1)
            {
               return 4;
            }
            _loc5_ = Boolean(_loc3_.getList()[0].enabled);
            if(_loc5_ == false)
            {
               return 2;
            }
            if(m_funcData.reputation < _loc6_.reputation)
            {
               return 6;
            }
            if(_loc6_.camp > 0 && m_funcData.testStatus < 3)
            {
               return 5;
            }
         }
         return 3;
      }
      
      public function onOpenFeatsReward() : void
      {
         if(m_featsReward == null)
         {
            m_featsReward = new FeatsRewardPanel();
         }
         if(!m_featsReward.isPopUp)
         {
            m_featsReward.show();
         }
      }
   }
}

