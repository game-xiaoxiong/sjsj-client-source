package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class PursueBehavior implements IBehavior
   {
      
      protected var m_kTarget:IMotionEntity;
      
      protected var m_kSeekBehavior:SeekBehavior;
      
      protected var m_predictedTarget:Vector2D;
      
      public function PursueBehavior()
      {
         super();
         this.m_kSeekBehavior = new SeekBehavior();
         this.m_predictedTarget = new Vector2D();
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
         this.m_kTarget.velocity.multiply(_loc2_,this.m_predictedTarget);
         this.m_predictedTarget.incrementBy(this.m_kTarget.position);
         this.m_kSeekBehavior.setTargetPosition(this.m_predictedTarget.x,this.m_predictedTarget.y);
         this.m_kSeekBehavior.execute(param1);
      }
      
      public function dispose() : void
      {
         this.m_kSeekBehavior.dispose();
         this.m_kSeekBehavior = null;
         this.m_kTarget = null;
      }
   }
}

