package render.cell
{
   import data.ActionData;
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.events.IEventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public interface ICell extends IEventDispatcher
   {
      
      function set id(param1:int) : void;
      
      function get id() : int;
      
      function get currentFrame() : int;
      
      function get totalFrame() : int;
      
      function get stiff() : Boolean;
      
      function get jump() : Boolean;
      
      function get data() : ActionData;
      
      function set height(param1:int) : void;
      
      function get isDraw() : Boolean;
      
      function get framePassTime() : int;
      
      function set alpha(param1:Number) : void;
      
      function set filterType(param1:int) : void;
      
      function set offsetY(param1:Number) : void;
      
      function get bitmapData() : BitmapData;
      
      function set haloScale(param1:Number) : void;
      
      function get haloScale() : Number;
      
      function get matrix() : Matrix;
      
      function get graphics() : Graphics;
      
      function checkHitTest(param1:Point) : Boolean;
      
      function resetBitmapData() : void;
      
      function setProxyActionData() : void;
      
      function reset(param1:ActionData, param2:Boolean = false) : void;
      
      function render(param1:int, param2:int = 1, param3:Boolean = true) : void;
      
      function drawUp(param1:int = 1, param2:Boolean = true) : void;
      
      function drawDown(param1:int = 1, param2:Boolean = true, param3:int = 0) : void;
      
      function clear() : void;
      
      function destroy() : void;
   }
}

