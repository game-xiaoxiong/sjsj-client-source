package animation.motion.ds
{
   import flash.display.Graphics;
   
   public class Vector2D
   {
      
      private static var ms_kVector:Vector2D = new Vector2D();
      
      private static var ms_kVectorA:Vector2D = new Vector2D();
      
      private static var ms_kVectorB:Vector2D = new Vector2D();
      
      private var m_x:Number;
      
      private var m_y:Number;
      
      public function Vector2D(param1:Number = 0, param2:Number = 0)
      {
         super();
         this.m_x = param1;
         this.m_y = param2;
      }
      
      public static function angleBetween(param1:Vector2D, param2:Vector2D) : Number
      {
         if(!param1.isNormalized())
         {
            ms_kVectorA.x = param1.x;
            ms_kVectorA.y = param1.y;
            param1 = ms_kVectorA.normalize();
         }
         if(!param2.isNormalized())
         {
            ms_kVectorB.x = param2.x;
            ms_kVectorB.y = param2.y;
            param2 = ms_kVectorB.normalize();
         }
         return Math.acos(param1.dotProd(param2));
      }
      
      public function draw(param1:Graphics, param2:uint = 0) : void
      {
         param1.lineStyle(0,param2);
         param1.moveTo(0,0);
         param1.lineTo(this.m_x,this.m_y);
      }
      
      public function clone(param1:Vector2D = null) : Vector2D
      {
         if(param1 != null)
         {
            param1.x = this.x;
            param1.y = this.y;
            return param1;
         }
         return new Vector2D(this.x,this.y);
      }
      
      public function zero() : Vector2D
      {
         this.m_x = 0;
         this.m_y = 0;
         return this;
      }
      
      public function isZero() : Boolean
      {
         return this.m_x == 0 && this.m_y == 0;
      }
      
      public function set length(param1:Number) : void
      {
         var _loc2_:Number = this.angle;
         this.m_x = Math.cos(_loc2_) * param1;
         this.m_y = Math.sin(_loc2_) * param1;
      }
      
      public function get length() : Number
      {
         return Math.sqrt(this.lengthSQ);
      }
      
      public function get lengthSQ() : Number
      {
         return this.m_x * this.m_x + this.m_y * this.m_y;
      }
      
      public function set angle(param1:Number) : void
      {
         var _loc2_:Number = this.length;
         this.m_x = Math.cos(param1) * _loc2_;
         this.m_y = Math.sin(param1) * _loc2_;
      }
      
      public function get angle() : Number
      {
         return Math.atan2(this.m_y,this.m_x);
      }
      
      public function truncate(param1:Number) : Vector2D
      {
         this.length = Math.min(param1,this.length);
         return this;
      }
      
      public function reverse() : Vector2D
      {
         this.m_x = -this.m_x;
         this.m_y = -this.m_y;
         return this;
      }
      
      public function add(param1:Vector2D, param2:Vector2D) : Vector2D
      {
         param2.x = this.m_x + param1.x;
         param2.y = this.m_y + param1.y;
         return param2;
      }
      
      public function subtract(param1:Vector2D, param2:Vector2D) : Vector2D
      {
         param2.x = this.m_x - param1.x;
         param2.y = this.m_y - param1.y;
         return param2;
      }
      
      public function multiply(param1:Number, param2:Vector2D) : Vector2D
      {
         param2.x = this.m_x * param1;
         param2.y = this.m_y * param1;
         return param2;
      }
      
      public function divide(param1:Number, param2:Vector2D) : Vector2D
      {
         param2.x = this.m_x / param1;
         param2.y = this.m_y / param1;
         return param2;
      }
      
      public function get perp() : Vector2D
      {
         ms_kVector.x = -this.y;
         ms_kVector.y = this.x;
         return ms_kVector;
      }
      
      public function incrementBy(param1:Vector2D) : Vector2D
      {
         this.m_x += param1.x;
         this.m_y += param1.y;
         return this;
      }
      
      public function decrementBy(param1:Vector2D) : Vector2D
      {
         this.m_x -= param1.x;
         this.m_y -= param1.y;
         return this;
      }
      
      public function scaleBy(param1:Number) : Vector2D
      {
         this.m_x *= param1;
         this.m_y *= param1;
         return this;
      }
      
      public function equals(param1:Vector2D) : Boolean
      {
         return this.m_x == param1.x && this.m_y == param1.y;
      }
      
      public function set x(param1:Number) : void
      {
         this.m_x = param1;
      }
      
      public function get x() : Number
      {
         return this.m_x;
      }
      
      public function set y(param1:Number) : void
      {
         this.m_y = param1;
      }
      
      public function get y() : Number
      {
         return this.m_y;
      }
      
      public function normalize() : Vector2D
      {
         if(this.length == 0)
         {
            this.m_x = 1;
            return this;
         }
         var _loc1_:Number = this.length;
         this.m_x /= _loc1_;
         this.m_y /= _loc1_;
         return this;
      }
      
      public function isNormalized() : Boolean
      {
         return this.length == 1;
      }
      
      public function dotProd(param1:Vector2D) : Number
      {
         return this.m_x * param1.x + this.m_y * param1.y;
      }
      
      public function crossProd(param1:Vector2D) : Number
      {
         return this.m_x * param1.y - this.m_y * param1.x;
      }
      
      public function sign(param1:Vector2D) : int
      {
         return this.perp.dotProd(param1) < 0 ? -1 : 1;
      }
      
      public function distSQ(param1:Vector2D) : Number
      {
         var _loc2_:Number = param1.x - this.x;
         var _loc3_:Number = param1.y - this.y;
         return _loc2_ * _loc2_ + _loc3_ * _loc3_;
      }
      
      public function dist(param1:Vector2D) : Number
      {
         return Math.sqrt(this.distSQ(param1));
      }
      
      public function toString() : String
      {
         return "[Vector2D (x:" + this.m_x + ", y:" + this.m_y + ")]";
      }
   }
}

