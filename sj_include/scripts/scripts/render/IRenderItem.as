package render
{
   import animation.ITween;
   import flash.display.DisplayObjectContainer;
   
   public interface IRenderItem extends ITween
   {
      
      function set x(param1:Number) : void;
      
      function get x() : Number;
      
      function set y(param1:Number) : void;
      
      function get y() : Number;
      
      function set h(param1:Number) : void;
      
      function get h() : Number;
      
      function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void;
      
      function removeEffect(param1:int) : void;
      
      function get self() : DisplayObjectContainer;
      
      function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void;
      
      function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void;
   }
}

