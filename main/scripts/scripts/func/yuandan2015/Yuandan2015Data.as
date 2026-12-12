package func.yuandan2015
{
   public class Yuandan2015Data
   {
      
      public static var REWARD_ITEM:Array;
      
      public static const EGG_ITEM:Array = [0,18362,18363];
      
      public static const COIN_ITEM:Array = [30139,30144,30143,30141,30142,30140];
      
      private var m_charged:int;
      
      private var m_consume:int;
      
      private var m_breakColorEgg:int;
      
      private var m_breakYellowEgg:int;
      
      private var m_eggArr:Array = [];
      
      private var m_coinArr:Array = [];
      
      private var m_exchArr:Array = [];
      
      public var tip:Boolean = false;
      
      public function Yuandan2015Data()
      {
         super();
      }
      
      public function get exchArr() : Array
      {
         return m_exchArr;
      }
      
      public function set exchArr(param1:Array) : void
      {
         m_exchArr = param1;
      }
      
      public function get coinArr() : Array
      {
         return m_coinArr;
      }
      
      public function set coinArr(param1:Array) : void
      {
         m_coinArr = param1;
      }
      
      public function get eggArr() : Array
      {
         return m_eggArr;
      }
      
      public function set eggArr(param1:Array) : void
      {
         m_eggArr = param1;
      }
      
      public function get greatEd() : int
      {
         return Math.floor(m_consume / 800);
      }
      
      public function get normalEd() : int
      {
         return Math.floor(m_charged / 50);
      }
      
      public function get consume() : int
      {
         return m_consume;
      }
      
      public function set consume(param1:int) : void
      {
         m_consume = param1;
      }
      
      public function get breakColorEgg() : int
      {
         return m_breakColorEgg;
      }
      
      public function set breakColorEgg(param1:int) : void
      {
         m_breakColorEgg = param1;
      }
      
      public function get breakYellowEgg() : int
      {
         return m_breakYellowEgg;
      }
      
      public function set breakYellowEgg(param1:int) : void
      {
         m_breakYellowEgg = param1;
      }
      
      public function get charged() : int
      {
         return m_charged;
      }
      
      public function set charged(param1:int) : void
      {
         m_charged = param1;
      }
      
      public function getCanExchangeArr(param1:int) : Array
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc7_:Boolean = false;
         var _loc6_:Array = m_coinArr.concat();
         var _loc3_:int = 3;
         var _loc8_:Yuandan2015ConfigDataItem = Yuandan2015ConfigData.getInstance().getItem(param1);
         if(_loc8_)
         {
            tip = false;
            _loc4_ = 0;
            while(_loc4_ < _loc8_.exchageCoinArr.length)
            {
               _loc5_ = int(_loc8_.exchageCoinArr[_loc4_]);
               while((_loc6_[_loc5_] <= 0 || _loc6_[_loc5_] == null) && _loc5_ <= _loc3_)
               {
                  if(_loc6_[_loc5_])
                  {
                     _loc6_[_loc5_]--;
                  }
                  _loc5_++;
               }
               if(_loc5_ > _loc3_ || !_loc6_[_loc5_])
               {
                  _loc7_ = true;
                  break;
               }
               if(_loc5_ == 3 && _loc6_[3] != 0)
               {
                  tip = true;
               }
               _loc6_[_loc5_]--;
               _loc2_[_loc4_] = _loc5_;
               _loc4_++;
            }
            if(!_loc7_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getCoin(param1:int) : int
      {
         if(m_coinArr[param1] == null)
         {
            return 0;
         }
         return m_coinArr[param1];
      }
      
      public function getEggByType(param1:int) : int
      {
         switch(param1 - 2)
         {
            case 0:
               return getEggNum(2);
            case 1:
               return getEggNum(3);
            case 2:
               return getEggNum(4);
            default:
               return 0;
         }
      }
      
      private function getEggNum(param1:int) : int
      {
         if(m_eggArr[param1] == null)
         {
            return 0;
         }
         return m_eggArr[param1];
      }
      
      public function getExchange(param1:int) : int
      {
         return m_exchArr[param1];
      }
      
      public function checkCanCrack(param1:int = 1) : Boolean
      {
         if(getEggByType(2) + getEggByType(3) >= param1)
         {
            return true;
         }
         return false;
      }
   }
}

