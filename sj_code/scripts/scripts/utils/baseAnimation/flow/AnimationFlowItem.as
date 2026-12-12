package utils.baseAnimation.flow
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import utils.HashMap;
   import utils.baseAnimation.animationItem.IAnimation;
   import utils.baseAnimation.event.AnimationEvent;
   import utils.baseAnimation.event.FlowEvent;
   
   public class AnimationFlowItem extends EventDispatcher implements IFlow
   {
      
      protected var m_animation:IAnimation;
      
      protected var m_nextClassConditionArr:Array;
      
      protected var m_flowMap:HashMap;
      
      protected var m_complete:Boolean = false;
      
      public function AnimationFlowItem()
      {
         super();
         this.m_nextClassConditionArr = [];
         this.m_flowMap = new HashMap();
      }
      
      public function setAnimation(param1:IAnimation) : void
      {
         this.m_animation = param1;
      }
      
      public function addNextFlowCondition(param1:int, param2:IFlow) : void
      {
         if(!this.m_nextClassConditionArr[param1])
         {
            this.m_nextClassConditionArr[param1] = [];
         }
         (this.m_nextClassConditionArr[param1] as Array).push(param2);
      }
      
      public function checkConditionArr(param1:AnimationEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:IFlow = null;
         if(param1.type == AnimationEvent.CHANGE)
         {
            _loc2_ = this.m_nextClassConditionArr[param1.changeCount];
         }
         else
         {
            _loc2_ = this.m_nextClassConditionArr[-1];
         }
         for each(_loc3_ in _loc2_)
         {
            this.startFlow(_loc3_);
         }
      }
      
      protected function startFlow(param1:IFlow) : void
      {
         param1.start();
         if(!param1.complete)
         {
            this.m_flowMap.put(param1,param1);
            param1.addEventListener(FlowEvent.COMPLETE,this.onFlowComplete);
         }
      }
      
      public function start() : void
      {
         if(Boolean(this.m_animation))
         {
            this.m_animation.start();
            this.m_animation.addEventListener(AnimationEvent.CHANGE,this.onCheckEvent);
            this.m_animation.addEventListener(AnimationEvent.STOP,this.onCheckEvent);
         }
         else
         {
            this.destroy();
         }
      }
      
      private function onCheckEvent(param1:AnimationEvent) : void
      {
         this.checkConditionArr(param1);
         if(param1.type == AnimationEvent.STOP)
         {
            this.m_animation.destroy();
         }
         this.checkComplete();
      }
      
      private function onFlowComplete(param1:FlowEvent) : void
      {
         var _loc2_:IFlow = param1.target as IFlow;
         _loc2_.removeEventListener(FlowEvent.COMPLETE,this.onFlowComplete);
         _loc2_.destroy();
         this.m_flowMap.remove(_loc2_);
         this.checkComplete();
      }
      
      protected function checkComplete() : void
      {
         var _loc1_:Boolean = true;
         if(Boolean(this.m_animation) && !this.m_animation.complete)
         {
            _loc1_ = false;
            return;
         }
         var _loc2_:int = int(this.m_flowMap.size());
         if(_loc2_ > 0)
         {
            _loc1_ = false;
            return;
         }
         if(_loc1_)
         {
            this.destroy();
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:Dictionary = null;
         var _loc2_:IFlow = null;
         if(Boolean(this.m_flowMap))
         {
            _loc1_ = this.m_flowMap.content;
            for each(_loc2_ in _loc1_)
            {
               _loc2_.removeEventListener(FlowEvent.COMPLETE,this.onFlowComplete);
               _loc2_.destroy();
            }
            this.m_flowMap = null;
         }
         this.m_nextClassConditionArr = null;
         if(Boolean(this.m_animation))
         {
            this.m_animation.removeEventListener(AnimationEvent.CHANGE,this.onCheckEvent);
            this.m_animation.removeEventListener(AnimationEvent.STOP,this.onCheckEvent);
            this.m_animation.destroy();
            this.m_animation = null;
         }
         this.m_complete = true;
         this.dispatchEvent(new FlowEvent(FlowEvent.COMPLETE));
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
   }
}

