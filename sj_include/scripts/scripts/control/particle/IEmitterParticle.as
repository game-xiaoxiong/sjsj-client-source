package control.particle
{
   import animation.ITween;
   import flash.display.DisplayObjectContainer;
   
   public interface IEmitterParticle extends ITween
   {
      
      function get x() : Number;
      
      function set x(param1:Number) : void;
      
      function get y() : Number;
      
      function set y(param1:Number) : void;
      
      function reset(param1:DataEmitter, param2:DisplayObjectContainer, param3:int, param4:int) : void;
   }
}

