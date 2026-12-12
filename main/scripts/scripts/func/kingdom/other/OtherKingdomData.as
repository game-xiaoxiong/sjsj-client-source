package func.kingdom.other
{
   import cfg.Global;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.kingdom.backGround.KingdomBackGroundData;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import newFunc.animalCamp.AnimalCampDataControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class OtherKingdomData
   {
      
      public static const SAKURA_BG:int = 400001;
      
      public static const RAIN_BG:int = 400002;
      
      public static const HALLOWEEN_BG:int = 400003;
      
      public static var g_bubbleArr:Array = [];
      
      private var m_objBackGroundInfo:Object;
      
      private var m_kingdomStatus:int = -1;
      
      private var m_buildingArr:Array;
      
      private var m_playerData:PlayerData;
      
      private var m_resArr:Array = [];
      
      private var m_backGroundArr:Array;
      
      private var m_bgIdArr:Array;
      
      private var m_curBg:int;
      
      private var m_curFloor:int;
      
      private var m_curWall:int;
      
      public function OtherKingdomData(param1:PlayerData)
      {
         super();
         this.m_playerData = param1;
         m_objBackGroundInfo = Global.g_ResourcesManager.getResXMLObject("KingdomChooseBackground");
         initBuildingArr();
         initBackGroundArr();
      }
      
      public static function receiveFoodBuildingData(param1:ByteArray, param2:AbsBuildingData) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc3_:Array = [];
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readShort(param1));
            _loc5_ = [];
            _loc5_[0] = ByteArrayUtilsForRead.readInt(param1);
            _loc5_[1] = ByteArrayUtilsForRead.readInt(param1);
            _loc3_[_loc6_] = _loc5_;
         }
         param2.receiveInfo(_loc3_);
      }
      
      public static function receiveBuildingStatus(param1:ByteArray, param2:AbsBuildingData) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         param2.receiveStatus(_loc3_);
      }
      
      private function getBackGroundTypeById(param1:int) : int
      {
         switch(param1 - 400001)
         {
            case 0:
               return 1;
            case 1:
               return 2;
            case 2:
               return 3;
            default:
               return 0;
         }
      }
      
      public function initBackGroundArr() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         m_backGroundArr = [];
         for each(var _loc2_:Object in m_objBackGroundInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.type);
               _loc1_ = m_backGroundArr[_loc3_];
               if(_loc1_ == null)
               {
                  _loc1_ = [];
                  m_backGroundArr[_loc3_] = _loc1_;
               }
               _loc1_.push(new KingdomBackGroundData(int(_loc2_.backgroudId),_loc3_,String(_loc2_.effectName)));
            }
         }
         m_bgIdArr = [];
         for each(var _loc5_:Array in m_backGroundArr)
         {
            for each(var _loc4_:KingdomBackGroundData in _loc5_)
            {
               m_bgIdArr[_loc4_.id] = _loc4_;
            }
         }
      }
      
      public function set kingdomStatus(param1:int) : void
      {
         this.m_kingdomStatus = param1;
      }
      
      public function get kingdomStatus() : int
      {
         return m_kingdomStatus;
      }
      
      public function getResById(param1:int) : int
      {
         if(this.m_playerData.id == GameData.g_id)
         {
            return int(m_resArr[param1]) - int(g_bubbleArr[param1]);
         }
         return m_resArr[param1];
      }
      
      public function getRealResById(param1:int) : int
      {
         return m_resArr[param1];
      }
      
      public function setResById(param1:int, param2:int) : void
      {
         m_resArr[param1] = param2;
      }
      
      public function setResData(param1:Array) : void
      {
         this.m_resArr = param1;
      }
      
      private function initBuildingArr() : void
      {
         if(!m_buildingArr)
         {
            m_buildingArr = [];
            for each(var _loc1_:int in KingdomDataControl.BUILDING_DATA_ARR)
            {
               m_buildingArr[_loc1_] = KingdomDataControl.createBuildingData(_loc1_);
            }
         }
      }
      
      public function getBuildingData(param1:int) : AbsBuildingData
      {
         if(!(this.m_buildingArr[param1] as AbsBuildingData))
         {
            m_buildingArr[param1] = KingdomDataControl.createBuildingData(param1);
         }
         return this.m_buildingArr[param1] as AbsBuildingData;
      }
      
      public function setBuildingLevel(param1:int, param2:int) : void
      {
         var _loc3_:AbsBuildingData = this.m_buildingArr[param1];
         if(_loc3_)
         {
            _loc3_.level = param2;
         }
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         this.m_playerData = param1;
      }
      
      public function get playerData() : PlayerData
      {
         return this.m_playerData;
      }
      
      public function receiveResData(param1:ByteArray) : void
      {
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1,2);
         this.setResData(_loc2_);
      }
      
      public function receiveBuildingData(param1:ByteArray, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:AbsBuildingData = null;
         var _loc4_:Array = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:String = "";
         while(_loc5_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readShort(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readShort(param1));
            _loc6_ = this.getBuildingData(_loc3_);
            if(_loc6_ != null)
            {
               _loc6_.level = _loc7_;
               _loc6_.buildingId = _loc3_;
               if(KingdomDataControl.getBuildingName(_loc3_))
               {
                  _loc8_ = _loc8_ + KingdomDataControl.getBuildingName(_loc3_) + ":Lv." + _loc7_ + ",";
               }
               switch(_loc3_)
               {
                  case 2:
                  case 3:
                  case 101:
                     receiveFoodBuildingData(param1,_loc6_);
                     break;
                  case 102:
                     receiveBuildingStatus(param1,_loc6_);
                     break;
                  case 103:
                  case 104:
                     AnimalCampDataControl.getInstance().receiveBeastPondData(_loc3_,param1,param2);
               }
            }
         }
         if(param2 == GameData.me.id)
         {
            _loc4_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "buildingLvl":_loc8_
            });
            ReportLogUtils.send(_loc4_,"kingdomBuildLvl");
         }
      }
      
      public function receiveBackGroundData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         while(_loc4_-- > 0)
         {
            _loc7_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc9_[_loc7_] = _loc8_;
         }
         this.m_curBg = _loc2_;
         this.m_curFloor = _loc3_;
         this.m_curWall = _loc5_;
         for each(var _loc10_:Array in m_backGroundArr)
         {
            for each(var _loc6_:KingdomBackGroundData in _loc10_)
            {
               switch(_loc6_.BGtype)
               {
                  case 0:
                     _loc6_.receiveData(_loc2_,_loc9_[_loc6_.id]);
                     break;
                  case 1:
                     _loc6_.receiveData(m_curFloor,_loc9_[_loc6_.id]);
                     break;
                  case 2:
                     _loc6_.receiveData(m_curWall,_loc9_[_loc6_.id]);
               }
            }
         }
      }
      
      public function get currentBg() : String
      {
         if(m_bgIdArr[m_curBg] && (m_bgIdArr[m_curBg] as KingdomBackGroundData).isEnabled)
         {
            return m_bgIdArr[m_curBg].effectName;
         }
         return "";
      }
      
      public function get currentFloorBg() : String
      {
         if(m_bgIdArr[m_curFloor] && (m_bgIdArr[m_curFloor] as KingdomBackGroundData).isEnabled)
         {
            return m_bgIdArr[m_curFloor].effectName;
         }
         return "";
      }
      
      public function get currentWallBg() : String
      {
         if(m_bgIdArr[m_curWall] && (m_bgIdArr[m_curWall] as KingdomBackGroundData).isEnabled)
         {
            return m_bgIdArr[m_curWall].effectName;
         }
         return "";
      }
      
      public function get currentBgType() : String
      {
         return this.currentBg;
      }
      
      public function getBgDataByIndex(param1:int, param2:int) : KingdomBackGroundData
      {
         var _loc3_:Array = this.m_backGroundArr[param1];
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_[param2];
      }
      
      public function getNumByType(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = m_backGroundArr[param1];
         if(_loc2_ == null)
         {
            return 0;
         }
         return _loc2_.length;
      }
   }
}

