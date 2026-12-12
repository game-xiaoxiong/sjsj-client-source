package animation.motion.entity
{
   import animation.motion.behavior.IBehavior;
   import animation.motion.behavior.IBehaviorEx;
   import animation.motion.ds.Vector2D;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import render.IRenderItem;
   
   public class Vehicle extends Sprite implements IMotionEntity, IRenderItem
   {
      
      public static const WRAP:String = "wrap";
      
      public static const BOUNCE:String = "bounce";
      
      protected var m_mass:Number = 1;
      
      protected var m_maxSpeed:Number = 10;
      
      protected var m_position:Vector2D;
      
      protected var m_velocity:Vector2D;
      
      protected var m_maxForce:Number = 10;
      
      protected var m_vctBehivaour:Vector.<IBehavior>;
      
      protected var m_steeringForce:Vector2D;
      
      protected var m_edgeBehavior:String = "bounce";
      
      public function Vehicle(param1:uint = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         this.m_position = new Vector2D();
         this.m_velocity = new Vector2D();
         this.m_velocity.length = param2;
         this.m_velocity.angle = param3;
         this.m_steeringForce = new Vector2D();
         this.m_steeringForce.length = param2 / 10;
         this.m_vctBehivaour = new Vector.<IBehavior>();
         this.draw(param1);
         this.rotation = this.m_velocity.angle * 180 / Math.PI;
      }
      
      public function set edgeBehavior(param1:String) : void
      {
         this.m_edgeBehavior = param1;
      }
      
      public function get edgeBehavior() : String
      {
         return this.m_edgeBehavior;
      }
      
      public function set mass(param1:Number) : void
      {
         this.m_mass = param1;
      }
      
      public function get mass() : Number
      {
         return this.m_mass;
      }
      
      public function set maxForce(param1:Number) : void
      {
         this.m_maxForce = param1;
      }
      
      public function get maxForce() : Number
      {
         return this.m_maxForce;
      }
      
      public function set maxSpeed(param1:Number) : void
      {
         this.m_maxSpeed = param1;
      }
      
      public function get maxSpeed() : Number
      {
         return this.m_maxSpeed;
      }
      
      public function set position(param1:Vector2D) : void
      {
         this.m_position = param1;
         this.x = this.m_position.x;
         this.y = this.m_position.y;
      }
      
      public function get position() : Vector2D
      {
         return this.m_position;
      }
      
      public function set velocity(param1:Vector2D) : void
      {
         this.m_velocity = param1;
      }
      
      public function get velocity() : Vector2D
      {
         return this.m_velocity;
      }
      
      public function set steeringForce(param1:Vector2D) : void
      {
         this.m_steeringForce = param1;
      }
      
      public function get steeringForce() : Vector2D
      {
         return this.m_steeringForce;
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
         this.m_position.x = param1;
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = param1;
         this.m_position.y = param1;
      }
      
      public function addBehaviour(param1:IBehavior) : void
      {
         if(this.m_vctBehivaour.indexOf(param1) < 0)
         {
            this.m_vctBehivaour.push(param1);
         }
      }
      
      public function removeBehaviour(param1:IBehavior) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:int = this.m_vctBehivaour.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _loc3_ = this.m_vctBehivaour.length - 1;
            this.m_vctBehivaour[_loc2_] = this.m_vctBehivaour[_loc3_];
            this.m_vctBehivaour.length = _loc3_;
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IBehavior = null;
         for each(_loc2_ in this.m_vctBehivaour)
         {
            if(_loc2_ is IBehaviorEx)
            {
               (_loc2_ as IBehaviorEx).beforeExecute(this);
            }
            _loc2_.execute(this);
         }
         if(this.m_edgeBehavior == WRAP)
         {
            this.wrap();
         }
         else if(this.m_edgeBehavior == BOUNCE)
         {
            this.bounce();
         }
         var _loc3_:Number = this.m_velocity.length;
         this.m_velocity.incrementBy(this.m_steeringForce);
         this.m_position.incrementBy(this.m_velocity);
         this.x = this.m_position.x;
         this.y = this.m_position.y;
         this.rotation = this.m_velocity.angle * 180 / Math.PI;
      }
      
      protected function draw(param1:uint) : void
      {
         graphics.clear();
         graphics.lineStyle(0,param1);
         graphics.moveTo(10,0);
         graphics.lineTo(-10,5);
         graphics.lineTo(-10,-5);
         graphics.lineTo(10,0);
      }
      
      private function bounce() : void
      {
         if(stage != null)
         {
            if(this.position.x > stage.stageWidth)
            {
               this.position.x = stage.stageWidth;
               this.velocity.x *= -1;
            }
            else if(this.position.x < 0)
            {
               this.position.x = 0;
               this.velocity.x *= -1;
            }
            if(this.position.y > stage.stageHeight)
            {
               this.position.y = stage.stageHeight;
               this.velocity.y *= -1;
            }
            else if(this.position.y < 0)
            {
               this.position.y = 0;
               this.velocity.y *= -1;
            }
         }
      }
      
      private function wrap() : void
      {
         if(stage != null)
         {
            if(this.position.x > stage.stageWidth)
            {
               this.position.x = 0;
            }
            if(this.position.x < 0)
            {
               this.position.x = stage.stageWidth;
            }
            if(this.position.y > stage.stageHeight)
            {
               this.position.y = 0;
            }
            if(this.position.y < 0)
            {
               this.position.y = stage.stageHeight;
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
   }
}

