package control.tip
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public interface ITipable
   {
      
      function get tipWidth() : int;
      
      function get textXY() : Point;
      
      function get tipContent() : String;
      
      function get tipImgs() : Array;
      
      function get target() : DisplayObject;
      
      function get direction() : int;
      
      function get delay() : int;
      
      function get isDynamic() : Boolean;
      
      function refresh(param1:int) : void;
      
      function get tipType() : int;
   }
}

