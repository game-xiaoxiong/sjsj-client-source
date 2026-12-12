package data.tanabata
{
   import cfg.Global;
   import common.common_define;
   import data.ActivityData;
   
   public class TanabataModel
   {
      
      private static var m_instance:TanabataModel;
      
      private static const TANABATA_OPEN_TYPE:int = 2;
      
      private static const TANABATA_COMMON_LIST:Array = [1,1,1,2,2,2,3,3,3,4,4,4,5,5,5,6,6,6,8,8,9,9,10,10];
      
      private static const TANABATA_QIXI_LIST:Array = [1,1,1,2,2,2,3,3,3,4,4,4,5,5,5,6,6,6,7,7,7,7];
      
      private static const TANABATA_QIXI_2014:Array = [1,1,1,1,1,3,3,3,3,3,7,7,7];
      
      private static const TANABATA_COMMON_MAP:Array = [9,10,8,8,8,8,1];
      
      private static const TANABATA_QIXI_MAP:Array = [1,2,3,4,5,6,7];
      
      private static const TANABATA_QIXI_2014_MAP:Array = [1,2,3,4,5,6,7];
      
      private var m_exchangeArr:Array;
      
      public function TanabataModel()
      {
         super();
         this.init();
      }
      
      public static function getInstance() : TanabataModel
      {
         if(!m_instance)
         {
            m_instance = new TanabataModel();
         }
         return m_instance;
      }
      
      public static function getMagpieList() : Array
      {
         switch(TANABATA_OPEN_TYPE)
         {
            case 0:
               return TANABATA_COMMON_LIST;
            case 1:
               return TANABATA_QIXI_LIST;
            case 2:
               return TANABATA_QIXI_2014;
            default:
               return [];
         }
      }
      
      public static function getMagpieType(param1:int) : int
      {
         var _loc2_:Array = null;
         switch(TANABATA_OPEN_TYPE)
         {
            case 0:
               _loc2_ = TANABATA_COMMON_MAP;
               _loc2_[6] = 1 + Math.random() * 6;
               break;
            case 1:
               _loc2_ = TANABATA_QIXI_MAP;
               break;
            case 2:
               _loc2_ = TANABATA_QIXI_2014_MAP;
         }
         return _loc2_[param1 - common_define.BLUE_BIRD];
      }
      
      private function init() : void
      {
         var _loc2_:Object = null;
         var _loc3_:TanabataExchangData = null;
         this.m_exchangeArr = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBirdExchange");
         for each(_loc2_ in _loc1_)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc3_ = new TanabataExchangData();
               _loc3_.readData(_loc2_);
               if(!this.m_exchangeArr[_loc3_.sex])
               {
                  this.m_exchangeArr[_loc3_.sex] = [];
               }
               this.m_exchangeArr[_loc3_.sex].push(_loc3_);
            }
         }
      }
      
      public function checkEnough() : void
      {
         var _loc3_:Array = null;
         var _loc4_:TanabataExchangData = null;
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         for each(_loc3_ in this.m_exchangeArr)
         {
            for each(_loc4_ in _loc3_)
            {
               if(this.checkOneEnough(_loc4_) && ActivityData.g_tananbaSuit[_loc4_.ruleId - 1] != 1)
               {
                  if(_loc2_[_loc4_.ruleId])
                  {
                     ++_loc2_[_loc4_.ruleId];
                  }
                  else
                  {
                     _loc2_[_loc4_.ruleId] = 1;
                  }
                  _loc1_++;
               }
            }
         }
         ActivityData.g_enoughCount = _loc2_;
         Global.g_SpecialRewardControl.updateCount(12,_loc1_);
      }
      
      private function checkOneEnough(param1:TanabataExchangData) : Boolean
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < param1.fromItemList.length)
         {
            _loc3_ = param1.fromItemList[_loc2_];
            _loc4_ = this.getCount(_loc3_[0]);
            _loc5_ = int(_loc3_[1]);
            if(_loc4_ < _loc5_)
            {
               param1.enabled = false;
               return false;
            }
            _loc2_++;
         }
         param1.enabled = true;
         return true;
      }
      
      public function getCount(param1:int) : int
      {
         switch(param1)
         {
            case 30001:
               return ActivityData.g_birdBlue;
            case 30002:
               return ActivityData.g_birdBlack;
            case 30003:
               return ActivityData.g_birdRed;
            case 30004:
               return ActivityData.g_birdGreed;
            case 30005:
               return ActivityData.g_birdWhite;
            case 30006:
               return ActivityData.g_birdYellow;
            case 30007:
               return ActivityData.g_birdKing;
            default:
               return 0;
         }
      }
      
      public function getRuleData(param1:int) : TanabataExchangData
      {
         return null;
      }
      
      public function getRuleDataByTypeAndIndex(param1:int, param2:int) : TanabataExchangData
      {
         if(this.m_exchangeArr[param1])
         {
            return this.m_exchangeArr[param1][param2];
         }
         return null;
      }
      
      public function getRuleDataByType(param1:int) : Array
      {
         if(this.m_exchangeArr[param1])
         {
            return this.m_exchangeArr[param1];
         }
         return null;
      }
   }
}

