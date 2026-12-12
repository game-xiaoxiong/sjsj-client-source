package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class EvadeBehavior implements IBehavior
   {
      
      protected var m_kTarget:IMotionEntity;
      
      protected var m_kFlee:FleeBehavior;
      
      protected var m_kPredictedTarget:Vector2D;
      
      public function EvadeBehavior()
      {
         super();
         this.m_kFlee = new FleeBehavior();
         this.m_kPredictedTarget = new Vector2D();
      }
      
      public function setTarget(param1:IMotionEntity) : void
      {
         this.m_kTarget = param1;
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         if(this.m_kTarget == null)
         {
            return;
         }
         var _loc2_:Number = param1.position.dist(this.m_kTarget.position) / param1.maxSpeed;
         this.m_kTarget.velocity.multiply(_loc2_,this.m_kPredictedTarget);
         this.m_kPredictedTarget.incrementBy(this.m_kTarget.position);
         this.m_kFlee.setTargetPosition(this.m_kPredictedTarget.x,this.m_kPredictedTarget.y);
         this.m_kFlee.execute(param1);
      }
      
      public function dispose() : void
      {
         this.m_kFlee.dispose();
         this.m_kFlee = null;
         this.m_kTarget = null;
      }
   }
}

