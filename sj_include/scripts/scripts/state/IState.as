package state
{
   import flash.events.IEventDispatcher;
   
   public interface IState extends IEventDispatcher
   {
      
      function enter() : void;
      
      function exit() : void;
   }
}

