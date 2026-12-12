package wx.utils
{
   public class ArrayUtil
   {
      
      public function ArrayUtil()
      {
         super();
      }
      
      public static function getItemIndex(param1:Object, param2:Array) : int
      {
         var _loc3_:int = int(param2.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2[_loc4_] === param1)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return -1;
      }
      
      public static function toInteger(param1:String, param2:int, param3:Array) : int
      {
         return parseInt(param1);
      }
   }
}

