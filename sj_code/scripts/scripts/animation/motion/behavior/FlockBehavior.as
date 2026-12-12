package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class FlockBehavior implements IBehavior
   {
      
      private var m_inSightDist:Number = 200;
      
      private var m_tooCloseDist:Number = 60;
      
      private var m_kFlee:FleeBehavior;
      
      private var m_kSeek:SeekBehavior;
      
      private var m_vctMotionEntites:Vector.<IMotionEntity>;
      
      public function FlockBehavior()
      {
         super();
         this.m_kFlee = new FleeBehavior();
         this.m_kSeek = new SeekBehavior();
         this.m_vctMotionEntites = new Vector.<IMotionEntity>();
      }
      
      public function set inSightDist(param1:Number) : void
      {
         this.m_inSightDist = param1;
      }
      
      public function get inSightDist() : Number
      {
         return this.m_inSightDist;
      }
      
      public function set tooCloseDist(param1:Number) : void
      {
         this.m_tooCloseDist = param1;
      }
      
      public function get tooCloseDist() : Number
      {
         return this.m_tooCloseDist;
      }
      
      public function addMotionEntity(param1:IMotionEntity) : void
      {
         if(this.m_vctMotionEntites.indexOf(param1) < 0)
         {
            this.m_vctMotionEntites.push(param1);
         }
      }
      
      public function removeMotionEntity(param1:IMotionEntity) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:int = this.m_vctMotionEntites.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _loc3_ = this.m_vctMotionEntites.length - 1;
            this.m_vctMotionEntites[_loc2_] = this.m_vctMotionEntites[_loc3_];
            this.m_vctMotionEntites.length = _loc3_;
         }
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         var _loc6_:IMotionEntity = null;
         var _loc2_:Vector2D = param1.velocity.clone();
         var _loc3_:Vector2D = new Vector2D();
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < this.m_vctMotionEntites.length)
         {
            _loc6_ = this.m_vctMotionEntites[_loc5_] as IMotionEntity;
            if(_loc6_ != param1 && this.inSight(param1,_loc6_))
            {
               _loc2_.incrementBy(_loc6_.velocity);
               _loc3_.incrementBy(_loc6_.position);
               if(this.tooClose(param1,_loc6_))
               {
                  this.m_kFlee.setTargetPosition(_loc6_.position.x,_loc6_.position.y);
                  this.m_kFlee.execute(param1);
               }
               _loc4_++;
            }
            _loc5_++;
         }
         if(_loc4_ > 0)
         {
            _loc2_.scaleBy(1 / _loc4_);
            _loc3_.scaleBy(1 / _loc4_);
            this.m_kSeek.setTargetPosition(_loc3_.x,_loc3_.y);
            this.m_kSeek.execute(param1);
            _loc2_.decrementBy(param1.velocity);
            param1.steeringForce.incrementBy(_loc2_);
         }
      }
      
      public function inSight(param1:IMotionEntity, param2:IMotionEntity) : Boolean
      {
         if(param1.position.dist(param2.position) > this.m_inSightDist)
         {
            return false;
         }
         var _loc3_:Vector2D = param1.velocity.clone().normalize();
         var _loc4_:Vector2D = new Vector2D();
         param2.position.subtract(param1.position,_loc4_);
         var _loc5_:Number = _loc4_.dotProd(_loc3_);
         if(_loc5_ < 0)
         {
            return false;
         }
         return true;
      }
      
      public function tooClose(param1:IMotionEntity, param2:IMotionEntity) : Boolean
      {
         return param1.position.dist(param2.position) < this.m_tooCloseDist;
      }
      
      public function dispose() : void
      {
         this.m_vctMotionEntites = null;
         this.m_kFlee.dispose();
         this.m_kFlee = null;
         this.m_kSeek.dispose();
         this.m_kSeek = null;
      }
   }
}

