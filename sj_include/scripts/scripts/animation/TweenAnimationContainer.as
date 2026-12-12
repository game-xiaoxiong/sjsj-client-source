package animation
{
   public class TweenAnimationContainer
   {
      
      private var m_animationVec:Vector.<ITweenAnimation>;
      
      public function TweenAnimationContainer()
      {
         super();
         this.m_animationVec = new Vector.<ITweenAnimation>();
      }
      
      public function addAnimation(param1:ITweenAnimation) : void
      {
         this.m_animationVec.push(param1);
      }
      
      public function clear() : void
      {
         var _loc1_:ITweenAnimation = null;
         for each(_loc1_ in this.m_animationVec)
         {
            _loc1_.destroy();
         }
         this.m_animationVec.length = 0;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ITweenAnimation = null;
         for each(_loc2_ in this.m_animationVec)
         {
            _loc2_.refresh(param1);
         }
      }
   }
}

