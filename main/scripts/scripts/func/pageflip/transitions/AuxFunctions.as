package func.pageflip.transitions
{
   public class AuxFunctions
   {
      
      public function AuxFunctions()
      {
         super();
      }
      
      public static function numberToR(param1:Number) : Number
      {
         return (param1 & 0xFF0000) >> 16;
      }
      
      public static function numberToG(param1:Number) : Number
      {
         return (param1 & 0xFF00) >> 8;
      }
      
      public static function numberToB(param1:Number) : Number
      {
         return param1 & 0xFF;
      }
      
      public static function isInArray(param1:String, param2:Array) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = param2.length;
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(param2[_loc3_] == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public static function getObjectLength(param1:Object) : uint
      {
         var _loc3_:uint = 0;
         for(var _loc2_:String in param1)
         {
            _loc3_++;
         }
         return _loc3_;
      }
   }
}

