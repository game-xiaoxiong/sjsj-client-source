package render.effect
{
   import control.IRenderControl;
   import control.ObjectManager;
   import data.ActionData;
   import flash.display.Bitmap;
   import flash.display.Graphics;
   
   public class EffectNumberCrit extends Effect
   {
      
      private const m_constScale:int = 120;
      
      private const m_constPause:int = 120;
      
      private const m_constMove:int = 350;
      
      private var m_finalY:int;
      
      private var m_scaleDownTime:int;
      
      private var m_pauseTime:int;
      
      private var m_moveTime:int;
      
      private var m_moveH:int;
      
      private var m_randY:int;
      
      private var m_randX:int;
      
      private var m_centerX:int;
      
      private var m_centerY:int;
      
      private var m_bit:Bitmap;
      
      public function EffectNumberCrit(param1:IRenderControl)
      {
         super(param1);
      }
      
      override public function resetData(param1:ActionData) : void
      {
         super.resetData(param1);
         this.m_randY = int(60 * Math.random()) + 20;
         this.m_randX = int(30 * Math.random()) - 15;
         this.m_scaleDownTime = 120;
         this.m_moveTime = 350;
         this.m_pauseTime = 120;
         this.m_moveH = -150;
      }
      
      public function updateData() : void
      {
         this.m_pauseTime = 400;
         this.m_moveTime = 500;
      }
      
      public function centerXY(param1:int, param2:int) : void
      {
         m_centerX = param1;
         m_centerY = param2;
         m_shape.x = m_centerX - m_shape.width / 2;
         m_shape.y = m_centerY + m_moveH - m_shape.height / 2;
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = int(param1);
      }
      
      override public function get graphics() : Graphics
      {
         return m_shape.graphics;
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_scaleDownTime > 0)
         {
            m_shape.scaleX = 2.5 - 1.5 / 120 * (120 - m_scaleDownTime);
            m_shape.scaleY = m_shape.scaleX;
            m_shape.x = m_centerX - m_shape.width / 2;
            m_shape.y = m_centerY + m_moveH - m_shape.height / 2;
            m_scaleDownTime -= param1;
            return;
         }
         if(m_pauseTime > 0)
         {
            m_shape.scaleX = 1;
            m_shape.scaleY = m_shape.scaleX;
            super.alpha = 0.2 * m_pauseTime / 350 + 0.8;
            m_moveH -= 2;
            m_shape.x = m_centerX - m_shape.width / 2;
            m_shape.y = m_centerY + m_moveH - m_shape.height / 2;
            m_pauseTime -= param1;
            return;
         }
         if(m_moveTime > 0)
         {
            super.alpha = 0.8 * m_moveTime / 350;
            m_moveH -= 5;
            m_shape.x = m_centerX - m_shape.width / 2;
            m_shape.y = m_centerY + m_moveH - m_shape.height / 2;
            m_moveTime -= param1;
            return;
         }
         destroy();
      }
      
      override protected function recycle() : void
      {
         ObjectManager.getInstance().recycleEffectNumberCrit(this);
      }
   }
}

