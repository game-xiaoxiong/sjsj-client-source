package animation.motion.behavior
{
   import animation.motion.ds.Vector2D;
   import animation.motion.entity.IMotionEntity;
   
   public class FollowPathBehavior implements IBehavior
   {
      
      private var m_iPathIndex:int;
      
      private var m_dPathThreshold:Number = 20;
      
      private var m_bLoop:Boolean = false;
      
      private var m_vctPath:Vector.<Vector2D>;
      
      private var m_kArrive:ArriveBehavior;
      
      private var m_kSeek:SeekBehavior;
      
      public function FollowPathBehavior()
      {
         super();
         this.m_vctPath = new Vector.<Vector2D>();
         this.m_kArrive = new ArriveBehavior();
         this.m_kSeek = new SeekBehavior();
      }
      
      public function set loop(param1:Boolean) : void
      {
         this.m_bLoop = param1;
      }
      
      public function get loop() : Boolean
      {
         return this.m_bLoop;
      }
      
      public function set pathIndex(param1:int) : void
      {
         this.m_dPathThreshold = param1;
      }
      
      public function get pathIndex() : int
      {
         return this.m_dPathThreshold;
      }
      
      public function set pathThreshold(param1:Number) : void
      {
         this.m_dPathThreshold = param1;
      }
      
      public function get pathThreshold() : Number
      {
         return this.m_dPathThreshold;
      }
      
      public function addWayPoint(param1:Vector2D) : void
      {
         this.m_vctPath.push(param1);
      }
      
      public function execute(param1:IMotionEntity) : void
      {
         if(this.m_iPathIndex >= this.m_vctPath.length)
         {
            return;
         }
         var _loc2_:Vector2D = this.m_vctPath[this.m_iPathIndex];
         if(_loc2_ == null)
         {
            return;
         }
         if(param1.position.dist(_loc2_) < this.m_dPathThreshold)
         {
            if(this.m_iPathIndex >= this.m_vctPath.length - 1)
            {
               if(this.m_bLoop)
               {
                  this.m_iPathIndex = 0;
               }
            }
            else
            {
               ++this.m_iPathIndex;
            }
         }
         if(this.m_iPathIndex >= this.m_vctPath.length - 1 && !this.m_bLoop)
         {
            this.m_kArrive.setTargetPosition(_loc2_.x,_loc2_.y);
            this.m_kArrive.execute(param1);
         }
         else
         {
            this.m_kSeek.setTargetPosition(_loc2_.x,_loc2_.y);
            this.m_kSeek.execute(param1);
         }
      }
      
      public function dispose() : void
      {
         this.m_kSeek.dispose();
         this.m_kSeek = null;
         this.m_kArrive.dispose();
         this.m_kArrive = null;
         this.m_vctPath = null;
      }
   }
}

