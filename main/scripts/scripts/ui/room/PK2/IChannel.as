package ui.room.PK2
{
   import flash.events.IEventDispatcher;
   
   public interface IChannel extends IEventDispatcher
   {
      
      function get myChannel() : int;
      
      function set myChannel(param1:int) : void;
      
      function toChannel(param1:int) : void;
      
      function update() : void;
   }
}

