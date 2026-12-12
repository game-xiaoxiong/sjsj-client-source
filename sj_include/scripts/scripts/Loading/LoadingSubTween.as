package Loading
{
   import animation.BitmapTween;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class LoadingSubTween extends BitmapTween
   {
      
      private static const ORIGINX:Number = 520;
      
      private static const ORIGINY:Number = 140;
      
      private static const MINSPEED:Number = 0.06;
      
      private static const DISTANCESCALE:Number = 0.08;
      
      private static const MAXSPEED:Number = 5;
      
      private static const MAXDISTANCE:Number = 200;
      
      private var m_ox:Number;
      
      private var m_oy:Number;
      
      private var m_endx:Number;
      
      private var m_endy:Number;
      
      private var m_speedX:Number;
      
      private var m_speedY:Number;
      
      public var m_endCoefficient:Number = 1;
      
      public var m_mouseX:Number = 1;
      
      public var m_mouseY:Number = 1;
      
      public var m_tweenSprite:Sprite;
      
      public function LoadingSubTween(param1:MovieClip, param2:Sprite)
      {
         super(param1);
         this.m_tweenSprite = param2;
         this.m_ox = m_tweenContent.x;
         this.m_oy = m_tweenContent.y;
      }
      
      override public function get complete() : Boolean
      {
         return false;
      }
      
      override public function refresh(param1:int) : void
      {
         this.calTheEndPos();
         this.calTheCurrentSpeed();
         m_tweenContent.x += this.m_speedX;
         m_tweenContent.y += this.m_speedY;
      }
      
      private function calTheEndPos() : void
      {
         var _loc1_:Number = this.m_tweenSprite.stage.mouseX - ORIGINX;
         var _loc2_:Number = this.m_tweenSprite.stage.mouseY - ORIGINY;
         if(_loc2_ > 250)
         {
            _loc2_ = 250;
         }
         if(Math.abs(_loc1_) > 275)
         {
            _loc1_ *= 275 / 480;
         }
         this.m_endx = this.m_ox + _loc1_ * DISTANCESCALE * this.m_endCoefficient;
         this.m_endy = this.m_oy + _loc2_ * DISTANCESCALE * this.m_endCoefficient;
      }
      
      private function calTheCurrentSpeed() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc1_ = MAXSPEED * (this.m_endx - m_tweenContent.x) / MAXDISTANCE;
         _loc2_ = MAXSPEED * (this.m_endy - m_tweenContent.y) / MAXDISTANCE;
         if(Math.abs(_loc1_) < MINSPEED)
         {
            _loc1_ = 0;
         }
         if(Math.abs(_loc2_) < MINSPEED)
         {
            _loc2_ = 0;
         }
         this.m_speedX = _loc1_;
         this.m_speedY = _loc2_;
      }
      
      override public function destroy() : void
      {
      }
   }
}

