package func.chaosDemo
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import func.chaosDemo.data.CDSend;
   import func.chaosDemo.logScroll.logData;
   import func.chaosDemo.rewardScroll.CDData;
   import func.fireWork.FireWorkControl;
   import func.specialReward.SpecialRewardControl;
   import ui.adventure.AdventureMapContorl;
   
   public class ChaosDemoControl
   {
      
      private static var m_instance:ChaosDemoControl;
      
      public var m_cdItemList:Vector.<CDData>;
      
      public var m_logItemList:Vector.<logData>;
      
      private var m_panel:ChaosDemoPanel;
      
      public var m_currentMatchState:int;
      
      private var m_playerSoulMap:Object = {};
      
      private var m_endPanel:CDEndPassPanel;
      
      public var m_chanllengeCount:int;
      
      public var m_totalSelfDmgToday:String;
      
      public var m_totalTeamDmg:String;
      
      public var m_totalSelfDmg:String;
      
      public var m_boss:int;
      
      public var m_teamList:Array = [];
      
      public var m_playerList:Array = [];
      
      public var m_challengRewardList:Array = [];
      
      public var m_logList:Array = [];
      
      public var m_rankList:Array = [];
      
      public var m_resultList:Array;
      
      public var m_resultPlayerInfo:Array;
      
      private var m_rewardPanel:CDChanllengRewardPanel;
      
      private var m_logPanel:CDChanllengLogPanel;
      
      private var m_rankPanel:CDRankPanel;
      
      private var g_rewardArr:Array;
      
      private var g_challengRewardArr:Array;
      
      public function ChaosDemoControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initChallengConfig();
      }
      
      public static function getInstance() : ChaosDemoControl
      {
         if(!m_instance)
         {
            m_instance = new ChaosDemoControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         clearPlayerSoulMap();
         if(!m_panel)
         {
            m_panel = new ChaosDemoPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         CDSend.requestAllData();
         CDSend.requestData();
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
            openPassEndPanel();
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         cacheRoomPlayerSoulMap();
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.g_challengRewardArr.length)
         {
            _loc1_ = this.getChallengRewardById(_loc3_ + 1);
            if(Number(this.m_totalTeamDmg) >= int(_loc1_["Cond"]))
            {
               _loc2_ += 1;
            }
            _loc3_++;
         }
         _loc2_ -= this.m_challengRewardList.length;
         FireWorkControl.getInstance().updateRedPointInEnter(4,_loc2_);
         SpecialRewardControl.getInstance().updateCount(141,_loc2_);
         this.updateRedPointShow(_loc2_);
      }
      
      private function updateRedPointShow(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.updateRedPoint(param1);
         }
      }
      
      public function checkInChaosDemoPanel() : Boolean
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function exitRoom() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         RoomControl.getInstance().stateData.isRoomOpen = false;
      }
      
      public function setMatchState(param1:int) : void
      {
         m_currentMatchState = param1;
         this.update();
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
      
      public function openPassEndPanel() : void
      {
         if(!m_endPanel)
         {
            m_endPanel = new CDEndPassPanel();
         }
         if(!m_endPanel.isPopUp)
         {
            m_endPanel.show();
            m_endPanel.update();
         }
      }
      
      public function formatWanStr(param1:String) : String
      {
         var _loc2_:Number = Number(param1);
         if(isNaN(_loc2_))
         {
            _loc2_ = 0;
         }
         if(_loc2_ < 10000)
         {
            return int(_loc2_).toString();
         }
         var _loc3_:Number = int(_loc2_ / 100) / 100;
         if(_loc3_ == int(_loc3_))
         {
            return int(_loc3_) + "万";
         }
         return _loc3_.toFixed(2) + "万";
      }
      
      public function openChanllengRewardPanel() : void
      {
         if(!m_rewardPanel)
         {
            m_rewardPanel = new CDChanllengRewardPanel();
         }
         if(!m_rewardPanel.isPopUp)
         {
            m_rewardPanel.show();
         }
      }
      
      public function updateChallengRewardPanel() : void
      {
         if(m_rewardPanel)
         {
            m_rewardPanel.update();
         }
      }
      
      public function updateCDItemData() : void
      {
         var _loc1_:CDData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_cdItemList = new Vector.<CDData>();
         var _loc2_:Array = this.g_challengRewardArr;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new CDData();
            _loc1_.Id = _loc3_ + 1;
            _loc1_.Progress = Number(this.m_totalTeamDmg);
            _loc1_.state = 0;
            _loc4_ = 0;
            while(_loc4_ < this.m_challengRewardList.length)
            {
               if(m_challengRewardList[_loc4_] == _loc3_ + 1)
               {
                  _loc1_.state = 1;
               }
               _loc4_++;
            }
            m_cdItemList.push(_loc1_);
            _loc3_++;
         }
         m_cdItemList.sort(sortCDRewardData);
      }
      
      private function sortCDRewardData(param1:CDData, param2:CDData) : Number
      {
         var _loc5_:Object = this.getChallengRewardById(param1.Id);
         var _loc4_:Object = this.getChallengRewardById(param2.Id);
         var _loc3_:Boolean = param1.state == 0 && param1.Progress >= int(_loc5_["Cond"]);
         var _loc6_:Boolean = param2.state == 0 && param2.Progress >= int(_loc4_["Cond"]);
         if(_loc3_ != _loc6_)
         {
            return _loc3_ ? -1 : 1;
         }
         if(param1.state != param2.state)
         {
            return param1.state > param2.state ? 1 : -1;
         }
         return param1.Id - param2.Id;
      }
      
      public function openChanllengLogPanel() : void
      {
         if(!m_logPanel)
         {
            m_logPanel = new CDChanllengLogPanel();
         }
         if(!m_logPanel.isPopUp)
         {
            m_logPanel.show();
         }
         CDSend.requestData();
      }
      
      public function updateChallengLogPanel() : void
      {
         if(m_logPanel)
         {
            m_logPanel.update();
         }
      }
      
      public function updateLogItemData() : void
      {
         var _loc1_:logData = null;
         var _loc3_:int = 0;
         m_logItemList = new Vector.<logData>();
         var _loc2_:Array = this.m_logList;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new logData();
            _loc1_.Id = _loc3_ + 1;
            _loc1_.playerInfoList = _loc2_[_loc3_][1];
            _loc1_.totalDmg = _loc2_[_loc3_][0];
            m_logItemList.push(_loc1_);
            _loc3_++;
         }
      }
      
      public function openRankPanel() : void
      {
         if(!m_rankPanel)
         {
            m_rankPanel = new CDRankPanel();
         }
         if(!m_rankPanel.isPopUp)
         {
            m_rankPanel.show();
         }
         CDSend.requestRankData();
      }
      
      public function updateRankPanel() : void
      {
         if(m_rankPanel)
         {
            m_rankPanel.update();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChaosDemonRank");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRankRewardById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_rewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initChallengConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChaosDemonChallenge");
         g_challengRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_challengRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getChallengRewardById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_challengRewardArr)
         {
            initChallengConfig();
         }
         for each(var _loc2_:Object in g_challengRewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

