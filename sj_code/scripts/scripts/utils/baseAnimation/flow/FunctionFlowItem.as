package utils.baseAnimation.flow
{
   import flash.events.EventDispatcher;
   import utils.baseAnimation.event.FlowEvent;
   
   public class FunctionFlowItem extends EventDispatcher implements IFlow
   {
      
      private var m_functionVec:Vector.<Function>;
      
      private var m_complete:Boolean = false;
      
      public function FunctionFlowItem()
      {
         super();
      }
      
      public function pushFunction(param1:Function) : void
      {
         if(!this.m_functionVec)
         {
            this.m_functionVec = new Vector.<Function>();
         }
         this.m_functionVec.push(param1);
      }
      
      public function start() : void
      {
         var _loc1_:Function = null;
         for each(_loc1_ in this.m_functionVec)
         {
            _loc1_();
         }
         this.destroy();
      }
      
      public function destroy() : void
      {
         this.m_complete = true;
         this.dispatchEvent(new FlowEvent(FlowEvent.COMPLETE));
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
   }
}

