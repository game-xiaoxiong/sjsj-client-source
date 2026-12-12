package utils.easing
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class TweenUtil
   {
      
      private static var gs_mapEffects:Dictionary = new Dictionary();
      
      private var target:Object;
      
      private var duration:Number = 0;
      
      private var afterDurationSleepTime:Number = 0;
      
      private var currentTime:Number = 0;
      
      private var ease:Function;
      
      private var onStart:Function;
      
      private var onUpdate:Function;
      
      private var onComplete:Function;
      
      private var fromValues:Object = {};
      
      private var toValues:Object = {};
      
      private var started:Boolean = false;
      
      private var paused:Boolean = false;
      
      public function TweenUtil(param1:Object, param2:Number, param3:Object, param4:Number)
      {
         super();
         if(!param3)
         {
            param3 = {};
         }
         this.target = param1;
         this.currentTime = 0;
         this.parseParams(param2,param3,param4);
         gs_mapEffects[this.target] = this;
      }
      
      public static function tweenTo(param1:Object, param2:Number, param3:Object, param4:Number = 0) : TweenUtil
      {
         var _loc5_:TweenUtil = null;
         if(hasTween(param1))
         {
            _loc5_ = gs_mapEffects[param1] as TweenUtil;
            _loc5_.parseParams(param2,param3,param4);
            return _loc5_;
         }
         return new TweenUtil(param1,param2,param3,param4);
      }
      
      public static function hasTween(param1:Object) : Boolean
      {
         return gs_mapEffects[param1] != null;
      }
      
      private static function getTween(param1:Object) : TweenUtil
      {
         return gs_mapEffects[param1] as TweenUtil;
      }
      
      public static function pauseTween(param1:Object, param2:Boolean = true) : void
      {
         var _loc3_:TweenUtil = null;
         for each(_loc3_ in gs_mapEffects)
         {
            if(_loc3_.target == param1)
            {
               _loc3_.paused = true;
            }
         }
         if(param2)
         {
            UpdateTween();
         }
      }
      
      public static function continueTween(param1:Object) : void
      {
         var _loc2_:TweenUtil = null;
         for each(_loc2_ in gs_mapEffects)
         {
            if(_loc2_.target == param1)
            {
               _loc2_.paused = false;
            }
         }
      }
      
      public static function removeTween(param1:Object, param2:Boolean = true) : void
      {
         var _loc3_:TweenUtil = null;
         if(hasTween(param1))
         {
            _loc3_ = gs_mapEffects[param1] as TweenUtil;
            if(param2)
            {
               _loc3_.duration = 0;
               UpdateTween();
            }
            delete gs_mapEffects[param1];
         }
      }
      
      public static function removeAllTween(param1:Boolean = true) : void
      {
         var _loc2_:TweenUtil = null;
         if(param1)
         {
            for each(_loc2_ in gs_mapEffects)
            {
               _loc2_.duration = 0;
            }
            UpdateTween();
         }
         else
         {
            gs_mapEffects = new Dictionary();
         }
      }
      
      public static function UpdateTween(param1:Number = 0) : void
      {
         var _loc2_:TweenUtil = null;
         for each(_loc2_ in gs_mapEffects)
         {
            _loc2_.update(param1);
         }
      }
      
      private static function updateValue(param1:*, param2:String, param3:*) : void
      {
         var _loc4_:DisplayObject = param1 as DisplayObject;
         switch(param2)
         {
            case "autoAlpha":
               _loc4_.alpha = param3;
               _loc4_.visible = param3 > 0;
               break;
            default:
               param1[param2] = param3;
         }
      }
      
      private static function calculateValue(param1:TweenUtil, param2:Number, param3:String) : *
      {
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:* = param1.fromValues[param3];
         var _loc5_:* = param1.toValues[param3];
         if(_loc4_ is Point)
         {
            return new Point(param1.ease(param2,_loc4_.x,_loc5_.x - _loc4_.x,param1.duration),param1.ease(param2,_loc4_.y,_loc5_.y - _loc4_.y,param1.duration));
         }
         if(_loc4_ is Rectangle)
         {
            return new Rectangle(param1.ease(param2,_loc4_.x,_loc5_.x - _loc4_.x,param1.duration),param1.ease(param2,_loc4_.y,_loc5_.y - _loc4_.y,param1.duration),param1.ease(param2,_loc4_.width,_loc5_.width - _loc4_.width,param1.duration),param1.ease(param2,_loc4_.height,_loc5_.height - _loc4_.height,param1.duration));
         }
         if(_loc4_ is Array)
         {
            _loc6_ = [];
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc6_.push(param1.ease(param2,_loc4_[_loc7_],_loc5_[_loc7_] - _loc4_[_loc7_],param1.duration));
               _loc7_++;
            }
            return _loc6_;
         }
         return param1.ease(param2,_loc4_,_loc5_ - _loc4_,param1.duration);
      }
      
      private function parseParams(param1:Number, param2:Object, param3:Number) : void
      {
         var _loc4_:String = null;
         this.duration = param1;
         this.currentTime = 0;
         this.afterDurationSleepTime = param3;
         for(_loc4_ in param2)
         {
            switch(_loc4_)
            {
               case "ease":
               case "onStart":
               case "onUpdate":
               case "onComplete":
                  this[_loc4_] = param2[_loc4_];
                  break;
               case "delay":
                  this.currentTime = -param2[_loc4_];
                  break;
               case "autoAlpha":
                  this.fromValues[_loc4_] = (this.target as DisplayObject).alpha;
                  this.toValues[_loc4_] = param2[_loc4_];
                  break;
               default:
                  this.fromValues[_loc4_] = this.target[_loc4_];
                  this.toValues[_loc4_] = param2[_loc4_];
            }
         }
         if(this.ease == null)
         {
            this.ease = Linear.easeOut;
         }
      }
      
      public function update(param1:Number = 0) : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         var _loc4_:* = undefined;
         if(this.paused)
         {
            return;
         }
         this.currentTime += param1;
         if(this.currentTime < 0)
         {
            return;
         }
         if(!this.started)
         {
            this.started = true;
            if(this.onStart != null)
            {
               this.onStart(this.target);
            }
         }
         if(this.currentTime >= this.duration)
         {
            for(_loc2_ in this.toValues)
            {
               updateValue(this.target,_loc2_,this.toValues[_loc2_]);
            }
         }
         else
         {
            for(_loc2_ in this.toValues)
            {
               _loc3_ = this.currentTime;
               _loc4_ = calculateValue(this,_loc3_,_loc2_);
               updateValue(this.target,_loc2_,_loc4_);
            }
         }
         if(this.onUpdate != null)
         {
            this.onUpdate(this.currentTime / this.duration,this.target);
         }
         if(this.currentTime >= this.duration + this.afterDurationSleepTime)
         {
            delete gs_mapEffects[this.target];
            if(this.onComplete != null)
            {
               this.onComplete(this.target);
            }
         }
      }
   }
}

