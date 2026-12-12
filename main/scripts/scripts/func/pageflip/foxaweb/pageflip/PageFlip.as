package func.pageflip.foxaweb.pageflip
{
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class PageFlip
   {
      
      public function PageFlip()
      {
         super();
      }
      
      public static function computeFlip(param1:Point, param2:Point, param3:int, param4:int, param5:Boolean, param6:int) : Object
      {
         var _loc13_:Number = NaN;
         var _loc20_:Number = param1.x - param3 * param2.x;
         var _loc18_:Number = param1.y - param4 * param2.y;
         var _loc19_:Point = param2.clone();
         var _loc21_:int = param3;
         var _loc14_:int = param4;
         var _loc12_:Matrix = new Matrix();
         if(!param5)
         {
            _loc13_ = param3;
            param3 = param4;
            param4 = _loc13_;
            _loc13_ = param1.x;
            param1.x = param1.y;
            param1.y = _loc13_;
            _loc13_ = param2.x;
            _loc19_.x = param2.y;
            _loc19_.y = _loc13_;
         }
         var _loc16_:Point = new Point(0,0);
         var _loc17_:Point = new Point(0,param4);
         var _loc23_:Array = [null,null,null,null];
         var _loc22_:Array = [new Point(0,0),new Point(param3,0),null,null,new Point(0,param4)];
         flipDrag(param1,_loc19_,param3,param4);
         limitPoint(param1,_loc16_,(param3 * param3 + param4 * param4) * param6);
         limitPoint(param1,_loc17_,param3 * param3 * param6);
         _loc23_[0] = new Point(param1.x,param1.y);
         var _loc8_:Number = _loc17_.y - param1.y;
         var _loc9_:Number = param3 - param1.x - _loc16_.x;
         var _loc15_:Number = getDx(_loc8_,_loc9_);
         var _loc7_:Number = Math.atan2(_loc8_,_loc15_);
         if(_loc8_ == 0)
         {
            _loc7_ = 0;
         }
         var _loc10_:Number = 3.141592653589793 / 2 - _loc7_;
         var _loc24_:Number;
         var _loc25_:Number = _loc24_ = (param3 - _loc23_[0].x) / Math.cos(_loc10_);
         if(_loc24_ > param4 || _loc24_ < 0)
         {
            _loc25_ = param4;
         }
         _loc23_[1] = new Point(_loc23_[0].x + Math.cos(-_loc10_) * _loc25_,_loc23_[0].y + Math.sin(-_loc10_) * _loc25_);
         _loc23_[3] = new Point(_loc23_[0].x + _loc15_,_loc17_.y);
         if(_loc24_ != _loc25_)
         {
            _loc8_ = _loc16_.y - _loc23_[1].y;
            _loc9_ = param3 - _loc23_[1].x;
            _loc15_ = getDx(_loc8_,_loc9_);
            _loc23_[2] = new Point(_loc23_[1].x + _loc15_,_loc16_.y);
            _loc22_[1] = _loc23_[2].clone();
            _loc22_[2] = _loc23_[3].clone();
            _loc22_.splice(3,1);
         }
         else
         {
            _loc23_.splice(2,1);
            _loc22_[2] = _loc23_[1].clone();
            _loc22_[3] = _loc23_[2].clone();
         }
         flipPoints(_loc23_,_loc19_,param3,param4);
         flipPoints(_loc22_,_loc19_,param3,param4);
         if(!param5)
         {
            oriPoints(_loc23_,_loc19_,param3,param4);
            oriPoints(_loc22_,_loc19_,param3,param4);
         }
         var _loc11_:Number = _loc7_;
         if(param2.y == 0)
         {
            _loc11_ = -_loc11_;
         }
         if(param2.x == 0)
         {
            _loc11_ = 3.141592653589793 + 3.141592653589793 - _loc11_;
         }
         if(!param5)
         {
            _loc11_ = 3.141592653589793 - _loc11_;
         }
         _loc12_.a = Math.cos(_loc11_);
         _loc12_.b = Math.sin(_loc11_);
         _loc12_.c = -Math.sin(_loc11_);
         _loc12_.d = Math.cos(_loc11_);
         ordMatrix(_loc12_,_loc19_,_loc21_,_loc14_,param5,_loc23_,_loc22_,_loc11_,_loc10_);
         if(_loc25_ == 0)
         {
            _loc23_ = null;
         }
         if(Math.abs(_loc20_) < 1 && Math.abs(_loc18_) < 1)
         {
            _loc23_ = null;
         }
         return {
            "cPoints":_loc23_,
            "pPoints":_loc22_,
            "matrix":_loc12_,
            "width":_loc21_,
            "height":_loc14_
         };
      }
      
      public static function drawBitmapSheet(param1:Object, param2:Shape, param3:BitmapData, param4:BitmapData) : void
      {
         var _loc7_:Number = NaN;
         var _loc6_:Number = Number(param1.width);
         var _loc9_:Number = Number(param1.height);
         var _loc8_:Array = param1.pPoints;
         var _loc5_:Array = param1.cPoints;
         param2.graphics.beginBitmapFill(param3,new Matrix(),false,true);
         _loc7_ = _loc8_.length;
         param2.graphics.moveTo(_loc8_[_loc7_ - 1].x,_loc8_[_loc7_ - 1].y);
         while(--_loc7_ >= 0)
         {
            param2.graphics.lineTo(_loc8_[_loc7_].x,_loc8_[_loc7_].y);
         }
         param2.graphics.endFill();
         if(_loc5_ == null)
         {
            return;
         }
         param2.graphics.beginBitmapFill(param4,param1.matrix,false,true);
         _loc7_ = _loc5_.length;
         param2.graphics.moveTo(_loc5_[_loc7_ - 1].x,_loc5_[_loc7_ - 1].y);
         while(--_loc7_ >= 0)
         {
            param2.graphics.lineTo(_loc5_[_loc7_].x,_loc5_[_loc7_].y);
         }
         param2.graphics.endFill();
      }
      
      private static function oriPoints(param1:Array, param2:Point, param3:Number, param4:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = param1.length;
         while(--_loc6_ >= 0)
         {
            _loc5_ = Number(param1[_loc6_].x);
            param1[_loc6_].x = param1[_loc6_].y;
            param1[_loc6_].y = _loc5_;
         }
      }
      
      private static function flipDrag(param1:Point, param2:Point, param3:Number, param4:Number) : void
      {
         if(param2.y == 0)
         {
            param1.y = param4 - param1.y;
         }
         if(param2.x == 0)
         {
            param1.x = param3 - param1.x;
         }
      }
      
      private static function flipPoints(param1:Array, param2:Point, param3:Number, param4:Number) : void
      {
         var _loc5_:Number = param1.length;
         if(param2.y == 0 || param2.x == 0)
         {
            while(--_loc5_ >= 0)
            {
               if(param2.y == 0)
               {
                  param1[_loc5_].y = param4 - param1[_loc5_].y;
               }
               if(param2.x == 0)
               {
                  param1[_loc5_].x = param3 - param1[_loc5_].x;
               }
            }
         }
      }
      
      private static function getDx(param1:Number, param2:Number) : Number
      {
         return (param2 * param2 - param1 * param1) / (param2 * 2);
      }
      
      private static function limitPoint(param1:Point, param2:Point, param3:Number) : void
      {
         var _loc7_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Number = param1.y - param2.y;
         var _loc5_:Number = param1.x - param2.x;
         var _loc8_:Number = _loc5_ * _loc5_ + _loc6_ * _loc6_;
         if(_loc8_ > param3)
         {
            _loc7_ = Math.atan2(_loc6_,_loc5_);
            _loc4_ = Math.sqrt(param3);
            param1.x = param2.x + Math.cos(_loc7_) * _loc4_;
            param1.y = param2.y + Math.sin(_loc7_) * _loc4_;
         }
      }
      
      private static function ordMatrix(param1:Matrix, param2:Point, param3:Number, param4:Number, param5:Boolean, param6:Array, param7:Array, param8:Number, param9:Number) : void
      {
         if(param2.x == 1 && param2.y == 0)
         {
            param1.tx = param6[0].x;
            param1.ty = param6[0].y;
            if(!param5)
            {
               param1.tx = param6[0].x - Math.cos(param8) * param3 - Math.cos(-param9) * param4;
               param1.ty = param6[0].y - Math.sin(param8) * param3 - Math.sin(-param9) * param4;
            }
         }
         if(param2.x == 1 && param2.y == 1)
         {
            param1.tx = param6[0].x + Math.cos(-param9) * param4;
            param1.ty = param6[0].y + Math.sin(-param9) * param4;
            if(!param5)
            {
               param1.tx = param6[0].x + Math.cos(-param9) * param4;
               param1.ty = param6[0].y - Math.sin(-param9) * param4;
            }
         }
         if(param2.x == 0 && param2.y == 0)
         {
            param1.tx = param6[0].x - Math.cos(param8) * param3;
            param1.ty = param6[0].y - Math.sin(param8) * param3;
         }
         if(param2.x == 0 && param2.y == 1)
         {
            param1.tx = param6[0].x - Math.cos(param8) * param3 - Math.cos(-param9) * param4;
            param1.ty = param6[0].y - Math.sin(param8) * param3 + Math.sin(-param9) * param4;
            if(!param5)
            {
               param1.tx = param6[0].x;
               param1.ty = param6[0].y;
            }
         }
      }
   }
}

