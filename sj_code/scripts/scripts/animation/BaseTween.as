package animation
{
   import cfg.Global;
   import data.GameData;
   import data.PlayerData;
   import event.GameEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import utils.TweenMath;
   
   public class BaseTween extends EventDispatcher implements ITweenAnimation
   {
      
      protected var m_complete:Boolean;
      
      protected var m_startDelayTime:int;
      
      protected var m_target:Object;
      
      private var m_tweenType:int;
      
      private var m_tweenFun:Function;
      
      protected var m_property:String;
      
      private var m_orgValue:Number;
      
      private var m_toValue:Number;
      
      private var m_duration:int;
      
      protected var m_currentTime:int;
      
      protected var m_isStop:Boolean;
      
      private var m_isInitNow:Boolean = true;
      
      private var m_forceComplete:Boolean;
      
      private var m_forceProperty:Boolean;
      
      private var m_doAction:Boolean = true;
      
      private var m_isHitBlock:Boolean = false;
      
      private var m_hitBlockValue:int = 0;
      
      public function BaseTween(param1:Boolean = true)
      {
         super();
         this.m_isInitNow = param1;
      }
      
      public function set isInitNow(param1:Boolean) : void
      {
         this.m_isInitNow = param1;
      }
      
      public function set isHitBlock(param1:Boolean) : void
      {
         this.m_isHitBlock = param1;
      }
      
      public function set hitBlockValue(param1:int) : void
      {
         this.m_hitBlockValue = param1;
      }
      
      public function set doAction(param1:Boolean) : void
      {
         this.m_doAction = param1;
      }
      
      public function get doAction() : Boolean
      {
         return this.m_doAction;
      }
      
      public function get duration() : int
      {
         return this.m_duration;
      }
      
      public function set duration(param1:int) : void
      {
         this.m_duration = param1;
      }
      
      public function get forceComplete() : Boolean
      {
         return this.m_forceComplete;
      }
      
      public function set forceComplete(param1:Boolean) : void
      {
         this.m_forceComplete = param1;
      }
      
      public function set forceProperty(param1:Boolean) : void
      {
         this.m_forceProperty = param1;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function get tweenType() : int
      {
         return this.m_tweenType;
      }
      
      public function set tweenType(param1:int) : void
      {
         this.m_tweenType = param1;
      }
      
      public function get target() : Object
      {
         return this.m_target;
      }
      
      public function set target(param1:Object) : void
      {
         this.m_target = param1;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_complete)
         {
            return;
         }
         if(this.m_isStop)
         {
            return;
         }
         this.m_currentTime += param1;
         if(this.m_startDelayTime > this.m_currentTime)
         {
            return;
         }
         var _loc2_:Number = TweenMath.getMotionValue(this.m_tweenType,this.m_currentTime - this.m_startDelayTime,this.m_duration,this.m_toValue - this.m_orgValue);
         if(this.m_isHitBlock && this.m_hitBlockValue > 0 && (this.m_orgValue < this.m_toValue && this.m_orgValue + _loc2_ >= this.m_hitBlockValue - 50 || this.m_orgValue > this.m_toValue && this.m_orgValue + _loc2_ <= this.m_hitBlockValue + 50))
         {
            dispatchEvent(new Event(GameEvent.HURT_HIT_BLOCK));
            this.m_complete = true;
            return;
         }
         if(!this.m_forceProperty)
         {
            this.m_target[this.m_property] = this.m_orgValue + _loc2_;
            if(this.m_target is PlayerData && (this.m_target as PlayerData).id == GameData.g_id)
            {
               if(this.m_property == "x" || this.m_property == "y")
               {
                  Global.g_hasMoveMeByTween = true;
               }
            }
         }
         if(this.m_duration <= this.m_currentTime - this.m_startDelayTime)
         {
            if(!this.m_forceProperty)
            {
               this.forceToValue();
            }
            this.m_complete = true;
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      public function forceToComplete() : void
      {
         this.m_complete = true;
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      public function stop() : void
      {
         this.m_isStop = true;
      }
      
      public function resume() : void
      {
         this.m_isStop = false;
      }
      
      public function start(param1:Object, param2:String, param3:Number, param4:Number, param5:int, param6:int = 0) : void
      {
         this.m_target = param1;
         this.m_property = param2;
         this.m_orgValue = param3;
         this.m_toValue = param4;
         this.m_duration = param5;
         this.m_startDelayTime = param6;
         if(this.m_isInitNow)
         {
            this.m_target[param2] = param3;
         }
      }
      
      public function forceToValue() : void
      {
         this.m_target[this.m_property] = this.m_toValue;
      }
      
      public function clear() : void
      {
         this.m_tweenFun = null;
         this.m_target = null;
         this.m_property = null;
         this.m_currentTime = 0;
         this.m_complete = false;
         this.m_forceProperty = false;
      }
      
      public function destroy() : void
      {
         this.clear();
      }
   }
}

