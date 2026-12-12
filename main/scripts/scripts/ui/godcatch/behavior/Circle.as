package ui.godcatch.behavior
{
   import flash.display.Sprite;
   
   public class Circle extends Sprite
   {
      
      private var _radius:Number;
      
      private var _color:uint;
      
      public function Circle(param1:Number, param2:uint = 0)
      {
         super();
         _radius = param1;
         _color = param2;
         graphics.lineStyle(0,_color);
         graphics.drawCircle(0,0,_radius);
      }
      
      public function get radius() : Number
      {
         return _radius;
      }
      
      public function get position() : Vector2D
      {
         return new Vector2D(x,y);
      }
   }
}

