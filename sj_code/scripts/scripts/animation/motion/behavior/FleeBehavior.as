package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class FleeBehavior implements IBehavior
   {
      
      private var m_kTarget:Vector2D;
      
      private var m_kDediredVelocity:Vector2D;
      
      public function FleeBehavior()
      {
         super();
         this.m_kTarget = new Vector2D();
         this.m_kDediredVelocity = new Vector2D();
      }
      
      public function setTargetPosition(param1:Number, param2:Number) : void
      {
         this.m_kTarget.x = param1;
         this.m_kTarget.y = param2;
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         this.m_kTarget.subtract(param1.position,this.m_kDediredVelocity);
         this.m_kDediredVelocity.normalize();
         this.m_kDediredVelocity.scaleBy(param1.maxSpeed);
         this.m_kDediredVelocity.decrementBy(param1.velocity);
         param1.steeringForce.decrementBy(this.m_kDediredVelocity);
      }
      
      public function dispose() : void
      {
         this.m_kTarget = null;
      }
   }
}

