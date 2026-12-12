package data.Adventure
{
   import Loading.LoadingConf;
   import cfg.Global;
   import common.common_define;
   import data.GameData;
   import data.passData.LimitGroupData;
   import data.passData.PassData;
   import utils.StringUtil;
   
   public class AdventureModel
   {
      
      private static var g_instance:AdventureModel;
      
      public static const EVALUATE_MAP:Array = ["","E","D","C","B","A","S","SS"];
      
      private var m_mapPointList:Array;
      
      private var m_mapPointList1:Array;
      
      private var m_mapPointList2:Array;
      
      private var m_groupList:Array;
      
      private var m_dataList:Array;
      
      private var m_clearList:Array;
      
      private var m_goldInfoList:Array;
      
      private var m_beastMapPonitList:Array;
      
      public var m_protectRewardList:Array;
      
      private var m_teamList:Array = [];
      
      private var m_curTarget:AdventureData;
      
      private var m_curGroup:AdventureGroup;
      
      public function AdventureModel()
      {
         super();
         this.initData();
      }
      
      public static function getInstance() : AdventureModel
      {
         if(!g_instance)
         {
            g_instance = new AdventureModel();
         }
         return g_instance;
      }
      
      public function get adventureList() : Array
      {
         return this.m_groupList;
      }
      
      public function getGroupById(param1:int) : AdventureGroup
      {
         return this.m_groupList[param1];
      }
      
      public function get clearList() : Array
      {
         return this.m_clearList;
      }
      
      public function getTeamListByType(param1:int) : Array
      {
         return this.m_teamList[param1];
      }
      
      public function get goldInfo() : Array
      {
         return this.m_goldInfoList;
      }
      
      public function getEvaluateById(param1:int) : int
      {
         if(Boolean(this.m_clearList))
         {
            return this.m_clearList[param1];
         }
         return 0;
      }
      
      public function getGoldInfoById(param1:int) : int
      {
         if(Boolean(this.m_goldInfoList[param1]))
         {
            return this.m_goldInfoList[param1];
         }
         return 0;
      }
      
      private function initData() : void
      {
         this.m_clearList = [];
         this.initAdventureData();
         this.initMapPointData();
         this.initBeastMapPointData();
      }
      
      public function getAdventureDataByGroupId(param1:int) : AdventureData
      {
         var _loc2_:AdventureData = null;
         for each(_loc2_ in this.m_dataList)
         {
            if(_loc2_.groupId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function addStaticHunterData(param1:AdventureData) : void
      {
         this.m_dataList[param1.id] = param1;
      }
      
      private function initAdventureData() : void
      {
         var _loc4_:XML = null;
         var _loc5_:AdventureData = null;
         var _loc6_:AdventureGroup = null;
         this.m_dataList = [];
         this.m_groupList = [];
         var _loc1_:int = 0;
         while(_loc1_ < 7)
         {
            this.m_teamList[_loc1_] = [];
            _loc1_++;
         }
         var _loc2_:XML = Global.g_ResourcesManager.getResXML("propAdventure");
         var _loc3_:XMLList = _loc2_..item;
         for each(_loc4_ in _loc3_)
         {
            if(!(!LoadingConf.g_insideVer && int(_loc4_.@Overdue) == 1))
            {
               _loc5_ = new AdventureData();
               _loc5_.readData(_loc4_);
               this.m_dataList[_loc5_.id] = _loc5_;
               _loc6_ = this.m_groupList[_loc5_.groupId];
               if(!_loc6_)
               {
                  _loc6_ = new AdventureGroup();
                  _loc6_.readData(_loc4_);
                  this.m_groupList[_loc5_.groupId] = _loc6_;
               }
               _loc6_.pushData(_loc5_);
               if(_loc5_.checkAddTeamList())
               {
                  this.m_teamList[0].push(_loc5_);
                  this.m_teamList[_loc5_.teamType].push(_loc5_);
               }
            }
         }
      }
      
      public function checkFilterSpecialPass(param1:int) : void
      {
         var _loc2_:AdventureData = this.getDataById(param1);
         if(Boolean(_loc2_) && _loc2_.teamType > 0)
         {
            this.m_teamList[_loc2_.teamType] = this.filterSpecialPassList(this.m_teamList[_loc2_.teamType],_loc2_);
            this.m_teamList[0] = this.filterSpecialPassList(this.m_teamList[0],_loc2_);
         }
      }
      
      private function filterSpecialPassList(param1:Array, param2:AdventureData) : Array
      {
         var _loc4_:AdventureData = null;
         var _loc3_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            if(param2.id != _loc4_.id && param2.groupId == 0)
            {
               if(!(param2.groupId == _loc4_.groupId && int(param2.id / 10000) == int(_loc4_.id / 10000)))
               {
                  _loc3_.push(_loc4_);
               }
            }
            else
            {
               _loc3_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      private function initMapPointData() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:AdventureMapPointData = null;
         this.m_goldInfoList = [];
         this.m_mapPointList = [];
         this.m_mapPointList1 = [];
         this.m_mapPointList2 = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAdventureMapPoint");
         for each(_loc2_ in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["showOutside"]);
               if(_loc3_ != 0)
               {
                  _loc4_ = new AdventureMapPointData();
                  _loc4_.id = _loc2_["PointId"];
                  _loc4_.name = _loc2_["PointName"];
                  _loc4_.levelDesc = _loc2_["PointLevel"];
                  _loc4_.buttonRes = _loc2_["PointBmp"];
                  _loc4_.groupId = _loc2_["PointGroup"];
                  _loc4_.positionX = _loc2_["PointX"];
                  _loc4_.positionY = _loc2_["PointY"];
                  _loc4_.hasGold = _loc2_["hasGold"];
                  _loc4_.buttonType = _loc2_["buttonType"];
                  _loc4_.page = _loc2_["page"];
                  if(Boolean(_loc2_["linePosition"]))
                  {
                     _loc4_.linePosition = StringUtil.extractStringToIntArray(_loc2_["linePosition"]);
                  }
                  if(_loc4_.hasGold == 1)
                  {
                     this.setGroupHasGold(_loc4_.groupId);
                  }
                  if(_loc4_.buttonType != 0)
                  {
                     this.setGroupButtonType(_loc4_.groupId,_loc4_.buttonType);
                  }
                  this.m_mapPointList[_loc4_.id] = _loc4_;
                  if(_loc4_.page == 1)
                  {
                     this.m_mapPointList1[_loc4_.id] = _loc4_;
                  }
                  else
                  {
                     this.m_mapPointList2[_loc4_.id] = _loc4_;
                  }
               }
            }
         }
      }
      
      private function initBeastMapPointData() : void
      {
         var _loc2_:Object = null;
         var _loc3_:AdventureMapPointData = null;
         this.m_beastMapPonitList = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("BeastMapPoint");
         for each(_loc2_ in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new AdventureMapPointData();
               _loc3_.id = _loc2_["PointId"];
               _loc3_.groupId = _loc2_["PointGroup"];
               this.m_beastMapPonitList[_loc3_.id] = _loc3_;
            }
         }
      }
      
      public function getBeastMapPointList() : Array
      {
         return this.m_beastMapPonitList;
      }
      
      public function checkBeastPointStatus(param1:int) : int
      {
         var _loc2_:AdventureMapPointData = this.m_beastMapPonitList[param1];
         if(!_loc2_)
         {
            return 4;
         }
         var _loc3_:AdventureGroup = this.m_groupList[_loc2_.groupId];
         if(!_loc3_)
         {
            return 4;
         }
         if(_loc3_.allPass)
         {
            return 1;
         }
         if(_loc3_.enabled)
         {
            if(_loc3_.nonePass)
            {
               return 5;
            }
            return 2;
         }
         var _loc4_:AdventureMapPointData = this.m_beastMapPonitList[param1 - 1];
         if(!_loc4_)
         {
            return 4;
         }
         _loc3_ = this.m_groupList[_loc4_.groupId];
         if(!_loc3_)
         {
            return 4;
         }
         if(_loc3_.enabled)
         {
            return 3;
         }
         return 4;
      }
      
      private function setGroupHasGold(param1:int) : void
      {
         var _loc3_:AdventureData = null;
         var _loc2_:AdventureGroup = this.m_groupList[param1];
         if(!_loc2_)
         {
            return;
         }
         for each(_loc3_ in _loc2_.getList())
         {
            _loc3_.goldStatus = -1;
         }
      }
      
      private function setGroupButtonType(param1:int, param2:int) : void
      {
         var _loc3_:AdventureGroup = this.m_groupList[param1];
         if(Boolean(_loc3_))
         {
            _loc3_.buttonType = param2;
         }
      }
      
      public function checkIsBeastWorldCommonArea() : Boolean
      {
         var _loc1_:AdventureData = null;
         for each(_loc1_ in this.m_dataList)
         {
            if(Boolean(_loc1_))
            {
               if(_loc1_.commonArea == GameData.me.mapID && _loc1_.ilimitBeast == 1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function checkIsRebirthCommonArea() : Boolean
      {
         var _loc1_:AdventureData = null;
         for each(_loc1_ in this.m_dataList)
         {
            if(Boolean(_loc1_))
            {
               if(_loc1_.commonArea == GameData.me.mapID && _loc1_.ilimitZhuan == 1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function testForOpenAll() : void
      {
         var _loc1_:AdventureData = null;
         for each(_loc1_ in this.m_dataList)
         {
            _loc1_.goldStatus = 0;
         }
         this.resetClearData();
      }
      
      public function getMapPointList() : Array
      {
         return this.m_mapPointList;
      }
      
      public function getMapPointList1() : Array
      {
         return this.m_mapPointList1;
      }
      
      public function getMapPointList2() : Array
      {
         return this.m_mapPointList2;
      }
      
      public function checkPointStatus(param1:int) : int
      {
         var _loc2_:AdventureMapPointData = this.m_mapPointList[param1];
         if(!_loc2_)
         {
            return 4;
         }
         var _loc3_:AdventureGroup = this.m_groupList[_loc2_.groupId];
         if(!_loc3_)
         {
            return 4;
         }
         if(_loc3_.allPass)
         {
            return 1;
         }
         if(_loc3_.enabled)
         {
            if(_loc3_.nonePass)
            {
               return 5;
            }
            return 2;
         }
         var _loc4_:AdventureMapPointData = this.m_mapPointList[param1 - 1];
         if(!_loc4_)
         {
            return 4;
         }
         _loc3_ = this.m_groupList[_loc4_.groupId];
         if(!_loc3_)
         {
            return 4;
         }
         if(_loc3_.enabled)
         {
            return 3;
         }
         return 4;
      }
      
      public function getLimitCount(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:LimitGroupData = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = AdventureModel.getInstance().getDataById(param1).countList;
         var _loc3_:PassData = GameData.g_passKeyBox.getValue(param1) as PassData;
         if(Boolean(_loc3_) && _loc3_.limitGroup > 0)
         {
            _loc7_ = GameData.g_limitGroupBox.getValue(_loc3_.limitGroup) as LimitGroupData;
            _loc8_ = 0;
            while(_loc8_ < _loc7_.passIdArr.length)
            {
               _loc9_ = int(_loc7_.passIdArr[_loc8_]);
               _loc4_ += GameData.g_comPassList.getPassComCount(_loc9_);
               _loc8_++;
            }
            if(GameData.me.vipStatus == common_define.VIPS_OPEN || GameData.me.vipStatus == common_define.VIPS_ONE_DAY)
            {
               _loc6_ = _loc7_.maxCnt + _loc7_.gpExtra;
            }
            else
            {
               _loc6_ = _loc7_.maxCnt;
            }
            if(GameData.holiday)
            {
               _loc6_ += _loc7_.holidayExtra;
            }
         }
         else
         {
            _loc4_ = GameData.g_comPassList.getPassComCount(param1);
            if(GameData.me.vipStatus == common_define.VIPS_OPEN || GameData.me.vipStatus == common_define.VIPS_ONE_DAY)
            {
               _loc6_ = _loc2_[0] + _loc2_[1];
            }
            else
            {
               _loc6_ = int(_loc2_[0]);
            }
            if(GameData.holiday)
            {
               if(_loc2_.length > 2)
               {
                  _loc6_ += _loc2_[2];
               }
            }
         }
         return _loc6_;
      }
      
      public function getLeaveEnterTime(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:LimitGroupData = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = AdventureModel.getInstance().getDataById(param1).countList;
         var _loc3_:PassData = GameData.g_passKeyBox.getValue(param1) as PassData;
         if(Boolean(_loc3_) && _loc3_.limitGroup > 0)
         {
            _loc7_ = GameData.g_limitGroupBox.getValue(_loc3_.limitGroup) as LimitGroupData;
            _loc8_ = 0;
            while(_loc8_ < _loc7_.passIdArr.length)
            {
               _loc9_ = int(_loc7_.passIdArr[_loc8_]);
               _loc4_ += GameData.g_comPassList.getPassComCount(_loc9_);
               _loc8_++;
            }
            if(GameData.me.vipStatus == common_define.VIPS_OPEN || GameData.me.vipStatus == common_define.VIPS_ONE_DAY)
            {
               _loc6_ = _loc7_.maxCnt + _loc7_.gpExtra;
            }
            else
            {
               _loc6_ = _loc7_.maxCnt;
            }
            if(GameData.holiday)
            {
               _loc6_ += _loc7_.holidayExtra;
            }
            _loc5_ = _loc6_ - _loc4_;
         }
         else
         {
            _loc4_ = GameData.g_comPassList.getPassComCount(param1);
            if(GameData.me.vipStatus == common_define.VIPS_OPEN || GameData.me.vipStatus == common_define.VIPS_ONE_DAY)
            {
               _loc6_ = _loc2_[0] + _loc2_[1];
            }
            else
            {
               _loc6_ = int(_loc2_[0]);
            }
            if(GameData.holiday)
            {
               _loc6_ += _loc7_.holidayExtra;
            }
            _loc5_ = _loc6_ - _loc4_;
         }
         return _loc5_;
      }
      
      public function getDataById(param1:int) : AdventureData
      {
         return this.m_dataList[param1];
      }
      
      public function checkAdventureOpenStatus(param1:int) : Boolean
      {
         var _loc2_:AdventureData = this.m_dataList[param1];
         if(Boolean(_loc2_))
         {
            return _loc2_.clearStatus;
         }
         return false;
      }
      
      public function changeDataLimitTime(param1:int, param2:Array) : void
      {
         var _loc3_:AdventureData = this.m_dataList[param1];
         if(Boolean(_loc3_))
         {
            _loc3_.timeList = _loc3_.timeList.concat(param2);
         }
      }
      
      public function getTimelist(param1:int) : Array
      {
         var _loc2_:AdventureData = this.m_dataList[param1];
         if(Boolean(_loc2_))
         {
            return _loc2_.timeList;
         }
         return null;
      }
      
      public function getDatelist(param1:int) : Array
      {
         var _loc2_:AdventureData = this.m_dataList[param1];
         if(Boolean(_loc2_))
         {
            return _loc2_.dateList;
         }
         return null;
      }
      
      public function get curGroup() : AdventureGroup
      {
         return this.m_curGroup;
      }
      
      public function get curTarget() : AdventureData
      {
         return this.m_curTarget;
      }
      
      public function setGroupId(param1:int) : void
      {
         this.m_curGroup = this.m_groupList[param1];
         this.m_curTarget = null;
      }
      
      public function setTargetId(param1:int) : void
      {
         var _loc2_:AdventureData = null;
         for each(_loc2_ in this.m_curGroup.getList())
         {
            if(_loc2_.id == param1)
            {
               this.m_curTarget = _loc2_;
               return;
            }
         }
      }
      
      public function forceSetTargetId(param1:int) : void
      {
         var _loc2_:AdventureGroup = null;
         var _loc3_:AdventureData = null;
         for each(_loc2_ in this.m_groupList)
         {
            for each(_loc3_ in _loc2_.getList())
            {
               if(_loc3_.id == param1)
               {
                  this.m_curTarget = _loc3_;
                  this.m_curGroup = _loc2_;
                  return;
               }
            }
         }
         this.m_curTarget = this.m_dataList[param1];
         this.m_curGroup = this.m_groupList[this.m_curTarget.groupId];
      }
      
      public function forceSetTargetByPassId(param1:int) : Boolean
      {
         var _loc2_:AdventureGroup = null;
         var _loc3_:AdventureData = null;
         for each(_loc2_ in this.m_groupList)
         {
            for each(_loc3_ in _loc2_.getList())
            {
               if(param1 == 106092 || param1 == 107041)
               {
                  if(_loc3_.id == param1)
                  {
                     this.m_curTarget = _loc3_;
                     this.m_curGroup = _loc2_;
                     return true;
                  }
               }
               else if(_loc3_.passId == param1)
               {
                  this.m_curTarget = _loc3_;
                  this.m_curGroup = _loc2_;
                  return true;
               }
            }
         }
         return false;
      }
      
      public function clearNewAdventure() : Boolean
      {
         if(!this.m_curTarget || this.m_curTarget.clearStatus)
         {
            return false;
         }
         this.m_clearList[this.m_curTarget.id] = 1;
         this.initEvaluateData();
         this.resetClearData();
         return true;
      }
      
      public function initEvaluateData() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:AdventureData = null;
         for(_loc1_ in this.m_clearList)
         {
            _loc2_ = int(_loc1_);
            _loc3_ = this.m_dataList[_loc2_];
            if(Boolean(_loc3_))
            {
               _loc3_.evaluate = this.m_clearList[_loc1_];
            }
         }
      }
      
      public function initGoldInfo() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:AdventureData = null;
         for(_loc1_ in this.m_goldInfoList)
         {
            _loc2_ = int(_loc1_);
            _loc3_ = this.m_dataList[_loc2_];
            if(Boolean(_loc3_))
            {
               _loc3_.goldStatus = this.m_goldInfoList[_loc1_];
            }
         }
      }
      
      public function resetClearData() : void
      {
         var _loc1_:AdventureGroup = null;
         for each(_loc1_ in this.m_groupList)
         {
            _loc1_.resetState();
         }
      }
      
      public function getProtectRewardById(param1:int) : int
      {
         return this.m_protectRewardList[param1];
      }
   }
}

