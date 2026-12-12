package animation.motion.entity
{
   import animation.ITween;
   import animation.motion.behavior.IBehavior;
   import animation.motion.ds.Vector2D;
   
   public interface IMotionEntity extends ITween
   {
      
      function set mass(param1:Number) : void;
      
      function get mass() : Number;
      
      function set maxForce(param1:Number) : void;
      
      function get maxForce() : Number;
      
      function set maxSpeed(param1:Number) : void;
      
      function get maxSpeed() : Number;
      
      function set position(param1:Vector2D) : void;
      
      function get position() : Vector2D;
      
      function set velocity(param1:Vector2D) : void;
      
      function get velocity() : Vector2D;
      
      function set steeringForce(param1:Vector2D) : void;
      
      function get steeringForce() : Vector2D;
      
      function addBehaviour(param1:IBehavior) : void;
      
      function removeBehaviour(param1:IBehavior) : void;
   }
}

