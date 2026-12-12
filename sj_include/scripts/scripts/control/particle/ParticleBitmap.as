package control.particle
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   
   public class ParticleBitmap extends Bitmap implements IParticle
   {
      
      private var _speedX:Number;
      
      private var _speedY:Number;
      
      private var _lifeSpan:int;
      
      public function ParticleBitmap(param1:BitmapData)
      {
         super();
         this.bitmapData = param1;
      }
      
      public function get lifeSpan() : int
      {
         return this._lifeSpan;
      }
      
      public function set lifeSpan(param1:int) : void
      {
         this._lifeSpan = param1;
      }
      
      public function get speedX() : Number
      {
         return this._speedX;
      }
      
      public function set speedX(param1:Number) : void
      {
         this._speedX = param1;
      }
      
      public function get speedY() : Number
      {
         return this._speedY;
      }
      
      public function set speedY(param1:Number) : void
      {
         this._speedY = param1;
      }
      
      public function get self() : DisplayObject
      {
         return this;
      }
   }
}

