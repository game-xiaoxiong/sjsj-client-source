package utils
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   
   public class SWFUtils
   {
      
      public function SWFUtils()
      {
         super();
      }
      
      public static function replaceDisplayObject(param1:DisplayObject, param2:DisplayObject) : void
      {
         var _loc3_:int = 0;
         var _loc4_:DisplayObjectContainer = null;
         _loc4_ = param1.parent;
         _loc3_ = _loc4_.getChildIndex(param1);
         param2.x = param1.x;
         param2.y = param1.y;
         _loc4_.removeChild(param1);
         _loc4_.addChildAt(param2,_loc3_);
      }
   }
}

