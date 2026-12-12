package utils.baseAnimation
{
   import utils.baseAnimation.flow.IFlow;
   
   public interface IFlowContainer extends IFlow
   {
      
      function addFlow(param1:int, param2:IFlow) : void;
   }
}

