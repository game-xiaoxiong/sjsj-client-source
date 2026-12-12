package control.room
{
   import cfg.staticCFG;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.PlayerData;
   import flash.utils.Dictionary;
   import newFunc.guojiaActivity.GuojiaActivityControl;
   import ui.login.RandomName;
   import ui.prompt.PromptControl;
   import ui.room.PK2.PK2ChannelCompete;
   import ui.room.RoomData;
   import ui.room.RoomItem;
   import utils.DateManage;
   import utils.HashMap;
   
   public class RoomStateData
   {
      
      public static const ADVENTURE_ROOM:int = 1;
      
      public static const COMPETE_ROOM:int = 3;
      
      public static const FIGHTING_ROOM:int = 4;
      
      public static const SPEED_COMPETE_ROOM:int = 5;
      
      public static const HUNTER_SOUL_ROOM:int = 6;
      
      public static const PREPARE_FIGHT_ROOM:int = 7;
      
      public static const PK2_ROOM:int = 8;
      
      public static const PK3_ROOM:int = 9;
      
      public static const PKINVITE_ROOM:int = 10;
      
      public static const PKALL_ROOM:int = 11;
      
      public static const ARENA_ROOM_LIST:int = 12;
      
      public static const JIAN_ZHONG_ROOM:int = 13;
      
      public static const ADVENTURE_STORY:int = 1;
      
      public static const ADVENTURE_RISK:int = 2;
      
      public static const COMPETE_1V1:int = 3;
      
      public static const FIGHTING_TYPE:int = 4;
      
      public static const SPEED_COMPETE:int = 5;
      
      public static const HUNTER_SOUL:int = 6;
      
      public static const PREPARE_FIGHT:int = 7;
      
      public static const COMPETE_PK2:int = 8;
      
      public static const COMPETE_PK3:int = 9;
      
      public static const COMPETE_PKINVITE:int = 10;
      
      public static const COMPETE_PKALL:int = 11;
      
      public static const COMPETE_WHEEL_100:int = 44;
      
      public static const COMPETE_WHEEL_50:int = 45;
      
      public static const COMPETE_WHEEL_PRELIMINARY:int = 46;
      
      public static const COMPETE_WHEEL_GROUP:int = 47;
      
      public static const COMPETE_WHEEL_FINALS:int = 48;
      
      public static const COMPETE_WHEEL_INVITE:int = 49;
      
      public static const COMPETE_BEAST_RACE:int = 52;
      
      public static const FAIR_COMPETE_RACE:int = 53;
      
      public static const FAIR_COMPETE_INVITE:int = 54;
      
      public static const JIAN_ZHONG:int = 13;
      
      public static const SIT_CLOSE:int = 1;
      
      public static const SIT_OPEN:int = 2;
      
      public static const SIT_LOCK:int = 3;
      
      private var m_panelType:int;
      
      private var m_roomType:int;
      
      private var m_isInRoom:Boolean;
      
      private var m_roomData:RoomData;
      
      private var m_playerHash:HashMap;
      
      private var m_myState:int;
      
      private var m_roomSitCount:int;
      
      private var m_roomSitState:Vector.<RoomSeatState>;
      
      private var m_isBattleStart:Boolean;
      
      private var m_isRoomOpen:Boolean;
      
      private var m_roomListArr:Array;
      
      private var m_isStartMatch:Boolean;
      
      private var m_isHideAll:Boolean;
      
      private var m_firstIndex:int;
      
      private var m_clockRequestStopMatch:Boolean;
      
      private var m_nowIsInRoom:Boolean;
      
      private var m_isInTime:Boolean;
      
      private var m_specialPassInfo:Array = [];
      
      private var m_tempRoomType:int;
      
      private var m_audiencePosDic:Dictionary = new Dictionary();
      
      private var m_isAudience:Boolean = false;
      
      private var m_audienceArr:Array = [];
      
      private var m_randomName:RandomName;
      
      private var m_randomArr:Array = [];
      
      private var m_lvType:int;
      
      public function RoomStateData()
      {
         super();
         m_playerHash = new HashMap();
         this.m_roomListArr = [];
         m_roomData = new RoomData(0,0,"",0);
         this.seatCount = 3;
      }
      
      public function set tempRoomType(param1:int) : void
      {
         m_tempRoomType = param1;
      }
      
      public function get tempRoomType() : int
      {
         return m_tempRoomType;
      }
      
      public function get isAudience() : Boolean
      {
         return m_isAudience;
      }
      
      public function get audienceArr() : Array
      {
         return m_audienceArr;
      }
      
      public function get lvType() : int
      {
         return m_lvType;
      }
      
      public function set lvType(param1:int) : void
      {
         m_lvType = param1;
      }
      
      public function set seatCount(param1:int) : void
      {
         var _loc2_:int = 0;
         this.m_roomSitCount = param1;
         m_roomSitState = new Vector.<RoomSeatState>();
         _loc2_ = 0;
         while(_loc2_ < this.m_roomSitCount)
         {
            m_roomSitState.push(new RoomSeatState());
            _loc2_++;
         }
      }
      
      public function set isInRoom(param1:Boolean) : void
      {
         this.m_isInRoom = param1;
         this.nowIsInRoom = param1;
         if(!param1)
         {
            this.isStartMatch = false;
            this.clearPlayer();
            this.m_myState = 0;
         }
      }
      
      public function get isInRoom() : Boolean
      {
         return this.m_isInRoom;
      }
      
      public function set nowIsInRoom(param1:Boolean) : void
      {
         this.m_nowIsInRoom = param1;
         if(param1)
         {
            GuojiaActivityControl.getInstance().close();
         }
      }
      
      public function get nowIsInRoom() : Boolean
      {
         return this.m_nowIsInRoom;
      }
      
      public function get panelPosition() : int
      {
         if(m_roomType >= 23 && m_roomType <= 28)
         {
            return 1;
         }
         return 0;
      }
      
      public function set panelType(param1:int) : void
      {
         this.m_panelType = param1;
         trace("this.m_panelType = " + this.m_panelType);
         if(this.m_panelType == 8)
         {
            staticCFG.isPK2Compete = true;
         }
         else
         {
            staticCFG.isPK2Compete = false;
         }
         if(this.m_panelType == 9)
         {
            staticCFG.isPK3Compete = true;
         }
         else
         {
            staticCFG.isPK3Compete = false;
         }
         if(this.m_panelType == 10 || this.m_panelType == 12)
         {
            staticCFG.isPKInviteCompete = true;
         }
         else
         {
            staticCFG.isPKInviteCompete = false;
         }
      }
      
      public function get panelType() : int
      {
         return this.m_panelType;
      }
      
      public function set roomType(param1:int) : void
      {
         this.m_roomType = param1;
         var _loc2_:int = RoomControl.getInstance().checkRoomType(param1);
         if(_loc2_ == 1)
         {
            setUnLockSeat(1);
         }
         else if(_loc2_ == 2)
         {
            setUnLockSeat(3);
         }
         else if(_loc2_ == 5)
         {
            setUnLockSeat(3);
         }
         else if(_loc2_ == 6)
         {
            setUnLockSeat(3);
         }
         else if(_loc2_ == 7)
         {
            setUnLockSeat(3);
         }
         else if(_loc2_ == 3)
         {
            setUnLockSeat(1);
         }
         else if(_loc2_ == 8)
         {
            setUnLockSeat(2);
         }
         else if(_loc2_ == 9)
         {
            setUnLockSeat(3);
         }
         else if(_loc2_ == 10)
         {
            setUnLockSeat(2);
         }
         if(_loc2_ == 2 || _loc2_ == 1)
         {
            this.panelType = 1;
         }
         else if(_loc2_ == 3)
         {
            this.panelType = 3;
         }
         else if(_loc2_ == 8)
         {
            this.panelType = 8;
         }
         else if(_loc2_ == 9)
         {
            this.panelType = 9;
         }
         else if(_loc2_ == 10)
         {
            this.panelType = 10;
         }
         else if(_loc2_ == 4)
         {
            this.panelType = 4;
         }
         else if(_loc2_ == 5)
         {
            this.panelType = 5;
         }
         else if(_loc2_ == 6)
         {
            this.panelType = 6;
         }
         else if(_loc2_ == 7)
         {
            this.panelType = 7;
         }
         else if(_loc2_ == 13)
         {
            setUnLockSeat(3);
            this.panelType = 13;
         }
      }
      
      private function setUnLockSeat(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 > this.m_roomSitCount)
         {
            throw new Error("不锁住的位置比位置总数还多！");
         }
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            this.m_roomSitState[_loc2_].isLock = false;
            if(!this.m_isInRoom)
            {
               this.m_roomSitState[_loc2_].isOpen = true;
            }
            _loc2_++;
         }
         _loc2_ = param1;
         while(_loc2_ < this.m_roomSitCount)
         {
            this.m_roomSitState[_loc2_].isLock = true;
            this.m_roomSitState[_loc2_].isOpen = false;
            _loc2_++;
         }
      }
      
      public function get roomType() : int
      {
         if(m_specialPassInfo[m_roomType])
         {
            return m_specialPassInfo[m_roomType];
         }
         return this.m_roomType;
      }
      
      public function receiveSpecialPassInfo(param1:int, param2:int) : void
      {
         m_specialPassInfo[param1] = param2;
         AdventureModel.getInstance().checkFilterSpecialPass(param2);
      }
      
      public function getSpecialPassId(param1:int) : int
      {
         if(m_specialPassInfo[param1])
         {
            return m_specialPassInfo[param1];
         }
         return param1;
      }
      
      public function get isRoomOwner() : Boolean
      {
         if(this.m_myState == 2)
         {
            return true;
         }
         return false;
      }
      
      public function get isReady() : Boolean
      {
         if(this.m_myState == 1)
         {
            return true;
         }
         return false;
      }
      
      public function checkRoomPlaerRewardCount() : Boolean
      {
         for each(var _loc1_:RoomPlayerItemData in m_playerHash.content)
         {
            if(_loc1_ && _loc1_.playerData.id != GameData.me.id)
            {
               if(_loc1_.playerData.advRewardCount > 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getOwnerPlayerItemData() : RoomPlayerItemData
      {
         for each(var _loc1_:RoomPlayerItemData in m_playerHash.content)
         {
            if(_loc1_ && _loc1_.state == 2)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function getRoomPlayerByIndex(param1:int) : RoomPlayerItemData
      {
         return this.m_playerHash.getValue(param1) as RoomPlayerItemData;
      }
      
      public function changeSitState(param1:int, param2:int) : void
      {
         if(param1 > this.m_roomSitCount)
         {
            throw new Error("房间信息要改变不存在的位置的状态");
         }
         if(param2 == 0)
         {
            this.m_roomSitState[param1 - 1].isOpen = true;
         }
         else
         {
            this.m_roomSitState[param1 - 1].isOpen = false;
         }
      }
      
      public function getRoomPlayerById(param1:int) : RoomPlayerItemData
      {
         var _loc2_:RoomPlayerItemData = null;
         var _loc3_:Array = this.m_playerHash.values();
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_.playerData.id == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in m_audienceArr)
         {
            if(_loc2_.playerData.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function checkOtherPlayerIndex(param1:int) : int
      {
         var _loc3_:RoomPlayerItemData = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 1;
         while(_loc4_ <= this.m_roomSitCount)
         {
            _loc3_ = this.m_playerHash.getValue(_loc4_);
            if(_loc3_)
            {
               if(_loc3_.playerData.id == param1)
               {
                  return _loc2_ + 1;
               }
               if(_loc3_.playerData.id != GameData.g_id)
               {
                  _loc2_++;
               }
            }
            _loc4_++;
         }
         return 0;
      }
      
      public function get isInBattle() : Boolean
      {
         if(staticCFG.currentFightArea == 0)
         {
            return false;
         }
         return true;
      }
      
      public function set isInBattle(param1:Boolean) : void
      {
         m_isBattleStart = param1;
      }
      
      public function setRoomData(param1:int, param2:int, param3:String, param4:int = 1) : void
      {
         m_roomData = new RoomData(param1,param2,param3,param4);
         this.roomType = param2;
      }
      
      public function get roomData() : RoomData
      {
         return this.m_roomData;
      }
      
      public function set isStartMatch(param1:Boolean) : void
      {
         this.m_isStartMatch = param1;
         if(!param1)
         {
            clockRequestStopMatch = false;
         }
      }
      
      public function get isStartMatch() : Boolean
      {
         return this.m_isStartMatch;
      }
      
      public function get state() : int
      {
         return this.m_myState;
      }
      
      public function set isRoomOpen(param1:Boolean) : void
      {
         this.m_isRoomOpen = param1;
         if(!this.m_isRoomOpen)
         {
            this.roomType = 0;
         }
      }
      
      public function get isRoomOpen() : Boolean
      {
         return this.m_isRoomOpen;
      }
      
      public function getRoomList(param1:int, param2:Array) : void
      {
         if(this.roomType == param1)
         {
            switch(RoomControl.getInstance().checkCurrentType() - 3)
            {
               case 5:
                  if(panelPosition != 1)
                  {
                     param2 = param2.concat(getRandomRoomList(param1));
                  }
            }
            this.m_roomListArr = param2;
            this.m_firstIndex = 0;
         }
         else
         {
            PromptControl.getInstance().debugText("收到的房间列表的房间编号与实际的不一样！");
         }
      }
      
      public function get roomListArr() : Array
      {
         return this.m_roomListArr;
      }
      
      public function getPlayerArr() : Array
      {
         return this.m_playerHash.values();
      }
      
      public function movePlayerById(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:RoomPlayerItemData = null;
         switch(param3)
         {
            case 0:
               if(this.getRoomPlayerByIndex(param2))
               {
                  throw new Error("要换过去的位置上已经有人了！");
               }
               _loc4_ = this.getRoomPlayerById(param1);
               this.removePlayer(param1);
               movePlayer(_loc4_.playerData,param2,_loc4_.state,param3);
               this.m_roomSitState[param2 - 1].isOpen = true;
               break;
            case 1:
               if(m_audiencePosDic[param2] != null && m_audiencePosDic[param2] == true)
               {
                  throw new Error("要换过去的观众席上已经有人了！");
               }
               _loc4_ = this.getRoomPlayerById(param1);
               this.removePlayer(param1);
               movePlayer(_loc4_.playerData,param2,0,param3);
         }
      }
      
      public function checkCharacter() : int
      {
         if(isRoomOwner)
         {
            return 0;
         }
         if(m_isAudience)
         {
            return 2;
         }
         return 1;
      }
      
      public function movePlayer(param1:PlayerData, param2:int, param3:int = -1, param4:int = 0) : void
      {
         var _loc5_:RoomPlayerItemData = null;
         var _loc6_:RoomPlayerItemData = null;
         if(m_audienceArr.length >= RoomControl.getInstance().getMaxAudienceNum() && param4 == 1)
         {
            PromptControl.getInstance().autoDestroyText("座无虚席");
            return;
         }
         if(param1)
         {
            param1.siteType = param4;
            RoomControl.getInstance().addToRoomTempPlayer(param1);
         }
         switch(param4)
         {
            case 0:
               _loc6_ = this.m_playerHash.getValue(param2);
               if(_loc6_)
               {
                  throw new Error("要移动过去的位置上已经有人了！");
               }
               _loc5_ = new RoomPlayerItemData();
               _loc5_.playerData = param1;
               _loc5_.playerData.siteType = param4;
               _loc5_.seat = param2;
               if(param3 != -1)
               {
                  _loc5_.state = param3;
                  if(param1.id == GameData.g_id)
                  {
                     this.m_myState = param3;
                     m_isAudience = false;
                  }
               }
               this.m_playerHash.put(param2,_loc5_);
               this.m_roomSitState[param2 - 1].isOpen = true;
               break;
            case 1:
               _loc5_ = new RoomPlayerItemData();
               _loc5_.playerData = param1;
               _loc5_.playerData.siteType = param4;
               _loc5_.seat = param2;
               m_audiencePosDic[param2] = true;
               if(param3 != -1)
               {
                  _loc5_.state = param3;
                  if(param1.id == GameData.g_id)
                  {
                     this.m_myState = param3;
                     m_isAudience = true;
                  }
               }
               this.m_audienceArr.push(_loc5_);
               GameData.g_audienceList.addPlayer(_loc5_.playerData.id,_loc5_.playerData);
               if(param1.id == GameData.me.id)
               {
                  m_isAudience = true;
               }
         }
      }
      
      public function getFirstEnableAudiencePos() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= RoomControl.getInstance().getMaxAudienceNum())
         {
            if(m_audiencePosDic[_loc1_] == null || m_audiencePosDic[_loc1_] == false)
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return -1;
      }
      
      public function removePlayer(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RoomPlayerItemData = this.getRoomPlayerById(param1);
         if(_loc2_ && _loc2_.playerData.siteType == 0)
         {
            this.m_playerHash.remove(_loc2_.seat);
         }
         else if(_loc2_ && _loc2_.playerData.siteType == 1)
         {
            _loc3_ = m_audienceArr.indexOf(_loc2_);
            m_audiencePosDic[_loc2_.seat] = false;
            this.m_audienceArr.splice(_loc3_,1);
            GameData.g_audienceList.removePlayer(param1);
         }
      }
      
      public function changeOwner(param1:int) : void
      {
         var _loc2_:RoomPlayerItemData = this.getRoomPlayerById(param1);
         if(_loc2_)
         {
            _loc2_.state = 2;
         }
         else
         {
            PromptControl.getInstance().debugText("没找到房主");
         }
         if(param1 == GameData.g_id)
         {
            this.m_myState = 2;
         }
      }
      
      public function clearPlayer() : void
      {
         this.m_playerHash.clear();
         this.m_audienceArr = [];
         for(var _loc1_ in m_audiencePosDic)
         {
            delete m_audiencePosDic[_loc1_];
         }
         GameData.g_audienceList.clearPlayer();
      }
      
      public function get isHideAll() : Boolean
      {
         return this.m_isHideAll;
      }
      
      public function set isHideAll(param1:Boolean) : void
      {
         this.m_isHideAll = param1;
      }
      
      public function set firstIndex(param1:int) : void
      {
         this.m_firstIndex = param1;
      }
      
      public function get firstIndex() : int
      {
         return this.m_firstIndex;
      }
      
      public function get isAllReady() : Boolean
      {
         var _loc1_:RoomPlayerItemData = null;
         var _loc2_:Array = this.m_playerHash.values();
         for each(_loc1_ in _loc2_)
         {
            if(_loc1_.state == 0)
            {
               return false;
            }
         }
         return true;
      }
      
      public function get playerCount() : int
      {
         return this.m_playerHash.size();
      }
      
      public function getRoomSeatState(param1:int) : RoomSeatState
      {
         return this.m_roomSitState[param1 - 1];
      }
      
      public function changePlayerState(param1:int, param2:int) : void
      {
         var _loc3_:RoomPlayerItemData = this.getRoomPlayerById(param1);
         if(_loc3_)
         {
            _loc3_.state = param2;
         }
         if(param1 == GameData.g_id)
         {
            this.m_myState = param2;
         }
      }
      
      public function clearRoomListArr() : void
      {
         this.m_roomListArr = [];
      }
      
      public function set clockRequestStopMatch(param1:Boolean) : void
      {
         this.m_clockRequestStopMatch = param1;
      }
      
      public function get clockRequestStopMatch() : Boolean
      {
         return this.m_clockRequestStopMatch;
      }
      
      public function get isInTime() : Boolean
      {
         return m_isInTime;
      }
      
      public function set isInTime(param1:Boolean) : void
      {
         this.m_isInTime = param1;
      }
      
      private function getName() : String
      {
         if(!m_randomName)
         {
            m_randomName = new RandomName();
         }
         if(Math.random() < 0.5)
         {
            return m_randomName.genMaleName();
         }
         return m_randomName.genFemaleName();
      }
      
      private function getRandomItem(param1:int) : RoomItem
      {
         var _loc2_:String = getName() + "的队伍";
         return new RoomItem(param1,_loc2_,false,2,2,-1,0);
      }
      
      private function getRandomRoomList(param1:int) : Array
      {
         var _loc3_:Array = null;
         var _loc2_:int = 8;
         if(PK2ChannelCompete.checkIsOpen())
         {
            if(PK2ChannelCompete.checkIsPk2Compete())
            {
               _loc2_ = 8;
            }
            else
            {
               _loc2_ = 1;
            }
         }
         else if(PK2ChannelCompete.checkIsPk2Compete())
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = 8;
         }
         var _loc4_:Array = m_randomArr[param1];
         if(!_loc4_)
         {
            _loc4_ = [];
            m_randomArr[param1] = _loc4_;
         }
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         if(int(_loc4_[0]) + 600 < _loc5_ || _loc4_[1] && (_loc4_[1] as Array).length != _loc2_)
         {
            _loc4_[0] = _loc5_;
            _loc3_ = [];
            while(_loc2_-- > 0)
            {
               _loc3_.push(getRandomItem(param1));
            }
            _loc4_[1] = _loc3_;
         }
         return _loc4_[1];
      }
   }
}

