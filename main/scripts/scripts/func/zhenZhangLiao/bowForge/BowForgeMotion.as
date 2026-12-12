package func.zhenZhangLiao.bowForge
{
   public class BowForgeMotion
   {
      
      public static const FPS:Number = 30;
      
      public function BowForgeMotion()
      {
         super();
      }
      
      public static function markerPosition(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc6_:Number = param4 - param3;
         if(_loc6_ <= 0)
         {
            return param3;
         }
         var _loc5_:Number = Math.max(0,param1) * param2 % (_loc6_ * 2);
         return param3 + (_loc5_ <= _loc6_ ? _loc5_ : _loc6_ * 2 - _loc5_);
      }
      
      public static function isHit(param1:Number, param2:Number, param3:Number) : Boolean
      {
         return param3 >= param1 && param3 <= param1 + param2;
      }
   }
}

