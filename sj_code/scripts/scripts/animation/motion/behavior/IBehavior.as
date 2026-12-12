package animation.motion.behavior
{
   import animation.motion.entity.IMotionEntity;
   
   public interface IBehavior
   {
      
      function execute(param1:IMotionEntity) : void;
   }
}

