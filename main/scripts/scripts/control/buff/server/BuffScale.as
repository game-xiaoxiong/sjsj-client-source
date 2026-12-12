package control.buff.server
{
   import control.buff.AbsBuff;
   import data.BuffData;
   import data.ServerList;
   import flash.geom.Point;
   import render.role.Monster;
   import render.role.Player;
   
   public class BuffScale extends AbsBuff
   {
      
      private var m_scale:Point;
      
      public function BuffScale(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         resetBuffEffects();
      }
      
      private function scalePlayer() : void
      {
         var _loc1_:Point = null;
         if(this.m_roleData && this.m_roleData.buffContainer)
         {
            _loc1_ = this.m_roleData.buffContainer.resetBuffScale();
            if(m_displayRole is Monster)
            {
               (m_displayRole as Monster).scaleX = _loc1_.x;
               (m_displayRole as Monster).scaleY = _loc1_.y;
            }
            else if(m_displayRole is Player)
            {
               if(ServerList.pkLineId > 300)
               {
                  if(m_data.id == 508 || m_data.id == 509)
                  {
                     return;
                  }
               }
               (m_displayRole as Player).scaleX = _loc1_.x;
               (m_displayRole as Player).scaleY = _loc1_.y;
            }
         }
      }
      
      override public function resetBuffEffects() : void
      {
         super.resetBuffEffects();
         m_scale = new Point(m_data.values[0],m_data.values[1]);
         this.scalePlayer();
      }
      
      override public function resetBuffScale() : Point
      {
         return this.m_scale;
      }
      
      override protected function onComplete() : void
      {
         m_scale = null;
         this.scalePlayer();
      }
      
      override public function disperse() : void
      {
         onComplete();
      }
      
      override public function destroy() : void
      {
         onComplete();
      }
   }
}

