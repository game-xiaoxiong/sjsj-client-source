package ui.newReward
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import utils.easing.TweenUtil;
   
   public class RewardItemAnimation
   {
      
      private static var vec:Array;
      
      private static var positionArr:Array;
      
      public function RewardItemAnimation()
      {
         super();
      }
      
      public static function flyInAnimation(param1:Array) : void
      {
         vec = param1;
         if(vec.length == 0)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("REWARD_FLYIN_ANIMATION_OVER"));
            return;
         }
         var _loc3_:int = 1200 / vec.length;
         var _loc2_:Timer = new Timer(_loc3_);
         _loc2_.start();
         _loc2_.addEventListener("timer",onFlyInTimer);
      }
      
      private static function onFlyInTimer(param1:TimerEvent) : void
      {
         var _loc2_:int = (param1.target as Timer).currentCount;
         if(_loc2_ > vec.length)
         {
            (param1.target as Timer).stop();
            (param1.target as Timer).removeEventListener("timer",onFlyInTimer);
         }
         else
         {
            vec[_loc2_ - 1].visible = true;
            vec[_loc2_ - 1].appear();
            if(_loc2_ == vec.length)
            {
               (param1.target as Timer).stop();
               (param1.target as Timer).removeEventListener("timer",onFlyInTimer);
               vec[_loc2_ - 1].addEventListener("APPEAR_OVER",onFlyAnimationOver);
               vec = null;
            }
         }
      }
      
      private static function onFlyAnimationOver(param1:Event) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("REWARD_FLYIN_ANIMATION_OVER"));
         param1.target.removeEventListener("APPEAR_OVER",onFlyAnimationOver);
      }
      
      public static function shuffleAnimation(param1:Array) : void
      {
         var _loc3_:int = 0;
         vec = param1;
         if(vec.length == 0)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("REWARD_SHUFFLE_ANIMATION_OVER"));
            return;
         }
         positionArr = [];
         var _loc2_:int = (vec[0].x + vec[vec.length - 1].x) / 2;
         _loc3_ = 0;
         while(_loc3_ < vec.length)
         {
            positionArr[_loc3_] = vec[_loc3_].x;
            if(_loc3_ == 0)
            {
               TweenUtil.tweenTo(vec[_loc3_],0.5,{
                  "x":_loc2_,
                  "onComplete":onToMidOver
               });
            }
            else
            {
               TweenUtil.tweenTo(vec[_loc3_],0.5,{"x":_loc2_});
            }
            _loc3_++;
         }
      }
      
      private static function onToMidOver(param1:RewardItem) : void
      {
         var _loc3_:int = 1200 / vec.length;
         var _loc2_:Timer = new Timer(_loc3_);
         _loc2_.start();
         _loc2_.addEventListener("timer",onShuffleTimer);
      }
      
      private static function onShuffleTimer(param1:TimerEvent) : void
      {
         var _loc2_:* = 0;
         var _loc3_:int = 0;
         var _loc4_:int = (param1.target as Timer).currentCount;
         if(_loc4_ > vec.length)
         {
            (param1.target as Timer).stop();
            (param1.target as Timer).removeEventListener("timer",onShuffleTimer);
         }
         else
         {
            _loc2_ = 0;
            _loc3_ = vec.length - 1;
            while(_loc3_ >= 0)
            {
               if(!vec[_loc3_].isShuffling())
               {
                  _loc2_ = _loc3_;
                  break;
               }
               _loc3_--;
            }
            vec[_loc2_].shuffle();
            if(_loc4_ == vec.length)
            {
               (param1.target as Timer).stop();
               (param1.target as Timer).removeEventListener("timer",onShuffleTimer);
               vec[_loc2_].addEventListener("SHUFFLE_OVER",onShuffleAnimationOver);
            }
         }
      }
      
      private static function onShuffleAnimationOver(param1:Event) : void
      {
         var _loc2_:int = 0;
         (param1.target as RewardItem).removeEventListener("SHUFFLE_OVER",onShuffleAnimationOver);
         _loc2_ = 0;
         while(_loc2_ < vec.length)
         {
            if(_loc2_ == 0)
            {
               TweenUtil.tweenTo(vec[_loc2_],0.5,{
                  "x":positionArr[_loc2_],
                  "onComplete":onToOrigionOver
               });
            }
            else
            {
               TweenUtil.tweenTo(vec[_loc2_],0.5,{"x":positionArr[_loc2_]});
            }
            _loc2_++;
         }
         vec = null;
         positionArr = null;
      }
      
      private static function onToOrigionOver(param1:RewardItem) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("REWARD_SHUFFLE_ANIMATION_OVER"));
      }
   }
}

