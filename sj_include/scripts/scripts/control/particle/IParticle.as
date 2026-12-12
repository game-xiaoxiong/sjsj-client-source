package control.particle
{
   import flash.display.DisplayObject;
   
   public interface IParticle
   {
      
      function get x() : Number;
      
      function set x(param1:Number) : void;
      
      function get y() : Number;
      
      function set y(param1:Number) : void;
      
      function get lifeSpan() : int;
      
      function set lifeSpan(param1:int) : void;
      
      function get speedX() : Number;
      
      function set speedX(param1:Number) : void;
      
      function get speedY() : Number;
      
      function set speedY(param1:Number) : void;
      
      function get self() : DisplayObject;
      
      function get visible() : Boolean;
      
      function set visible(param1:Boolean) : void;
   }
}

