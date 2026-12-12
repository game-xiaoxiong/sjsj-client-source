package com.utils
{
   public class RandUtil
   {
      
      public function RandUtil()
      {
         super();
      }
      
      public static function delRandFromArray(_arr:Array, _num:int) : Array
      {
         var r:int = 0;
         var temp:Object = null;
         var result:Array = null;
         var len:int = int(_arr.length);
         if(_num > len)
         {
            return null;
         }
         while(Boolean(_num))
         {
            r = Math.random() * len;
            temp = _arr[r];
            _arr[r] = _arr[len - 1];
            _arr[len - 1] = temp;
            len--;
            _num--;
         }
         result = _arr.slice(len - _num);
         _arr = _arr.slice(0,len - _num);
         return result;
      }
   }
}

