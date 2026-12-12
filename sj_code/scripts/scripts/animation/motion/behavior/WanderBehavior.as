package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class WanderBehavior implements IBehavior
   {
      
      protected var m_wanderAngle:Number = 0;
      
      protected var m_wanderDistance:Number = 10;
      
      protected var m_wanderRadius:Number = 50;
      
      protected var m_wanderRange:Number = 1;
      
      protected var m_offset:Vector2D;
      
      public function WanderBehavior()
      {
         super();
         this.m_offset = new Vector2D();
      }
      
      public function set wanderDistance(param1:Number) : void
      {
         this.m_wanderDistance = param1;
      }
      
      public function get wanderDistance() : Number
      {
         return this.m_wanderDistance;
      }
      
      public function set wanderRadius(param1:Number) : void
      {
         this.m_wanderRadius = param1;
      }
      
      public function get wanderRadius() : Number
      {
         return this.m_wanderRadius;
      }
      
      public function set wanderRange(param1:Number) : void
      {
         this.m_wanderRange = param1;
      }
      
      public function get wanderRange() : Number
      {
         return this.m_wanderRange;
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         var _loc2_:Vector2D = param1.velocity.clone().normalize().scaleBy(this.m_wanderDistance);
         var _loc3_:Vector2D = new Vector2D();
         _loc3_.length = this.m_wanderRadius;
         _loc3_.angle = this.m_wanderAngle;
         this.m_wanderAngle += (Math.random() - 0.5) * this.m_wanderRange;
         _loc2_.incrementBy(_loc3_);
         param1.velocity = _loc2_.normalize().scaleBy(this.m_wanderDistance);
      }
      
      public function dispose() : void
      {
      }
   }
}

