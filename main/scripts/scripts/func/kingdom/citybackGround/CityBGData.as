package func.kingdom.citybackGround
{
   import flash.utils.ByteArray;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   
   public class CityBGData
   {
      
      private static var m_instance:CityBGData;
      
      public var m_StoneNum:int = 100;
      
      public var drawingCount:int;
      
      public var usedrawingCount:int;
      
      public var cityHammanArr:Array;
      
      public var cityHammanNumArr:Array;
      
      public var cityHammanStateArr:Array;
      
      public function CityBGData()
      {
         super();
      }
      
      public static function get instance() : CityBGData
      {
         if(m_instance == null)
         {
            m_instance = new CityBGData();
         }
         return m_instance;
      }
      
      public function readData(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         usedrawingCount = ByteArrayUtilsForRead.readInt(param1);
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         cityHammanArr = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            cityHammanArr[_loc5_] = _loc4_;
            _loc3_++;
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         cityHammanNumArr = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readShort(param1));
            cityHammanNumArr[_loc5_] = _loc4_;
            _loc3_++;
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         cityHammanStateArr = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readShort(param1));
            cityHammanStateArr[_loc5_] = _loc4_;
            _loc3_++;
         }
      }
      
      public function getHammanNumByIndex(param1:int) : int
      {
         if(cityHammanNumArr == null)
         {
            return 0;
         }
         return cityHammanNumArr[param1];
      }
      
      public function getHammanTimeByIndex(param1:int) : int
      {
         if(cityHammanArr == null)
         {
            return 0;
         }
         return cityHammanArr[param1];
      }
      
      public function getHammanLeftTimeByIndex(param1:int) : int
      {
         var _loc4_:int = getHammanTimeByIndex(param1);
         var _loc3_:Date = DateManage.getInstance().getTime();
         var _loc5_:int = _loc3_.getTime() / 1000;
         return int(_loc4_ - _loc5_);
      }
      
      public function getRealHammanNum(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc4_:int = getHammanNumByIndex(param1);
         var _loc3_:int = getHammanLeftTimeByIndex(param1);
         if(_loc3_ > 0)
         {
            _loc2_ = Math.ceil(_loc3_ / 5);
         }
         return _loc4_ - _loc2_;
      }
      
      public function getMaxNum(param1:int) : int
      {
         if(cityHammanNumArr == null)
         {
            return 0;
         }
         return getAllNeedHammand(param1) - cityHammanNumArr[param1];
      }
      
      public function getAllNeedHammand(param1:int) : int
      {
         switch(param1 - 1)
         {
            case 0:
               return 12;
            case 1:
               return 18;
            case 2:
               return 30;
            default:
               return 0;
         }
      }
      
      public function getRewardState(param1:int) : int
      {
         if(cityHammanStateArr == null)
         {
            return 0;
         }
         return cityHammanStateArr[param1];
      }
      
      public function getRewardIdByIndex(param1:int) : int
      {
         switch(param1 - 1)
         {
            case 0:
               return 400004;
            case 1:
               return 400005;
            case 2:
               return 400006;
            case 3:
               return 400007;
            case 4:
               return 400008;
            case 5:
               return 400009;
            default:
               return 0;
         }
      }
      
      public function getRewardIndexById(param1:int) : int
      {
         switch(param1 - 400004)
         {
            case 0:
               return 1;
            case 1:
               return 2;
            case 2:
               return 3;
            case 3:
               return 4;
            case 4:
               return 5;
            case 5:
               return 6;
            default:
               return 0;
         }
      }
      
      public function getRewardNum() : int
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 1;
         while(_loc6_ < 4)
         {
            _loc5_ = _loc6_ * 2;
            _loc2_ = CityBGData.instance.getRewardState(_loc5_ - 1);
            _loc7_ = CityBGData.instance.getRewardState(_loc5_);
            _loc3_ = CityBGData.instance.getAllNeedHammand(_loc6_);
            _loc1_ = CityBGData.instance.getRealHammanNum(_loc6_);
            if(_loc1_ >= _loc3_ / 2)
            {
               if(_loc2_ == 1)
               {
                  _loc4_++;
               }
            }
            if(_loc1_ >= _loc3_)
            {
               if(_loc7_ == 1)
               {
                  _loc4_++;
               }
            }
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

