package control.activity
{
   import flash.events.IEventDispatcher;
   import module.IModule;
   
   public interface ItanabataControl extends IModule, IEventDispatcher
   {
      
      function openDrums() : void;
      
      function closeDrums() : void;
      
      function openExchange() : void;
      
      function closeExchange() : void;
   }
}

