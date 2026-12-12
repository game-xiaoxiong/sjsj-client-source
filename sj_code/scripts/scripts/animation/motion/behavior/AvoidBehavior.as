package animation.motion.behavior
{
   import animation.motion.MotionObjectPool;
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class AvoidBehavior implements IBehavior
   {
      
      private var m_vctAvoidEntities:Vector.<IAvoidEntity>;
      
      private var m_dAvoidDistance:Number = 300;
      
      private var m_dAvoidBuffer:Number = 20;
      
      public function AvoidBehavior()
      {
         super();
      }
      
      public function set avoidDistance(param1:Number) : void
      {
         this.m_dAvoidDistance = param1;
      }
      
      public function get avoidDistance() : Number
      {
         return this.m_dAvoidDistance;
      }
      
      public function set avoidBuffer(param1:Number) : void
      {
         this.m_dAvoidBuffer = param1;
      }
      
      public function get avoidBuffer() : Number
      {
         return this.m_dAvoidBuffer;
      }
      
      public function setAvoidEntity(param1:Vector.<IAvoidEntity>) : void
      {
         this.m_vctAvoidEntities = param1;
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         var _loc8_:Number = NaN;
         var _loc11_:IAvoidEntity = null;
         var _loc12_:Number = NaN;
         if(this.m_vctAvoidEntities == null)
         {
            return;
         }
         var _loc2_:Vector2D = MotionObjectPool.getObject(Vector2D);
         var _loc3_:Vector2D = MotionObjectPool.getObject(Vector2D);
         var _loc4_:Vector2D = MotionObjectPool.getObject(Vector2D);
         var _loc5_:Vector2D = MotionObjectPool.getObject(Vector2D);
         var _loc6_:Vector2D = MotionObjectPool.getObject(Vector2D);
         var _loc7_:Vector2D = MotionObjectPool.getObject(Vector2D);
         var _loc9_:uint = this.m_vctAvoidEntities.length;
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_)
         {
            _loc11_ = this.m_vctAvoidEntities[_loc10_];
            param1.velocity.clone(_loc2_);
            _loc2_.normalize();
            _loc11_.position.subtract(param1.position,_loc3_);
            _loc12_ = _loc3_.dotProd(_loc2_);
            if(_loc12_ > 0)
            {
               _loc2_.multiply(this.m_dAvoidDistance,_loc4_);
               _loc2_.multiply(_loc12_,_loc5_);
               _loc5_.subtract(_loc3_,_loc6_);
               _loc8_ = _loc6_.length;
               if(_loc8_ < _loc11_.radius + this.m_dAvoidBuffer && _loc5_.length < _loc4_.length)
               {
                  _loc2_.multiply(param1.maxSpeed,_loc7_);
                  _loc7_.angle += _loc3_.sign(param1.velocity) * Math.PI * 0.5;
                  _loc7_.scaleBy(1 - _loc5_.length / _loc4_.length);
                  param1.steeringForce.add(_loc7_,param1.steeringForce);
                  param1.velocity.scaleBy(_loc5_.length / _loc4_.length);
               }
            }
            _loc10_++;
         }
         MotionObjectPool.recycleObject(_loc2_);
         MotionObjectPool.recycleObject(_loc3_);
         MotionObjectPool.recycleObject(_loc4_);
         MotionObjectPool.recycleObject(_loc5_);
         MotionObjectPool.recycleObject(_loc6_);
         MotionObjectPool.recycleObject(_loc7_);
      }
      
      public function dispose() : void
      {
         this.m_vctAvoidEntities = null;
      }
   }
}

