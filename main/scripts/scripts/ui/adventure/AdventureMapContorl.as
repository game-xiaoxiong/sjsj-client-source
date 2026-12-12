package ui.adventure
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.map.MapSwitchControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.GameEvent;
   import func.WaterComeBack.WaterComeBackControl;
   import func.gradualOpen.GradualOpenModule;
   import func.hell.hellDoor.HellDoorControl;
   import func.hell.hellMap.HellMapControl;
   import func.mission.MissionModule;
   import module.ModuleWithProgressBar;
   import net.protocol.adventure.Send;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.newPanel.AdventureWorldMap;
   import ui.adventureBattle.AdventureBattleControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import utils.DateManage;
   
   public class AdventureMapContorl extends ModuleWithProgressBar
   {
      
      public static var ADVENTURE_MAP_TYPE:int = 0;
      
      private static var m_instance:AdventureMapContorl;
      
      public static const COUNT_DELAY_TIME:int = 2;
      
      public static var showBg:Boolean = true;
      
      private var m_newMap:AdventureWorldMap;
      
      private var m_hasGetAdventureList:Boolean;
      
      public var m_showMask:Boolean;
      
      public var expBuffState:Boolean = true;
      
      private var m_lastMaxLevel:int;
      
      public var m_data:Array = [];
      
      private var m_hasShowMsg:Boolean = false;
      
      private var m_isRequestMatch:Boolean;
      
      public function AdventureMapContorl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : AdventureMapContorl
      {
         if(!m_instance)
         {
            m_instance = new AdventureMapContorl();
         }
         return m_instance;
      }
      
      public static function checkIsNewPlayer() : Boolean
      {
         return GameData.g_createTime > 1411056000;
      }
      
      override public function init() : void
      {
         if(!this.m_isComplete && !this.m_isLoading)
         {
            super.init();
            m_barType = 2;
            loadSwf("Shipping_WorldMap");
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_newMap = new AdventureWorldMap();
         if(m_isOpen)
         {
            openPanel();
         }
         else
         {
            resetMap(true);
         }
      }
      
      public function resetMap(param1:Boolean = false) : void
      {
         if(m_isComplete == false)
         {
            return;
         }
         if(param1 || Boolean(m_newMap.isPopUp))
         {
            m_newMap.openInit();
         }
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!showBg)
         {
            AdventureMapContorl.getInstance().closePanel();
         }
         if(!MissionModule.getInstance().getFunctionOpen(1))
         {
            MissionModule.getInstance().showFunctionHint(1);
            if(RoomControl.getInstance().passRoomList)
            {
               RoomControl.getInstance().passRoomList.hide();
            }
            return;
         }
         if(ADVENTURE_MAP_TYPE == 6)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADVENTURE_BEAST"));
            AdventureMapContorl.getInstance().closePanel();
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("OPEN_ADVENTURE_MAP"));
         }
         if(m_isComplete == false)
         {
            if(m_isLoading == false)
            {
               init();
            }
            return;
         }
         if(!m_newMap.isPopUp)
         {
            Send.getAdventureGoldList();
            Send.getAdventureList();
            m_hasGetAdventureList = true;
            m_newMap.openInit();
            m_newMap.show();
            WaterComeBackControl.getInstance().openPanel(2);
            Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
            trace("显示map");
            if(RoomControl.getInstance().passRoomPanel)
            {
               if(RoomControl.getInstance().passRoomPanel.isPopUp)
               {
                  RoomControl.getInstance().passRoomPanel.hide();
                  RoomControl.getInstance().passRoomPanel.show();
               }
            }
         }
         if(m_newMap)
         {
            if(HellDoorControl.getInstance().needPlayStory)
            {
               HellDoorControl.getInstance().openShakeMc();
               Global.g_LocalEvents.addEventListener("STORY_OVER",onOverStory);
               NewStoryModule.getInstance().startStory(500075);
               HellDoorControl.getInstance().needPlayStory = false;
               HellDoorControl.getInstance().needOpenNow = true;
            }
            else if(HellDoorControl.getInstance().needOpenNow)
            {
               m_newMap.updateHellDoor(true);
            }
            else
            {
               m_newMap.updateHellDoor(false);
            }
         }
         AutumnHarvestFruitSend.requestDrigtBottleData();
         GradualOpenModule.getInstance().setPreOpenVisible(false);
      }
      
      public function updateBottle() : void
      {
         if(m_newMap)
         {
            m_newMap.updateBottle();
         }
      }
      
      protected function onOverStory(param1:NewStoryEvent) : void
      {
         HellDoorControl.getInstance().stopShakeMc();
         m_newMap.updateHellDoor(true);
      }
      
      public function updateHellDoor(param1:Boolean) : void
      {
         if(m_newMap)
         {
            m_newMap.updateHellDoor(param1);
         }
      }
      
      public function openToPass(param1:int, param2:int = 0, param3:Boolean = true) : void
      {
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc4_:AdventureData = null;
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("你正在房间中，无法打开新副本！");
            return;
         }
         if(staticCFG.isCommonArea())
         {
            PromptControl.getInstance().autoDestroyText("在当前场景中，无法打开副本！");
            return;
         }
         if(param1 == 207202 && !m_hasShowMsg)
         {
            _loc5_ = new PromptMsgCanCallBack("在恶人团据点使用恐龙卡有机会获得【建筑图纸】","系统提示",3);
            PromptWindowControl.getInstance().prompt(_loc5_);
            m_hasShowMsg = true;
         }
         ADVENTURE_MAP_TYPE = param2;
         if(param1 > 300000 && param1 != 720005 && param1 != 720006)
         {
            ADVENTURE_MAP_TYPE = 2;
            AdventureBattleControl.getInstance().openToPass(param1);
            return;
         }
         if(param1 == 119702)
         {
            ADVENTURE_MAP_TYPE = 1;
            if(AdventureModel.getInstance().forceSetTargetByPassId(param1))
            {
               Global.g_LocalEvents.dispatchEvent(new GameEvent("ADVENTURE_TARGET_CHANGE"));
               RoomControl.getInstance().openHallPanel(1);
            }
            return;
         }
         if(param3)
         {
            _loc4_ = AdventureModel.getInstance().getDataById(param1);
            if(_loc4_ && _loc4_.ilimitBeast == 1)
            {
               ADVENTURE_MAP_TYPE = 6;
            }
            else
            {
               ADVENTURE_MAP_TYPE = 0;
            }
            this.openPanel();
         }
         if(AdventureModel.getInstance().forceSetTargetByPassId(param1))
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADVENTURE_TARGET_CHANGE"));
            RoomControl.getInstance().openHallPanel(1);
         }
         else
         {
            trace("远航副本" + param1 + "的id和passId对不上");
         }
      }
      
      public function showMask(param1:Boolean) : void
      {
         m_showMask = param1;
         if(this.m_newMap)
         {
            this.m_newMap.resetMask();
         }
         HellMapControl.getInstance().showMask(param1);
      }
      
      public function getAdventureListFromRoom() : void
      {
         if(!m_hasGetAdventureList)
         {
            m_hasGetAdventureList = true;
            Send.getAdventureList();
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            Send.getAdventureList();
            m_hasGetAdventureList = true;
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(m_isComplete == false)
         {
            return;
         }
         if(m_newMap.isPopUp)
         {
            m_newMap.hide();
            Global.g_NetEvents.removeEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
         }
      }
      
      override public function openOrClosePanel() : void
      {
         if(!MissionModule.getInstance().getFunctionOpen(1))
         {
            MissionModule.getInstance().showFunctionHint(1);
            if(RoomControl.getInstance().passRoomList)
            {
               RoomControl.getInstance().passRoomList.hide();
            }
            return;
         }
         super.openOrClosePanel();
         AdventureMapContorl.showBg = true;
         if(m_isComplete == false)
         {
            ADVENTURE_MAP_TYPE = 0;
            openPanel();
            return;
         }
         if(m_newMap.isPopUp)
         {
            closePanel();
         }
         else
         {
            ADVENTURE_MAP_TYPE = 0;
            openPanel();
         }
      }
      
      public function resetGuide() : void
      {
         if(this.m_newMap && this.m_newMap.isPopUp)
         {
            this.m_newMap.resetGuide();
         }
      }
      
      public function checkActivityOpen(param1:int, param2:int = 0, param3:Array = null) : Boolean
      {
         if(!param3)
         {
            param3 = AdventureModel.getInstance().getTimelist(param1);
         }
         var _loc4_:int = int(DateManage.getInstance().getCheckedNowTime().hoursUTC);
         var _loc5_:int = int(DateManage.getInstance().getCheckedNowTime().minutesUTC);
         if(!param3 || param3.length == 0)
         {
            if(param2 == 1)
            {
               return false;
            }
            return true;
         }
         for each(var _loc6_:Array in param3)
         {
            if(_loc6_)
            {
               if(!(_loc6_[4] == 1 && !DateManage.getInstance().isHoliday))
               {
                  if((_loc4_ > _loc6_[0] || _loc4_ == _loc6_[0] && _loc5_ >= _loc6_[1]) && (_loc4_ < _loc6_[2] || _loc4_ == _loc6_[2] && _loc5_ < _loc6_[3]))
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function checkActivityDateOpen(param1:int, param2:Array = null) : Boolean
      {
         var _loc6_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Array = null;
         _loc4_ = NaN;
         _loc6_ = NaN;
         if(!param2)
         {
            param2 = AdventureModel.getInstance().getDatelist(param1);
         }
         if(param2 == null)
         {
            return true;
         }
         if(!param2.length)
         {
            return true;
         }
         var _loc3_:Number = Number(DateManage.getInstance().getCheckedNowTime().time);
         if(param2[0].length == 1 && param2[1].length == 3)
         {
            _dateArr = param2[1];
            _loc6_ = Number(DateManage.getInstance().getTimeByStr(_dateArr[0] + "/" + _dateArr[1] + "/" + _dateArr[2] + " 23:10:0"));
            if(_loc6_ > _loc3_)
            {
               return true;
            }
         }
         else if(param2[0].length == 3 && param2[1].length == 1)
         {
            _dateArr = param2[0];
            _loc4_ = Number(DateManage.getInstance().getTimeByStr(_dateArr[0] + "/" + _dateArr[1] + "/" + _dateArr[2] + " 0:0:0"));
            if(_loc4_ <= _loc3_)
            {
               return true;
            }
         }
         else
         {
            _dateArr = param2[0];
            _loc5_ = param2[1];
            _loc4_ = Number(DateManage.getInstance().getTimeByStr(_dateArr[0] + "/" + _dateArr[1] + "/" + _dateArr[2] + " 0:0:0"));
            _loc6_ = Number(DateManage.getInstance().getTimeByStr(_loc5_[0] + "/" + _loc5_[1] + "/" + _loc5_[2] + " 23:10:0"));
            if(_loc4_ <= _loc3_ && _loc6_ > _loc3_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getActivityTimeDesc(param1:int) : String
      {
         var _loc4_:Array = null;
         var _loc3_:Array = AdventureModel.getInstance().getTimelist(param1);
         var _loc5_:String = "";
         var _loc2_:Date = DateManage.getInstance().getCheckedTime();
         for each(_loc4_ in _loc3_)
         {
            if(!(int(_loc4_[4]) == 1 && !DateManage.getInstance().isHoliday))
            {
               _loc5_ = _loc5_ + _loc4_[0] + ":" + (_loc4_[1] > 9 ? _loc4_[1] : "0" + _loc4_[1]) + "-" + _loc4_[2] + ":" + (_loc4_[3] > 9 ? _loc4_[3] : "0" + _loc4_[3]);
               _loc5_ = _loc5_ + "  ";
            }
         }
         return _loc5_;
      }
      
      public function getActivityTimeDescByGroupId(param1:int) : String
      {
         var _loc4_:String = null;
         var _loc3_:AdventureGroup = AdventureModel.getInstance().getGroupById(param1);
         if(!_loc3_)
         {
            return "";
         }
         for each(var _loc2_:AdventureData in _loc3_.getList())
         {
            _loc4_ = getActivityTimeDesc(_loc2_.id);
            if(_loc4_.length > 0)
            {
               if(_loc2_.iTimeLimitType == 1)
               {
                  return "开启时间：\n" + _loc4_.replace(/" "/,"\n");
               }
               return "双倍时间：\n" + _loc4_.replace(/" "/,"\n");
            }
         }
         return "";
      }
      
      public function checkActivityOpenByGroupId(param1:int) : Boolean
      {
         var _loc3_:AdventureGroup = AdventureModel.getInstance().getGroupById(param1);
         if(!_loc3_)
         {
            return false;
         }
         for each(var _loc2_:AdventureData in _loc3_.getList())
         {
            if(checkActivityOpen(_loc2_.id,_loc2_.iTimeLimitType))
            {
               return true;
            }
         }
         return false;
      }
      
      public function openToOneGroup(param1:AdventureGroup, param2:int = -1, param3:int = 0) : void
      {
         var _loc5_:PromptMsgCanCallBack = null;
         if(!param1 || !param1.enabled)
         {
            if(!param1 || !param1.getList() || param1.getList().length == 0)
            {
               _loc5_ = new PromptMsgCanCallBack("该区域暂未开启冒险。","提示信息");
               _loc5_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc5_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请先通关上一个图点的副本");
            }
            return;
         }
         if(param2 != -1)
         {
            ADVENTURE_MAP_TYPE = param2;
         }
         AdventureModel.getInstance().setGroupId(param1.groupId);
         var _loc4_:AdventureData = AdventureModel.getInstance().getAdventureDataByGroupId(param1.groupId);
         if(_loc4_ && _loc4_.commonArea > 0)
         {
            MapSwitchControl.getInstance().enterCommonArea(_loc4_.commonArea);
         }
         else
         {
            RoomControl.getInstance().openHallPanel(1);
         }
      }
      
      public function get isRequestMatch() : Boolean
      {
         return m_isRequestMatch;
      }
      
      public function set isRequestMatch(param1:Boolean) : void
      {
         m_isRequestMatch = param1;
         Global.g_LocalEvents.dispatchEvent(new GameEvent("ADVENTURE_MATCH_BATTLE"));
      }
      
      public function checkIsWorldTreasure(param1:int) : Boolean
      {
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc2_:AdventureData = null;
         _loc4_ = Global.g_ResourcesManager.getResXMLObject("propRandomAdventure");
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
         if(_loc3_)
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_ && !(_loc5_ is String))
               {
                  _loc2_ = AdventureModel.getInstance().getDataById(int(_loc5_["AdventureId"]));
                  if(_loc2_ && _loc2_.groupId == _loc3_.groupId)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
   }
}

