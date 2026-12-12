package control.render
{
   import animation.ITween;
   import control.catchCat.CatchCatCheck;
   import utils.HashMap;
   
   public class AbsRenderContainer implements IRenderContainer
   {
      
      private var m_renderItems:HashMap;
      
      private var m_speedBackUp:Number = -0.022732439190725165;
      
      private var m_speed:Number = 1;
      
      public function AbsRenderContainer()
      {
         super();
         m_renderItems = new HashMap();
      }
      
      private function get speed() : Number
      {
         if(m_speed / 43.99 != -m_speedBackUp)
         {
            CatchCatCheck.checkoutOther("修改系统速度");
            return -m_speedBackUp * 43.99;
         }
         return m_speed;
      }
      
      private function set speed(param1:Number) : void
      {
         m_speed = param1;
         m_speedBackUp = -m_speed / 43.99;
      }
      
      public function get complete() : Boolean
      {
         if(m_renderItems.size() <= 0)
         {
            return true;
         }
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:ITween in this.m_renderItems.content)
         {
            _loc2_.refresh(param1 * this.speed);
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function addTween(param1:ITween) : void
      {
         this.m_renderItems.put(param1,param1);
      }
      
      public function removeTween(param1:ITween) : void
      {
         this.m_renderItems.remove(param1);
      }
      
      public function changeSpeed(param1:Number) : void
      {
         this.speed = param1;
      }
      
      public function get curSpeed() : Number
      {
         return this.speed;
      }
   }
}

