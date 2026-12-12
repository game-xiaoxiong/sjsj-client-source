package common.php_interface
{
   public class IntUtil
   {
      
      private static var hexChars:String = "0123456789abcdef";
      
      public function IntUtil()
      {
         super();
      }
      
      public static function rol(param1:int, param2:int) : int
      {
         return param1 << param2 | param1 >>> 32 - param2;
      }
      
      public static function toHex(param1:int, param2:Boolean = false) : String
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:String = "";
         if(param2)
         {
            _loc4_ = 0;
            while(_loc4_ < 4)
            {
               _loc3_ += hexChars.charAt(param1 >> (3 - _loc4_) * 8 + 4 & 0x0F) + hexChars.charAt(param1 >> (3 - _loc4_) * 8 & 0x0F);
               _loc4_++;
            }
         }
         else
         {
            _loc5_ = 0;
            while(_loc5_ < 4)
            {
               _loc3_ += hexChars.charAt(param1 >> _loc5_ * 8 + 4 & 0x0F) + hexChars.charAt(param1 >> _loc5_ * 8 & 0x0F);
               _loc5_++;
            }
         }
         return _loc3_;
      }
      
      public static function checkspace(param1:String) : String
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:String = "";
         var _loc3_:String = param1;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_.charAt(_loc4_) != " ")
            {
               break;
            }
            _loc6_ = _loc4_ + 1;
            while(_loc6_ < _loc3_.length)
            {
               _loc2_ += _loc3_.charAt(_loc6_);
               _loc6_++;
            }
            _loc3_ = _loc2_;
            _loc2_ = "";
            _loc4_ = -1;
            _loc4_++;
         }
         var _loc5_:int = _loc3_.length - 1;
         while(_loc5_ >= 0)
         {
            if(_loc3_.charAt(_loc5_) != " ")
            {
               break;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               _loc2_ += _loc3_.charAt(_loc7_);
               _loc7_++;
            }
            _loc3_ = _loc2_;
            _loc2_ = "";
            _loc5_--;
         }
         return _loc3_;
      }
      
      public static function GetMoneyColor(param1:int) : uint
      {
         if(param1 < 10000)
         {
            return 16777215;
         }
         if(param1 < 100000)
         {
            return 35886;
         }
         if(param1 < 1000000)
         {
            return 26367;
         }
         if(param1 < 10000000)
         {
            return 16737792;
         }
         if(param1 < 100000000)
         {
            return 16711935;
         }
         return 16711680;
      }
      
      public static function GetMoneyFormat(param1:int) : String
      {
         var _loc2_:int = param1;
         var _loc3_:String = "";
         while(_loc2_ >= 1000)
         {
            _loc3_ = intToString(_loc2_ % 1000,3) + "," + _loc3_;
            _loc2_ = int(_loc2_ / 1000);
         }
         if(Boolean(_loc2_))
         {
            _loc3_ = _loc2_ + "," + _loc3_;
         }
         if(_loc3_.lastIndexOf(",") == _loc3_.length - 1)
         {
            _loc3_ = _loc3_.substr(0,_loc3_.length - 1);
         }
         return _loc3_;
      }
      
      protected static function intToString(param1:int, param2:int = 2) : String
      {
         var _loc3_:String = null;
         if(param1 >= Math.pow(10,param2))
         {
            return "null";
         }
         _loc3_ = "";
         while(Boolean(param2))
         {
            param2--;
            if(param1 >= Math.pow(10,param2))
            {
               _loc3_ += int(param1 / Math.pow(10,param2));
               param1 %= Math.pow(10,param2);
            }
            else
            {
               _loc3_ += "0";
            }
         }
         return _loc3_;
      }
   }
}

