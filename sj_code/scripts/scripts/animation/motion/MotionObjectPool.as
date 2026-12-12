package animation.motion
{
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class MotionObjectPool
   {
      
      private static var poolDic:Dictionary = new Dictionary();
      
      private static var classDic:Dictionary = new Dictionary();
      
      public function MotionObjectPool()
      {
         super();
      }
      
      public static function getObject(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(poolDic[param1] == null)
         {
            poolDic[param1] = [];
         }
         if(poolDic[param1].length > 0)
         {
            _loc2_ = poolDic[param1].pop();
         }
         else
         {
            _loc2_ = new param1();
         }
         var _loc3_:String = getQualifiedClassName(_loc2_);
         classDic[_loc3_] = param1;
         return _loc2_;
      }
      
      public static function recycleObject(param1:*) : void
      {
         var _loc2_:String = getQualifiedClassName(param1);
         var _loc3_:* = classDic[_loc2_];
         if(poolDic[_loc3_] != null)
         {
            poolDic[_loc3_].push(param1);
            return;
         }
         throw Error("未get就recycle" + _loc2_);
      }
   }
}

