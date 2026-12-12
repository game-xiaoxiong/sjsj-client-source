package control.map
{
   import control.load.IResetResource;
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.events.IEventDispatcher;
   
   public interface IScrollMap extends IResetResource, IEventDispatcher
   {
      
      function scroll(param1:Graphics, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean) : void;
      
      function set bitmapData(param1:BitmapData) : void;
      
      function destroy() : void;
   }
}

