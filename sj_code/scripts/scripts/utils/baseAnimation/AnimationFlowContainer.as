package utils.baseAnimation
{
   import utils.baseAnimation.animationItem.IAnimation;
   import utils.baseAnimation.flow.AnimationFlowItem;
   import utils.baseAnimation.flow.IFlow;
   
   public class AnimationFlowContainer extends AnimationFlowItem implements IFlowContainer
   {
      
      public static const MAX_FLOW_TYPE:int = 20;
      
      private var m_flowList:Array = [];
      
      private var m_currentType:int;
      
      public function AnimationFlowContainer()
      {
         super();
      }
      
      override public function start() : void
      {
         this.checkComplete();
      }
      
      override public function addNextFlowCondition(param1:int, param2:IFlow) : void
      {
         throw new Error("不支持在后面添加动画");
      }
      
      public function addFlow(param1:int, param2:IFlow) : void
      {
         if(!this.m_flowList[param1])
         {
            this.m_flowList[param1] = [];
         }
         (this.m_flowList[param1] as Array).push(param2);
      }
      
      override protected function checkComplete() : void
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
            this.playNextType();
         }
         _loc2_ = int(this.m_flowMap.size());
         if(_loc2_ > 0)
         {
            _loc1_ = false;
            return;
         }
         this.destroy();
      }
      
      private function playNextType() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = this.m_currentType;
         while(_loc1_ < this.m_flowList.length)
         {
            this.m_currentType = _loc1_;
            if(Boolean(this.m_flowList[_loc1_]))
            {
               this.playType(_loc1_);
               _loc2_ = int(this.m_flowMap.size());
               if(_loc2_ > 0)
               {
                  break;
               }
            }
            _loc1_++;
         }
      }
      
      private function playType(param1:int) : void
      {
         var _loc3_:IFlow = null;
         var _loc2_:Array = this.m_flowList[param1];
         this.m_flowList[param1] = null;
         for each(_loc3_ in _loc2_)
         {
            super.startFlow(_loc3_);
         }
      }
      
      override public function setAnimation(param1:IAnimation) : void
      {
      }
      
      override public function destroy() : void
      {
         this.m_flowList = null;
         super.destroy();
      }
   }
}

