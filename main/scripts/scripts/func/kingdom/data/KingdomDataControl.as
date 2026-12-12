package func.kingdom.data
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.data.level.AbsLevelData;
   import func.kingdom.other.OtherKingdomData;
   
   public class KingdomDataControl
   {
      
      public static const RES_STONE:int = 33;
      
      public static const RES_FOOD:int = 34;
      
      public static const RES_BARRACKSTONE:int = 36;
      
      public static const RES_DONATE:int = 30049;
      
      public static const RES_UNCOOKED:int = 30047;
      
      public static const RES_COOKED:int = 30048;
      
      public static const SOUL1:int = 30076;
      
      public static const SOUL2:int = 30077;
      
      public static const SOUL3:int = 30078;
      
      public static const SOUL4:int = 30079;
      
      public static const ITEM_BOSS:int = 1;
      
      public static const BOSS_START:int = 1;
      
      public static const BOSS_ZHANGBAO:int = 1;
      
      public static const BOSS_CAOPI:int = 2;
      
      public static const BOSS_GUANFENG:int = 3;
      
      public static const BOSS_MENGHUO:int = 4;
      
      public static const BOSS_YUJI:int = 5;
      
      public static const BOSS_LEIBAOBAO:int = 6;
      
      public static const BOSS_END:int = 6;
      
      public static const ITEM_BUILDING:int = 2;
      
      public static const BUILDING_START:int = 1;
      
      public static const BUILDING_HOME:int = 1;
      
      public static const BUILDING_STONE:int = 2;
      
      public static const BUILDING_FOOD:int = 3;
      
      public static const BUILDING_STORAGE:int = 4;
      
      public static const BUILDING_CAMP:int = 5;
      
      public static const BUILDING_WALL:int = 6;
      
      public static const BUILDING_TOWER:int = 7;
      
      public static const BUILDING_TALENT:int = 8;
      
      public static const BUILDING_NATION:int = 9;
      
      public static const BUILDING_REST:int = 10;
      
      public static const BUILDING_END:int = 10;
      
      public static const BUILDING_MOONCAKE:int = 101;
      
      public static const BUILDING_TIANGOU:int = 102;
      
      public static const BEAST_POND1:int = 103;
      
      public static const BEAST_POND2:int = 104;
      
      private static var nationLimitLevel:Array;
      
      private static var m_recoverList:Array;
      
      public static var m_ifAllRecover:Boolean = false;
      
      private static var g_instance:KingdomDataControl;
      
      public static const BUILDING_DATA_ARR:Array = [1,2,3,4,5,6,7,8,9,10,101,103,104];
      
      public static const BUILDING_ARR:Array = [1,2,3,4,5,6,7,8,9,10];
      
      public static const REMOVED_BUILDING_ARR:Array = [];
      
      public static const BUILDING_POS_ARR:Array = [null,{
         "x":203,
         "y":75
      },{
         "x":248,
         "y":157
      },{
         "x":141,
         "y":221
      },{
         "x":262.1,
         "y":270.05
      },[null,{
         "x":554.5,
         "y":12.5
      },{
         "x":658.55,
         "y":-38.5
      },{
         "x":775.1,
         "y":23
      }],{
         "x":0,
         "y":0
      },{
         "x":770,
         "y":211
      },{
         "x":635.5,
         "y":61.3
      },{
         "x":354.45,
         "y":-10.4
      },{
         "x":128.1,
         "y":138.6
      }];
      
      public static const BOSS_POS_ARR:Array = [null,{
         "x":307,
         "y":55
      },{
         "x":447,
         "y":310.5
      },{
         "x":719,
         "y":423
      },{
         "x":60,
         "y":299
      },{
         "x":357,
         "y":348
      },{
         "x":796,
         "y":135
      }];
      
      public static const NEAR_ARR:Array = [[],[0,1,8,17,0,9,10],[0,2,5,6,7,[0,13,14,12],15,16,11,3,4]];
      
      private var m_levelArr:Array;
      
      private var m_speedUpRes:int;
      
      private var m_farmDataArr:Array;
      
      private var m_buildingFarmDataArr:Array;
      
      public function KingdomDataControl()
      {
         super();
      }
      
      public static function getNationLimitLevel(param1:int, param2:int) : int
      {
         if(nationLimitLevel == null)
         {
            nationLimitLevel = [[0,1,3,5],[1,1,5]];
         }
         return nationLimitLevel[param1 - 1][param2 - 1];
      }
      
      public static function get RECOVERLIST() : Array
      {
         if(!m_recoverList)
         {
            m_recoverList = [];
            m_recoverList[1] = 0;
            m_recoverList[2] = 4;
            m_recoverList[3] = 3;
            m_recoverList[4] = 2;
            m_recoverList[5] = 1;
            m_recoverList[6] = 6;
            m_recoverList[7] = 5;
            m_recoverList[101] = 6;
         }
         return m_recoverList;
      }
      
      public static function getBuildingName(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "主城";
            case 1:
               return "采石场";
            case 2:
               return "产粮坊";
            case 3:
               return "仓库";
            case 4:
               return "兵营";
            case 5:
               return "城墙";
            case 6:
               return "防御塔";
            default:
               return "";
         }
      }
      
      public static function get kingdom_status() : int
      {
         var _loc1_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         return _loc1_.kingdomStatus;
      }
      
      public static function set kingdom_status(param1:int) : void
      {
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         _loc2_.kingdomStatus = param1;
      }
      
      public static function getInstance() : KingdomDataControl
      {
         if(!g_instance)
         {
            g_instance = new KingdomDataControl();
         }
         return g_instance;
      }
      
      public static function createBuildingData(param1:int) : AbsBuildingData
      {
         var _loc2_:int = KingdomModule.getInstance().getSubType(param1);
         param1 = KingdomModule.getInstance().getClassType(param1);
         switch(param1)
         {
            case 4:
               return new StorageBuildingData();
            case 1:
               return new HomeBuildingData();
            case 5:
               return new CampBuildingData(_loc2_);
            case 6:
               return new WallBuildingData();
            case 7:
               return new TowerBuildingData();
            case 2:
               return new StoneBuildingData();
            case 3:
               return new FoodBuildingData();
            case 101:
               return new MoonCakeBuildingData();
            case 102:
               return new TiangouBuildingData();
            case 8:
               return new GodCampBuildingData();
            default:
               return new AbsBuildingData();
         }
      }
      
      public function get speedUpRes() : int
      {
         m_speedUpRes = DataBackpackControl.getInstance().getCountBySubType(12161);
         return m_speedUpRes;
      }
      
      public function set speedUpRes(param1:int) : void
      {
         m_speedUpRes = param1;
      }
      
      public function getStorageByLevel(param1:int) : int
      {
         if(!m_levelArr)
         {
            this.initLevelArr();
         }
         if(m_levelArr[4] && m_levelArr[4][param1])
         {
            return (m_levelArr[4][param1] as AbsLevelData).param1;
         }
         return 0;
      }
      
      public function getSeedCount(param1:int, param2:int) : int
      {
         if(!m_levelArr)
         {
            this.initLevelArr();
         }
         if(m_levelArr[param1] && m_levelArr[param1][param2])
         {
            return (m_levelArr[param1][param2] as AbsLevelData).param1;
         }
         return 0;
      }
      
      public function getBuildingLevel(param1:int) : int
      {
         var _loc2_:AbsBuildingData = this.getBuildingData(param1);
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return 0;
      }
      
      public function getSeedArray(param1:int) : Array
      {
         var _loc5_:Array = [];
         var _loc4_:int = this.getBuildingLevel(param1);
         var _loc3_:Vector.<FarmData> = this.getFarmDataListByBuilding(param1);
         for each(var _loc2_:FarmData in _loc3_)
         {
            if(_loc2_.level <= _loc4_)
            {
               _loc5_.push(_loc2_);
            }
         }
         return _loc5_;
      }
      
      public function getCostDescribe(param1:int) : String
      {
         var _loc2_:int = this.getBuildingLevel(param1);
         var _loc3_:AbsLevelData = this.getLevelDataByBuildingAndLevel(param1,_loc2_);
         if(_loc3_)
         {
            return _loc3_.costDesc;
         }
         return "";
      }
      
      public function addBubbleCount(param1:int, param2:int) : void
      {
         OtherKingdomData.g_bubbleArr[param1] = int(OtherKingdomData.g_bubbleArr[param1]) + param2;
         KingdomModule.getInstance().update();
      }
      
      public function receiveResData(param1:Array) : void
      {
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         _loc2_.setResData(param1);
      }
      
      public function getResNumByType(param1:int) : int
      {
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         return _loc2_.getResById(param1);
      }
      
      public function getRealResNumByType(param1:int) : int
      {
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         return _loc2_.getRealResById(param1);
      }
      
      public function getBuildingData(param1:int) : AbsBuildingData
      {
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         return _loc2_.getBuildingData(param1);
      }
      
      public function getBuildingData_type_pid(param1:int, param2:int) : AbsBuildingData
      {
         var _loc3_:OtherKingdomData = PlayerKingdomControl.getInstance().getOrCreateData(param2);
         if(_loc3_)
         {
            return _loc3_.getBuildingData(param1);
         }
         return null;
      }
      
      public function isFarmEnabled(param1:int, param2:int) : Boolean
      {
         var _loc3_:AbsBuildingData = this.getBuildingData(param1);
         if(_loc3_ && _loc3_.seedHole >= param2)
         {
            return true;
         }
         return false;
      }
      
      private function initLevelArr() : void
      {
         var _loc2_:Object = null;
         var _loc3_:AbsLevelData = null;
         if(!m_levelArr)
         {
            m_levelArr = [];
            _loc2_ = Global.g_ResourcesManager.getResXMLObject("propUnifyBuilding");
            for each(var _loc1_:Object in _loc2_)
            {
               if(!(_loc1_ is String))
               {
                  _loc3_ = new AbsLevelData(_loc1_);
                  if(!m_levelArr[_loc3_.building])
                  {
                     m_levelArr[_loc3_.building] = [];
                  }
                  m_levelArr[_loc3_.building][_loc3_.level] = _loc3_;
               }
            }
         }
      }
      
      private function getLevelDataByBuildingAndLevel(param1:int, param2:int) : AbsLevelData
      {
         if(m_levelArr[param1] && m_levelArr[param1][param2])
         {
            return m_levelArr[param1][param2] as AbsLevelData;
         }
         return null;
      }
      
      public function getLevelUpCostByBuildingAndLevel(param1:int, param2:int) : Array
      {
         if(!m_levelArr)
         {
            this.initLevelArr();
         }
         if(m_levelArr[param1] && m_levelArr[param1][param2])
         {
            return (m_levelArr[param1][param2] as AbsLevelData).costArr;
         }
         return null;
      }
      
      public function getLevelUpCostEggtime(param1:int, param2:int) : int
      {
         if(!m_levelArr)
         {
            this.initLevelArr();
         }
         if(m_levelArr[param1] && m_levelArr[param1][param2])
         {
            return (m_levelArr[param1][param2] as AbsLevelData).eggTime;
         }
         return null;
      }
      
      public function checkCanLevelUp(param1:int) : int
      {
         var _loc5_:AbsBuildingData = null;
         if(param1 == 8 || KingdomModule.getInstance().getClassType(param1) == 5)
         {
            return 5;
         }
         var _loc6_:int = KingdomModule.getInstance().getClassType(param1);
         var _loc2_:AbsBuildingData = this.getBuildingData(param1);
         var _loc7_:Boolean = this.checkIsMaxLevel(param1);
         if(_loc7_)
         {
            return 4;
         }
         if(_loc6_ != 1 && _loc6_ != 102 && _loc6_ != 101)
         {
            _loc5_ = this.getBuildingData(1);
            if(_loc2_.level >= _loc5_.level)
            {
               return 1;
            }
         }
         var _loc4_:Array = getLevelUpCostByBuildingAndLevel(param1,_loc2_.level);
         var _loc3_:int = this.checkCostEnough(_loc4_);
         if(_loc3_ != 0)
         {
            return _loc3_;
         }
         if(_loc2_ as CampBuildingData)
         {
            if((_loc2_ as CampBuildingData).trainStatus != 1)
            {
               return 16;
            }
         }
         return 0;
      }
      
      public function getCampBuildingDataArr() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:CampBuildingData = null;
         var _loc2_:Array = [];
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc1_ = KingdomModule.getInstance().getBuildingId(5,_loc3_);
            _loc4_ = KingdomDataControl.getInstance().getBuildingData(_loc1_) as CampBuildingData;
            _loc2_.push(_loc4_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function checkIsMaxLevel(param1:int) : Boolean
      {
         var _loc2_:AbsBuildingData = this.getBuildingData(param1);
         var _loc3_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(param1,_loc2_.level);
         if(!_loc3_ || _loc3_.length == 0)
         {
            return true;
         }
         return false;
      }
      
      public function checkCostEnough(param1:Array) : int
      {
         if(getResNumByType(33) < int(param1[33]))
         {
            return 2;
         }
         if(getResNumByType(34) < int(param1[34]))
         {
            return 3;
         }
         if(getResNumByType(30049) < int(param1[30049]))
         {
            return 6;
         }
         if(getResNumByType(30048) < int(param1[30048]))
         {
            return 7;
         }
         return 0;
      }
      
      private function initFarmDataArr() : void
      {
         var _xmlList:Object;
         var _farmData:FarmData;
         var _xml:Object;
         var _vec:Vector.<FarmData>;
         var compare:*;
         if(!m_farmDataArr)
         {
            m_farmDataArr = [];
            m_buildingFarmDataArr = [];
            _xmlList = Global.g_ResourcesManager.getResXMLObject("propUnifyFarm");
            for each(_xml in _xmlList)
            {
               if(!(_xml is String))
               {
                  _farmData = new FarmData(_xml);
                  m_farmDataArr[_farmData.id] = _farmData;
                  if(!_farmData.isSuper)
                  {
                     if(!m_buildingFarmDataArr[_farmData.buildingId])
                     {
                        m_buildingFarmDataArr[_farmData.buildingId] = new Vector.<FarmData>();
                     }
                     (m_buildingFarmDataArr[_farmData.buildingId] as Vector.<FarmData>).push(_farmData);
                  }
               }
            }
            for each(_vec in this.m_buildingFarmDataArr)
            {
               compare = function(param1:FarmData, param2:FarmData):int
               {
                  if(param1.level > param2.level)
                  {
                     return 1;
                  }
                  return -1;
               };
               _vec.sort(compare);
            }
         }
      }
      
      public function getFarmDataByID(param1:int) : FarmData
      {
         if(!m_farmDataArr)
         {
            initFarmDataArr();
         }
         return m_farmDataArr[param1];
      }
      
      public function getFarmDataListByBuilding(param1:int) : Vector.<FarmData>
      {
         if(!m_buildingFarmDataArr)
         {
            initFarmDataArr();
         }
         return m_buildingFarmDataArr[param1];
      }
      
      public function getFarmDataByBuildingAndIndex(param1:int, param2:int) : FarmData
      {
         var _loc3_:Vector.<FarmData> = undefined;
         if(!m_buildingFarmDataArr)
         {
            initFarmDataArr();
         }
         if(m_buildingFarmDataArr[param1])
         {
            _loc3_ = m_buildingFarmDataArr[param1];
            if(_loc3_.length > param2)
            {
               return _loc3_[param2];
            }
         }
         return null;
      }
      
      public function checkWareWillFull(param1:int) : Boolean
      {
         var _loc4_:int = getRealResNumByType(34);
         var _loc2_:int = getRealResNumByType(33);
         var _loc3_:int = (getBuildingData(4) as StorageBuildingData).currentStorage;
         return _loc4_ + _loc2_ + param1 > _loc3_;
      }
      
      public function getWareEmptyCount() : int
      {
         var _loc3_:int = getRealResNumByType(34);
         var _loc1_:int = getRealResNumByType(33);
         var _loc2_:int = (getBuildingData(4) as StorageBuildingData).currentStorage;
         var _loc4_:int = _loc2_ - _loc3_ - _loc1_;
         return _loc4_ > 0 ? _loc4_ : 0;
      }
   }
}

