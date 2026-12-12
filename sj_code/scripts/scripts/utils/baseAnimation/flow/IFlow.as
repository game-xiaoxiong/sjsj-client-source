package utils.baseAnimation.flow
{
   import flash.events.IEventDispatcher;
   
   public interface IFlow extends IEventDispatcher
   {
      
      function start() : void;
      
      function destroy() : void;
      
      function get complete() : Boolean;
   }
}

