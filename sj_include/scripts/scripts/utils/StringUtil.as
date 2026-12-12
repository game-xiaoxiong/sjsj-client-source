package utils
{
   import common.DefineIk;
   import common.MaskWord;
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class StringUtil
   {
      
      private static var m_maskWord:MaskWord = new MaskWord();
      
      public function StringUtil()
      {
         super();
      }
      
      public static function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function ToIntArray(param1:String, param2:String = ",") : Array
      {
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(int(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function beginsWith(param1:String, param2:String) : Boolean
      {
         return param2 == param1.substring(0,param2.length);
      }
      
      public static function endsWith(param1:String, param2:String) : Boolean
      {
         return param2 == param1.substring(param1.length - param2.length);
      }
      
      public static function extractStringToArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(String(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function extractStringToArrayWithoutEmpty(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            if(String(_loc3_[_loc5_]) != "")
            {
               _loc4_.push(String(_loc3_[_loc5_]));
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function extractStringToArrayArr(param1:String, param2:String = ";", param3:String = ",") : Array
      {
         var _loc6_:String = null;
         var _loc4_:Array = param1.split(param2);
         var _loc5_:Array = [];
         for each(_loc6_ in _loc4_)
         {
            _loc5_.push(ToIntArray(_loc6_));
         }
         return _loc5_;
      }
      
      public static function extractStringToIntArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function extractStringToIntArray2(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1 == null || param1 == "")
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function extractStringToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function extractStringToArrayInArray(param1:String) : Array
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc2_:Array = param1.split(";");
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = extractStringToIntArray(_loc4_);
            _loc3_.push(_loc5_);
         }
         return _loc3_;
      }
      
      public static function extractStringToStringArrayArr(param1:String, param2:String = ";", param3:String = ",") : Array
      {
         var _loc6_:String = null;
         var _loc4_:Array = param1.split(param2);
         var _loc5_:Array = [];
         for each(_loc6_ in _loc4_)
         {
            _loc5_.push(_loc6_.split(","));
         }
         return _loc5_;
      }
      
      public static function extractStringToNumberInArray(param1:String) : Array
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc2_:Array = param1.split(";");
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = extractStringToNumberArray(_loc4_);
            _loc3_.push(_loc5_);
         }
         return _loc3_;
      }
      
      public static function readRewardVecFromXML(param1:String) : Vector.<PropBaseData>
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc2_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         var _loc3_:Array = StringUtil.extractStringToArray(param1,";");
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = StringUtil.extractStringToNumberArray(_loc4_);
            _loc6_ = GameData.g_propList.getProp(_loc5_[0]);
            if(Boolean(_loc6_))
            {
               _loc6_.curHeapNum = _loc5_[1];
               if(_loc6_.ItemKind2 == DefineIk.IK2_SOUL)
               {
                  _loc6_.getDefaultSkill();
                  _loc6_.soulBallLv = 1;
                  if(Boolean(_loc5_[2]))
                  {
                     _loc6_.soulBallQuality = int(_loc5_[2] * 100);
                     if(_loc5_[2] == 1)
                     {
                        _loc6_.quality = 4;
                     }
                  }
               }
               else if(_loc6_.ItemKind2 == DefineIk.IK2_MENTAL_METHOD)
               {
                  if(Boolean(_loc5_[2]))
                  {
                     _loc6_.quality = _loc5_[2];
                  }
                  if(Boolean(_loc5_[3]))
                  {
                     _loc6_.mentalMethodEntryList = [];
                     _loc6_.mentalMethodEntryList.push(_loc5_[3]);
                  }
                  if(Boolean(_loc5_[4]))
                  {
                     _loc6_.mentalMethodEntryList.push(_loc5_[4]);
                  }
               }
               else if(_loc6_.ItemKind2 == DefineIk.IK2_BEAST)
               {
                  if(Boolean(_loc5_[2]))
                  {
                     _loc6_.beastAbility = _loc5_[2];
                     _loc6_.quality = Math.floor((_loc5_[2] - 1) / 5) + 2;
                     if(_loc5_[2] == 20)
                     {
                        _loc6_.quality = 6;
                     }
                  }
               }
               _loc2_.push(_loc6_);
            }
         }
         return _loc2_;
      }
      
      public static function ltrim(param1:String) : String
      {
         var _loc2_:Number = param1.length;
         var _loc3_:Number = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1.charCodeAt(_loc3_) > 32)
            {
               return param1.substring(_loc3_);
            }
            _loc3_++;
         }
         return "";
      }
      
      public static function remove(param1:String, param2:String) : String
      {
         return StringUtil.replace(param1,param2,"");
      }
      
      public static function replace(param1:String, param2:String, param3:String) : String
      {
         return param1.split(param2).join(param3);
      }
      
      public static function rtrim(param1:String) : String
      {
         var _loc2_:Number = param1.length;
         var _loc3_:Number = _loc2_;
         while(_loc3_ > 0)
         {
            if(param1.charCodeAt(_loc3_ - 1) > 32)
            {
               return param1.substring(0,_loc3_);
            }
            _loc3_--;
         }
         return "";
      }
      
      public static function stringHasValue(param1:String) : Boolean
      {
         return param1 != null && param1.length > 0;
      }
      
      public static function stringsAreEqual(param1:String, param2:String, param3:Boolean) : Boolean
      {
         if(param3)
         {
            return param1 == param2;
         }
         return param1.toUpperCase() == param2.toUpperCase();
      }
      
      public static function trim(param1:String) : String
      {
         return StringUtil.ltrim(StringUtil.rtrim(param1));
      }
      
      public static function format(param1:String, ... rest) : String
      {
         var _loc3_:int = 0;
         while(_loc3_ < rest.length)
         {
            param1 = param1.replace(new RegExp("\\{" + _loc3_ + "\\}","gm"),rest[_loc3_]);
            _loc3_++;
         }
         return param1;
      }
      
      public static function cutStr(param1:String, param2:int) : String
      {
         var _loc3_:String = null;
         if(param1.length > param2)
         {
            _loc3_ = param1.substr(0,param2 - 2) + "..";
         }
         else
         {
            _loc3_ = param1;
         }
         return _loc3_;
      }
      
      public static function getMaskWord() : MaskWord
      {
         return m_maskWord;
      }
   }
}

