package utils
{
   public class FormatUtils
   {
      
      public function FormatUtils()
      {
         super();
      }
      
      public static function getTimeString(param1:int, param2:Boolean = true) : String
      {
         var _loc3_:String = "";
         var _loc4_:Number = param1 / 1000;
         if(_loc4_ >= 3600)
         {
            _loc3_ = int(_loc4_ / 3600) + "小时" + int(_loc4_ / 60 % 60) + "分" + int(_loc4_ % 60) + "秒";
         }
         else if(_loc4_ >= 60 && _loc4_ < 3600)
         {
            _loc3_ = int(_loc4_ / 60 % 60) + "分" + int(_loc4_ % 60) + "秒";
         }
         else
         {
            _loc3_ = int(_loc4_ % 60) + "秒";
         }
         return _loc3_;
      }
      
      public static function toTimeString(param1:int, param2:String = "HH-MM-SS") : String
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Number = param1 / 1000;
         var _loc6_:int = _loc5_ / 3600;
         var _loc7_:int = _loc5_ / 60 % 60;
         var _loc8_:int = _loc5_ % 60;
         _loc4_ = param2.indexOf("H");
         if(param2.indexOf("H") > -1)
         {
            if(_loc5_ >= 3600)
            {
               _loc3_ = param2.replace(/HH/,_loc6_);
            }
            else
            {
               _loc4_ = param2.indexOf("M");
               _loc3_ = param2.substr(_loc4_,param2.length);
            }
         }
         if(param2.indexOf("M") > -1)
         {
            if(_loc5_ > 60)
            {
               _loc3_ = _loc3_.replace(/MM/,_loc7_);
            }
            else
            {
               _loc4_ = _loc3_.indexOf("S");
               _loc3_ = _loc3_.substr(_loc4_,_loc3_.length);
            }
         }
         if(param2.indexOf("S") > -1)
         {
            _loc3_ = _loc3_.replace(/SS/,_loc8_);
         }
         return _loc3_;
      }
      
      public static function formatCountToMoney(param1:int) : String
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = param1.toString();
         var _loc5_:String = "";
         if(_loc4_.length <= 3)
         {
            _loc5_ = _loc4_;
         }
         else
         {
            _loc2_ = _loc4_.length;
            _loc3_ = 1;
            while(_loc2_ > 0)
            {
               _loc5_ = _loc4_.charAt(_loc2_ - 1) + _loc5_;
               if(_loc2_ > 1 && !(_loc3_ % 3))
               {
                  _loc5_ = "," + _loc5_;
               }
               _loc2_--;
               _loc3_++;
            }
         }
         return _loc5_;
      }
   }
}

