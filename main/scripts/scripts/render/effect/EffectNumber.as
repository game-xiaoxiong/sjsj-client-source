package render.effect
{
   import control.IRenderControl;
   import control.ObjectManager;
   import data.ActionData;
   
   public class EffectNumber extends Effect
   {
      
      private var m_finalY:int;
      
      private var m_pauseTime:int = 300;
      
      private var m_moveTime:int = 150;
      
      private var m_y:int;
      
      private var m_x:int;
      
      private var m_moveH:int;
      
      private var m_centerX:int;
      
      private var m_centerY:int;
      
      public function EffectNumber(param1:IRenderControl)
      {
         super(param1);
      }
      
      public function centerXY(param1:int, param2:int) : void
      {
         m_centerX = param1;
         m_centerY = param2;
         m_shape.x = m_centerX - m_shape.width;
         m_shape.y = m_centerY + m_moveH - m_shape.height / 2;
      }
      
      override public function resetData(param1:ActionData) : void
      {
         super.resetData(param1);
         m_lifeTime = 160;
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = int(param1);
      }
      
      override public function refresh(param1:int) : void
      {
         m_shape.graphics.clear();
         m_cell.render(param1);
         if(m_lifeTime <= 0)
         {
            if(m_pauseTime <= 0)
            {
               if(m_moveTime > 0)
               {
                  super.alpha = 1 * m_moveTime / 150;
               }
               else
               {
                  destroy();
               }
               m_moveTime -= param1;
            }
            m_pauseTime -= param1;
         }
         else
         {
            super.alpha = 0.00625 * (160 - m_lifeTime);
            m_lifeTime -= param1;
         }
      }
      
      override protected function recycle() : void
      {
         ObjectManager.getInstance().recycleEffectNumber(this);
      }
   }
}

