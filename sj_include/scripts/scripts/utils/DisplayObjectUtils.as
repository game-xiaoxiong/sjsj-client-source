package utils
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   
   public class DisplayObjectUtils
   {
      
      public function DisplayObjectUtils()
      {
         super();
      }
      
      public static function stopMovieClip(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:SimpleButton = null;
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         if(param1 is MovieClip)
         {
            _loc2_ = param1 as MovieClip;
            _loc2_.gotoAndStop(1);
         }
         else if(param1 is SimpleButton)
         {
            _loc3_ = param1 as SimpleButton;
            stopSimpleButton(_loc3_);
         }
         if(param1 is DisplayObjectContainer)
         {
            _loc4_ = param1 as DisplayObjectContainer;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.numChildren)
            {
               _loc5_ = _loc4_.getChildAt(_loc6_);
               stopMovieClip(_loc5_);
               _loc6_++;
            }
         }
      }
      
      public static function stopSimpleButton(param1:SimpleButton) : void
      {
         if(Boolean(param1.upState))
         {
            stopMovieClip(param1.upState);
         }
         if(Boolean(param1.downState))
         {
            stopMovieClip(param1.downState);
         }
         if(Boolean(param1.overState))
         {
            stopMovieClip(param1.overState);
         }
         if(Boolean(param1.hitTestState))
         {
            stopMovieClip(param1.hitTestState);
         }
      }
      
      public static function stopAndResetMovieClip(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         if(param1 is MovieClip)
         {
            _loc2_ = param1 as MovieClip;
            _loc2_.gotoAndStop(1);
         }
         if(param1 is DisplayObjectContainer)
         {
            _loc3_ = param1 as DisplayObjectContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.numChildren)
            {
               _loc4_ = _loc3_.getChildAt(_loc5_);
               stopAndResetMovieClip(_loc4_);
               _loc5_++;
            }
         }
      }
      
      public static function playMcInvert(param1:MovieClip) : void
      {
         param1.addEventListener(Event.ENTER_FRAME,onPreFrame);
      }
      
      private static function onPreFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.prevFrame();
         if(_loc2_.currentFrame == 1)
         {
            _loc2_.removeEventListener(Event.ENTER_FRAME,onPreFrame);
            _loc2_.stop();
         }
      }
      
      public static function playMovieClip(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:SimpleButton = null;
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         if(param1 is MovieClip)
         {
            _loc2_ = param1 as MovieClip;
            _loc2_.play();
         }
         else if(param1 is SimpleButton)
         {
            _loc3_ = param1 as SimpleButton;
            if(Boolean(_loc3_.upState))
            {
               playMovieClip(_loc3_.upState);
            }
         }
         if(param1 is DisplayObjectContainer)
         {
            _loc4_ = param1 as DisplayObjectContainer;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.numChildren)
            {
               _loc5_ = _loc4_.getChildAt(_loc6_);
               playMovieClip(_loc5_);
               _loc6_++;
            }
         }
      }
   }
}

