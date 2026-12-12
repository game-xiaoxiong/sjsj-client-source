package utils
{
   import cfg.constCFG;
   
   public class TweenMath
   {
      
      public static const UNIFORM:int = 1;
      
      public static const PARABOLA:int = 2;
      
      public static const ACCELERATE:int = 3;
      
      public static const DECELERATE:int = 4;
      
      public static const GRAVIT_UP:int = 5;
      
      public static const GRAVIT_DOWN:int = 6;
      
      public function TweenMath()
      {
         super();
      }
      
      public static function getMotionValue(param1:int, param2:int, param3:int, param4:Number) : Number
      {
         switch(param1)
         {
            case UNIFORM:
               return uniform(param2,param3,param4);
            case PARABOLA:
               return parabola(param2,param3,param4);
            case ACCELERATE:
               return accelerate(param2,param3,param4);
            case DECELERATE:
               return decelerate(param2,param3,param4);
            case GRAVIT_UP:
               return gravityUp(param2,param3,param4);
            case GRAVIT_DOWN:
               return gravityDown(param2,param3,param4);
            default:
               return 0;
         }
      }
      
      private static function gravityUp(param1:int, param2:int, param3:Number) : Number
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param3 < 0)
         {
            _loc4_ = Math.sqrt(param3 * -1 * 2 / constCFG.GRAVITY);
         }
         else
         {
            _loc4_ = Math.sqrt(param3 * 2 / constCFG.GRAVITY);
         }
         _loc6_ = param1 / param2;
         if(_loc6_ > 1)
         {
            _loc6_ = 1;
         }
         else if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         var _loc7_:Number = _loc4_ * constCFG.GRAVITY;
         _loc5_ = _loc4_ * param1 / param2;
         return int(constCFG.GRAVITY * _loc5_ * _loc5_ * 0.5 - _loc7_ * _loc5_);
      }
      
      private static function gravityDown(param1:int, param2:int, param3:Number) : Number
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param3 < 0)
         {
            _loc4_ = Math.sqrt(param3 * -1 * 2 / constCFG.GRAVITY);
         }
         else
         {
            _loc4_ = Math.sqrt(param3 * 2 / constCFG.GRAVITY);
         }
         _loc6_ = param1 / param2;
         if(_loc6_ > 1)
         {
            _loc6_ = 1;
         }
         else if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         _loc5_ = _loc4_ * _loc6_;
         return int(constCFG.GRAVITY * _loc5_ * _loc5_ * 0.5);
      }
      
      private static function uniform(param1:int, param2:int, param3:Number) : Number
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > param2)
         {
            param1 = param2;
         }
         return param1 / param2 * param3;
      }
      
      private static function parabola(param1:int, param2:int, param3:Number) : Number
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc4_:int = param3 > 0 ? 1 : -1;
         var _loc5_:Number = Math.sqrt(Math.abs(param3) * (2 * constCFG.GRAVITY));
         var _loc6_:Number = 2 * _loc5_ / constCFG.GRAVITY;
         var _loc7_:Number = param1 / param2 * _loc6_;
         return _loc4_ * (_loc5_ * _loc7_ - constCFG.GRAVITY * _loc7_ * _loc7_ / 2);
      }
      
      private static function accelerate(param1:int, param2:int, param3:Number) : Number
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc4_:int = param3 > 0 ? -1 : 1;
         var _loc5_:Number = Math.abs(param3);
         var _loc6_:Number = Math.sqrt(_loc5_ * (2 * constCFG.GRAVITY));
         var _loc7_:Number = 2 * _loc6_ / constCFG.GRAVITY;
         var _loc8_:Number = param1 / param2 * (_loc7_ / 2) + _loc7_ / 2;
         return _loc4_ * (_loc6_ * _loc8_ - constCFG.GRAVITY * _loc8_ * _loc8_ / 2 - _loc5_);
      }
      
      private static function decelerate(param1:int, param2:int, param3:Number) : Number
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc4_:int = param3 > 0 ? 1 : -1;
         var _loc5_:Number = Math.sqrt(Math.abs(param3) * (2 * constCFG.GRAVITY));
         var _loc6_:Number = 2 * _loc5_ / constCFG.GRAVITY;
         var _loc7_:Number = param1 / param2 * (_loc6_ / 2);
         return _loc4_ * (_loc5_ * _loc7_ - constCFG.GRAVITY * _loc7_ * _loc7_ / 2);
      }
   }
}

