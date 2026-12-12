package animation.motion
{
   import animation.ITween;
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   import control.TweenControl;
   
   public class MotionManager implements ITween
   {
      
      private static var g_instance:MotionManager;
      
      private var m_vctMotion_ref:Vector.<IMotionEntity>;
      
      private var m_vctMotion:Vector.<IMotionEntity>;
      
      public function MotionManager()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         TweenControl.getInstance().addTween(this);
         this.m_vctMotion = new Vector.<IMotionEntity>();
         this.m_vctMotion_ref = new Vector.<IMotionEntity>();
      }
      
      public static function getInstance() : MotionManager
      {
         if(Boolean(g_instance))
         {
            return g_instance;
         }
         g_instance = new MotionManager();
         return g_instance;
      }
      
      public function addMotionEntity(param1:IMotionEntity) : void
      {
         if(this.m_vctMotion_ref.indexOf(param1) < 0)
         {
            this.m_vctMotion_ref.push(param1);
         }
      }
      
      public function removeMotionEntity(param1:IMotionEntity) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:int = this.m_vctMotion_ref.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _loc3_ = this.m_vctMotion_ref.length - 1;
            this.m_vctMotion_ref[_loc2_] = this.m_vctMotion_ref[_loc3_];
            this.m_vctMotion_ref.length = _loc3_;
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IMotionEntity = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc7_:Vector2D = null;
         _loc3_ = int(this.m_vctMotion_ref.length);
         if(this.m_vctMotion.length < _loc3_)
         {
            this.m_vctMotion.length = _loc3_;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = this.m_vctMotion_ref[_loc4_];
            this.m_vctMotion[_loc4_] = _loc2_;
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = this.m_vctMotion[_loc4_];
            _loc5_ = _loc2_.velocity;
            _loc6_ = _loc2_.position;
            _loc7_ = _loc2_.steeringForce;
            _loc7_.truncate(_loc2_.maxForce);
            _loc7_.scaleBy(_loc2_.mass);
            _loc5_.incrementBy(_loc7_);
            _loc7_.zero();
            _loc5_.truncate(_loc2_.maxSpeed);
            _loc6_.incrementBy(_loc5_);
            _loc2_.refresh(param1);
            this.m_vctMotion[_loc4_] = null;
            _loc4_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

