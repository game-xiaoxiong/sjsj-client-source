package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class SeekBehavior implements IBehavior
   {
      
      private var m_kMotionEntity:IMotionEntity;
      
      private var m_kTarget:Vector2D;
      
      private var m_kDediredVelocity:Vector2D;
      
      private var m_getFunc:Function;
      
      public function SeekBehavior()
      {
         super();
         this.m_kTarget = new Vector2D();
         this.m_kDediredVelocity = new Vector2D();
      }
      
      public function setGetTargetCallBack(param1:Function) : void
      {
         this.m_getFunc = param1;
      }
      
      public function setTargetPosition(param1:Number, param2:Number) : void
      {
         this.m_kTarget.x = param1;
         this.m_kTarget.y = param2;
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         this.m_kTarget = this.m_getFunc(param1);
         var _loc2_:Number = param1.steeringForce.length;
         this.m_kTarget.subtract(param1.position,param1.steeringForce);
         param1.steeringForce = param1.steeringForce.normalize().scaleBy(_loc2_);
      }
      
      public function dispose() : void
      {
         this.m_kTarget = null;
      }
   }
}

