package ui.godcatch.behavior
{
   import flash.display.Sprite;
   
   public class Vehicle extends Sprite
   {
      
      public static const WRAP:String = "wrap";
      
      public static const BOUNCE:String = "bounce";
      
      protected var _edgeBehavior:String = "bounce";
      
      protected var _mass:Number = 1;
      
      protected var _maxSpeed:Number = 20;
      
      protected var _position:Vector2D;
      
      protected var _velocity:Vector2D;
      
      public function Vehicle()
      {
         super();
         _position = new Vector2D();
         _velocity = new Vector2D();
         draw();
      }
      
      protected function draw() : void
      {
         graphics.clear();
         graphics.lineStyle(0);
         graphics.moveTo(10,0);
         graphics.lineTo(-10,5);
         graphics.lineTo(-10,-5);
         graphics.lineTo(10,0);
      }
      
      public function update() : void
      {
         _velocity.truncate(_maxSpeed);
         _position = _position.add(_velocity);
         if(_edgeBehavior == "wrap")
         {
            wrap();
         }
         else if(_edgeBehavior == "bounce")
         {
            bounce();
         }
         x = position.x;
         y = position.y;
         rotation = _velocity.angle * 180 / 3.141592653589793;
      }
      
      private function bounce() : void
      {
         if(stage != null)
         {
            if(position.x > 800)
            {
               position.x = 800;
               velocity.x *= -1;
            }
            else if(position.x < 100)
            {
               position.x = 100;
               velocity.x *= -1;
            }
            if(position.y > 400)
            {
               position.y = 400;
               velocity.y *= -1;
            }
            else if(position.y < 50)
            {
               position.y = 50;
               velocity.y *= -1;
            }
         }
      }
      
      private function wrap() : void
      {
         if(stage != null)
         {
            if(position.x > stage.stageWidth)
            {
               position.x = 0;
            }
            if(position.x < 0)
            {
               position.x = stage.stageWidth;
            }
            if(position.y > stage.stageHeight)
            {
               position.y = 0;
            }
            if(position.y < 0)
            {
               position.y = stage.stageHeight;
            }
         }
      }
      
      public function set edgeBehavior(param1:String) : void
      {
         _edgeBehavior = param1;
      }
      
      public function get edgeBehavior() : String
      {
         return _edgeBehavior;
      }
      
      public function set mass(param1:Number) : void
      {
         _mass = param1;
      }
      
      public function get mass() : Number
      {
         return _mass;
      }
      
      public function set maxSpeed(param1:Number) : void
      {
         _maxSpeed = param1;
      }
      
      public function get maxSpeed() : Number
      {
         return _maxSpeed;
      }
      
      public function set position(param1:Vector2D) : void
      {
         _position = param1;
         x = _position.x;
         y = _position.y;
      }
      
      public function get position() : Vector2D
      {
         return _position;
      }
      
      public function set velocity(param1:Vector2D) : void
      {
         _velocity = param1;
      }
      
      public function get velocity() : Vector2D
      {
         return _velocity;
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
         _position.x = x;
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = param1;
         _position.y = y;
      }
   }
}

