package utils.baseAnimation.animationItem
{
   import flash.events.IEventDispatcher;
   
   public interface IAnimation extends IEventDispatcher
   {
      
      function start() : void;
      
      function get complete() : Boolean;
      
      function destroy() : void;
   }
}

