package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class ArriveBehavior implements IBehavior
   {
      
      private var m_kTargetPosition:Vector2D;
      
      private var m_kDediredVelocity:Vector2D;
      
      protected var m_arrivalThreshold:Number = 10;
      
      public function ArriveBehavior()
      {
         super();
         this.m_kTargetPosition = new Vector2D();
         this.m_kDediredVelocity = new Vector2D();
      }
      
      public function setTargetPosition(param1:Number, param2:Number) : void
      {
         this.m_kTargetPosition.x = param1;
         this.m_kTargetPosition.y = param2;
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         this.m_kTargetPosition.subtract(param1.position,this.m_kDediredVelocity);
         this.m_kDediredVelocity.normalize();
         var _loc2_:Number = param1.position.dist(this.m_kTargetPosition);
         if(_loc2_ > this.m_arrivalThreshold)
         {
            this.m_kDediredVelocity.scaleBy(param1.maxSpeed);
         }
         else
         {
            this.m_kDediredVelocity.scaleBy(param1.maxSpeed * _loc2_ / this.m_arrivalThreshold);
         }
         this.m_kDediredVelocity.decrementBy(param1.velocity);
         param1.steeringForce.incrementBy(this.m_kDediredVelocity);
      }
      
      public function dispose() : void
      {
      }
   }
}

