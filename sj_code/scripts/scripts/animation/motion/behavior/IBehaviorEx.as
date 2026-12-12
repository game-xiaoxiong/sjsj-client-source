package animation.motion.behavior
{
   import animation.motion.entity.IMotionEntity;
   
   public interface IBehaviorEx extends IBehavior
   {
      
      function beforeExecute(param1:IMotionEntity) : void;
   }
}

