package animation
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.utils.getTimer;
   
   public class BitmapTweenControl
   {
      
      private var m_tweenSprite:Sprite;
      
      private var m_bitmapTweenVector:Vector.<BitmapTween> = new Vector.<BitmapTween>();
      
      private var m_lastTime:Number = 0;
      
      public function BitmapTweenControl(param1:Sprite)
      {
         super();
         this.m_tweenSprite = param1;
      }
      
      public static function draw(param1:Sprite, param2:MovieClip) : void
      {
         var _loc3_:BitmapData = new BitmapData(param2.width,param2.height,true,16777215);
         _loc3_.draw(param2);
         var _loc4_:Matrix = new Matrix();
         _loc4_.ty += param2.y;
         _loc4_.tx += param2.x;
         param1.graphics.beginBitmapFill(_loc3_,_loc4_,true,true);
         param1.graphics.drawRect(param2.x,param2.y,param2.width,param2.height);
         param1.graphics.endFill();
      }
      
      public function pushTweenContent(param1:BitmapTween) : void
      {
         this.m_bitmapTweenVector.push(param1);
         this.m_tweenSprite.addChild(param1.m_tweenContent);
         this.m_tweenSprite.removeChild(param1.m_tweenContent);
      }
      
      public function start() : void
      {
         this.m_tweenSprite.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:BitmapTween = null;
         var _loc3_:Number = getTimer();
         var _loc4_:Number = _loc3_ - this.m_lastTime;
         this.m_tweenSprite.graphics.clear();
         for each(_loc2_ in this.m_bitmapTweenVector)
         {
            _loc2_.refresh(_loc4_);
            draw(this.m_tweenSprite,_loc2_.m_tweenContent);
         }
      }
      
      public function stop() : void
      {
         this.m_tweenSprite.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
   }
}

