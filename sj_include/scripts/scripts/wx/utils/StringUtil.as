package wx.utils
{
   import flash.utils.ByteArray;
   
   public class StringUtil
   {
      
      private static const tmpByteArry:ByteArray = new ByteArray();
      
      public function StringUtil()
      {
         super();
      }
      
      public static function substitute(param1:String, ... rest) : String
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            return "";
         }
         var _loc4_:uint = uint(rest.length);
         if(_loc4_ == 1 && rest[0] is Array)
         {
            _loc3_ = rest[0] as Array;
            _loc4_ = _loc3_.length;
         }
         else
         {
            _loc3_ = rest;
         }
         while(_loc5_ < _loc4_)
         {
            param1 = param1.replace(new RegExp("\\{" + _loc5_ + "\\}","g"),_loc3_[_loc5_]);
            _loc5_++;
         }
         return param1;
      }
      
      public static function getStringSize(param1:String, param2:String = "unicode") : int
      {
         tmpByteArry.clear();
         tmpByteArry.writeMultiByte(param1,param2);
         return tmpByteArry.length;
      }
      
      public static function trim(param1:String) : String
      {
         if(param1 == null)
         {
            return null;
         }
         return rtrim(ltrim(param1));
      }
      
      public static function ltrim(param1:String) : String
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:RegExp = /^\s*/;
         return param1.replace(_loc2_,"");
      }
      
      public static function rtrim(param1:String) : String
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:RegExp = /\s*$/;
         return param1.replace(_loc2_,"");
      }
      
      public static function isEnglish(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         param1 = trim(param1);
         var _loc2_:RegExp = /^[A-Za-z]+$/;
         var _loc3_:Object = _loc2_.exec(param1);
         if(_loc3_ == null)
         {
            return false;
         }
         return true;
      }
      
      public static function isNumber(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         param1 = trim(param1);
         var _loc2_:RegExp = /^[0-9]+$/;
         var _loc3_:Object = _loc2_.exec(param1);
         if(_loc3_ == null)
         {
            return false;
         }
         return true;
      }
      
      public static function isChinese(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         param1 = trim(param1);
         var _loc2_:RegExp = /^[Α-￥]+$/;
         var _loc3_:Object = _loc2_.exec(param1);
         if(_loc3_ == null)
         {
            return false;
         }
         return true;
      }
      
      public static function formToTimeString(param1:Number, param2:String = ":", param3:String = ":", param4:String = "", param5:int = 0) : String
      {
         var _loc6_:uint = uint(param1 / 60 / 60 >> 0);
         var _loc7_:uint = param1 / 60 % 60;
         var _loc8_:uint = param1 % 60;
         var _loc9_:String = "";
         if(param5 == 0)
         {
            _loc9_ += (_loc6_ > 100 ? _loc6_.toString() : (100 + _loc6_).toString().substr(1)) + param2;
            _loc9_ += (_loc7_ < 10 ? "0" + _loc7_.toString() : _loc7_.toString()) + param3;
            _loc9_ += (_loc8_ < 10 ? "0" + _loc8_.toString() : _loc8_.toString()) + param4;
         }
         else if(param5 == 1)
         {
            _loc9_ += _loc6_.toString() + param2;
            _loc9_ += _loc7_.toString() + param3;
            _loc9_ += _loc8_.toString() + param4;
         }
         else if(param5 == 2)
         {
            if(_loc6_ == 0)
            {
               if(_loc7_ == 0)
               {
                  _loc9_ += _loc8_.toString() + param4;
               }
               else
               {
                  _loc9_ += _loc7_.toString() + param3;
                  _loc9_ += (_loc8_ < 10 ? "0" + _loc8_.toString() : _loc8_.toString()) + param4;
               }
            }
            else
            {
               _loc9_ += _loc6_.toString() + param2;
               _loc9_ += (_loc7_ < 10 ? "0" + _loc7_.toString() : _loc7_.toString()) + param3;
               _loc9_ += (_loc8_ < 10 ? "0" + _loc8_.toString() : _loc8_.toString()) + param4;
            }
         }
         return _loc9_;
      }
   }
}

