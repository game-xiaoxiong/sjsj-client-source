package animation
{
   public interface ITweenAnimation extends ITween
   {
      
      function get target() : Object;
      
      function set tweenType(param1:int) : void;
      
      function get duration() : int;
      
      function set duration(param1:int) : void;
      
      function forceToValue() : void;
      
      function start(param1:Object, param2:String, param3:Number, param4:Number, param5:int, param6:int = 0) : void;
      
      function stop() : void;
      
      function resume() : void;
      
      function forceToComplete() : void;
      
      function set forceProperty(param1:Boolean) : void;
      
      function get forceComplete() : Boolean;
      
      function set forceComplete(param1:Boolean) : void;
      
      function set doAction(param1:Boolean) : void;
      
      function get doAction() : Boolean;
      
      function set isHitBlock(param1:Boolean) : void;
      
      function set hitBlockValue(param1:int) : void;
      
      function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void;
      
      function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void;
   }
}

