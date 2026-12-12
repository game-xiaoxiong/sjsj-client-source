package newFunc.qiHunPass
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.Adventure.AdventureModel;
   import newFunc.qiHunPass.data.QiHunPassSend;
   import ui.adventure.AdventureMapContorl;
   import utils.StringUtil;
   
   public class QiHunPassControl
   {
      
      private static var m_instance:QiHunPassControl;
      
      private var m_panel:QiHunPassPanel;
      
      public var m_gameOwnerSelectId:int;
      
      public var m_selectPassIndex:int = 1;
      
      public var m_selectModelIndex:int = 1;
      
      public var m_currentAdId:int = 0;
      
      private var m_rewardPanel:QiHunPassRewardPanel;
      
      private var m_endPanel:QiHunPassEndPanel;
      
      public var m_chanllengeCount:int;
      
      public var m_teamList:Array = [];
      
      public var m_playerList:Array = [];
      
      public var m_endResult:int;
      
      public var m_resultList:Array;
      
      public var m_chanllengCountToday:int;
      
      public var m_taskRewardList:Array = [];
      
      private var m_findPanel:QiHunPassFindPanel;
      
      public var m_currentMatchState:int;
      
      private var m_playerSoulMap:Object = {};
      
      private var rewardCFGList:Object;
      
      private var taskCFGList:Object;
      
      public function QiHunPassControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
         this.taskCFGList;
      }
      
      public static function getInstance() : QiHunPassControl
      {
         if(!m_instance)
         {
            m_instance = new QiHunPassControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         clearPlayerSoulMap();
         if(!m_panel)
         {
            m_panel = new QiHunPassPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         QiHunPassSend.requestData();
         AdventureMapContorl.getInstance().closePanel();
         if(RoomControl.getInstance().passRoomPanel)
         {
            if(RoomControl.getInstance().passRoomPanel.isPopUp)
            {
               RoomControl.getInstance().passRoomPanel.hide();
            }
         }
         if(m_endPanel && m_endPanel.isPopUp)
         {
            m_endPanel.hide();
            m_endPanel.destroy();
            m_endPanel = null;
            openEndPanel();
         }
      }
      
      public function updatePanel() : void
      {
         var _loc1_:int = 0;
         cacheRoomPlayerSoulMap();
         if(m_panel)
         {
            m_panel.update();
         }
         _loc1_ = getTaskRewardCanGetCount();
      }
      
      public function checkInQiHunPassPanel() : Boolean
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function hideTeamSelectPanel() : void
      {
         if(m_panel)
         {
            m_panel.hideTeamSelectPanel();
         }
      }
      
      public function exitRoom() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         RoomControl.getInstance().stateData.isRoomOpen = false;
      }
      
      public function setSelectPassIndex(param1:int) : void
      {
         m_selectPassIndex = param1;
         this.m_panel.update();
      }
      
      public function openRewardPanel() : void
      {
         if(!m_rewardPanel)
         {
            m_rewardPanel = new QiHunPassRewardPanel();
         }
         if(!m_rewardPanel.isPopUp)
         {
            m_rewardPanel.show();
         }
         QiHunPassSend.requestData();
      }
      
      public function updateRewardPanel() : void
      {
         if(m_rewardPanel)
         {
            m_rewardPanel.update();
         }
      }
      
      public function closeRewardPanel() : void
      {
         if(m_rewardPanel && m_rewardPanel.isPopUp)
         {
            m_rewardPanel.hide();
         }
      }
      
      public function openEndPanel() : void
      {
         hideTeamSelectPanel();
         if(!m_endPanel)
         {
            m_endPanel = new QiHunPassEndPanel();
         }
         if(!m_endPanel.isPopUp)
         {
            m_endPanel.show();
            m_endPanel.update();
         }
      }
      
      public function openFindPanel() : void
      {
         if(!m_findPanel)
         {
            m_findPanel = new QiHunPassFindPanel();
         }
         if(!m_findPanel.isPopUp)
         {
            m_findPanel.show();
         }
         QiHunPassSend.requestTeamListData(0);
      }
      
      public function updateFindPanel() : void
      {
         if(m_findPanel)
         {
            m_findPanel.update();
         }
      }
      
      public function closeFindPanel() : void
      {
         if(m_findPanel)
         {
            m_findPanel.hide();
         }
      }
      
      public function setMatchState(param1:int) : void
      {
         m_currentMatchState = param1;
         this.updatePanel();
      }
      
      private function cacheRoomPlayerSoulMap() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoomPlayerItemData = null;
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(_loc2_);
            if(_loc1_ != null && _loc1_.playerData != null)
            {
               setPlayerSoulIdByUid(_loc1_.playerData.id,_loc1_.playerData.soulID);
            }
            _loc2_++;
         }
      }
      
      public function getPlayerSoulIdByUid(param1:int) : int
      {
         if(m_playerSoulMap.hasOwnProperty(param1))
         {
            return int(m_playerSoulMap[param1]);
         }
         return 0;
      }
      
      public function setPlayerSoulIdByUid(param1:int, param2:int) : void
      {
         if(param1 > 0 && param2 > 0)
         {
            m_playerSoulMap[param1] = param2;
         }
      }
      
      public function clearPlayerSoulMap() : void
      {
         m_playerSoulMap = {};
      }
      
      private function initCFG() : void
      {
         rewardCFGList = Global.g_ResourcesManager.getResXMLObject("propSpiritRuins");
      }
      
      public function getModelReward(param1:int, param2:int) : Object
      {
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         for each(_loc3_ in rewardCFGList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc5_ = int(_loc3_["Type"]);
               _loc4_ = int(_loc3_["Difficulty"]);
               if(_loc5_ == param1 && _loc4_ == param2)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function isQiHunPassId(param1:int) : Boolean
      {
         var _loc2_:Object = null;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["AdId"]) == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getModelIndexByAdId(param1:int) : int
      {
         var _loc2_:Object = null;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["AdId"]) == param1)
            {
               return int(_loc2_["Difficulty"]);
            }
         }
         return 0;
      }
      
      public function getPassTypeByAdId(param1:int) : int
      {
         var _loc2_:Object = null;
         for each(_loc2_ in rewardCFGList)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["AdId"]) == param1)
            {
               return int(_loc2_["Type"]);
            }
         }
         return 0;
      }
      
      public function getPrevModelAdId(param1:int, param2:int) : int
      {
         if(param2 <= 1)
         {
            return 0;
         }
         var _loc3_:Object = this.getModelReward(param1,param2 - 1);
         return _loc3_ ? int(_loc3_["AdId"]) : 0;
      }
      
      public function checkPrevModelPassFinished(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = getPrevModelAdId(param1,param2);
         if(_loc3_ <= 0)
         {
            return false;
         }
         return AdventureModel.getInstance().checkAdventureOpenStatus(_loc3_);
      }
      
      public function getModelRewardArr(param1:int, param2:int) : Array
      {
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Object = this.getModelReward(param1,param2);
         if(!_loc4_)
         {
            return [];
         }
         var _loc8_:Array = StringUtil.extractStringToArrayInArray(_loc4_["Reward"]);
         var _loc5_:Array = StringUtil.extractStringToArrayInArray(_loc4_["RandReward"]);
         var _loc3_:Array = [];
         if(_loc8_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc8_.length)
            {
               _loc7_ = _loc8_[_loc6_] ? _loc8_[_loc6_].concat() : [];
               _loc7_[2] = 1;
               _loc3_.push(_loc7_);
               _loc6_++;
            }
         }
         if(_loc5_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc7_ = _loc5_[_loc6_] ? _loc5_[_loc6_].concat() : [];
               _loc7_[2] = 2;
               _loc3_.push(_loc7_);
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      private function initTaskCFG() : void
      {
         taskCFGList = Global.g_ResourcesManager.getResXMLObject("propSpiritRuinsTask");
      }
      
      public function getTaskCFGArr() : Array
      {
         var _loc2_:Object = null;
         if(!taskCFGList)
         {
            initTaskCFG();
         }
         var _loc1_:Array = [];
         for each(_loc2_ in taskCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_.push(_loc2_);
            }
         }
         _loc1_.sort(compareTaskCFG);
         return _loc1_;
      }
      
      public function hasTaskRewardRedPoint() : Boolean
      {
         return getTaskRewardCanGetCount() > 0;
      }
      
      public function getTaskRewardCanGetCount() : int
      {
         var _loc6_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:Array = getTaskCFGArr();
         var _loc2_:Array = m_taskRewardList;
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc1_.length)
         {
            _loc6_ = _loc1_[_loc7_];
            _loc5_ = 0;
            _loc9_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc8_];
               if(_loc4_ && int(_loc4_[0]) == int(_loc6_["SN"]))
               {
                  _loc5_ = int(_loc4_[1]);
                  _loc9_ = int(_loc4_[2]);
                  break;
               }
               _loc8_++;
            }
            if(_loc9_ == 0 && _loc5_ >= int(_loc6_["Progress"]))
            {
               _loc3_++;
            }
            _loc7_++;
         }
         return _loc3_;
      }
      
      private function compareTaskCFG(param1:Object, param2:Object) : int
      {
         var _loc3_:int = getTaskSortState(param1);
         var _loc6_:int = getTaskSortState(param2);
         var _loc5_:int = int(param1 && param1["SN"] != null ? int(param1["SN"]) : 0);
         var _loc4_:int = int(param2 && param2["SN"] != null ? int(param2["SN"]) : 0);
         if(_loc3_ != _loc6_)
         {
            return _loc3_ - _loc6_;
         }
         return _loc5_ - _loc4_;
      }
      
      private function getTaskSortState(param1:Object) : int
      {
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Array = m_taskRewardList;
         var _loc7_:int = int(param1 && param1["SN"] != null ? int(param1["SN"]) : 0);
         var _loc4_:int = int(param1 && param1["Progress"] != null ? int(param1["Progress"]) : 0);
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc6_];
            if(_loc3_ && int(_loc3_[0]) == _loc7_)
            {
               _loc5_ = int(_loc3_[1]);
               _loc8_ = int(_loc3_[2]);
               break;
            }
            _loc6_++;
         }
         if(_loc8_ == 1)
         {
            return 2;
         }
         if(_loc5_ >= _loc4_)
         {
            return 0;
         }
         return 1;
      }
   }
}

