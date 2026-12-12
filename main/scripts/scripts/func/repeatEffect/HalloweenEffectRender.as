package func.repeatEffect
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.geom.Point;
   
   public class HalloweenEffectRender extends RepeatEffectRender
   {
      
      private var m_moveStatus:int;
      
      private var m_moveSpeed:Number;
      
      private var m_waitTime:int;
      
      private var m_dstX:Number;
      
      private var m_dstY:Number;
      
      public function HalloweenEffectRender(param1:BitmapData, param2:int, param3:Graphics)
      {
         super(param1,param2,param3);
         var _loc4_:Point = createPoint();
         m_bitmapX = _loc4_.x;
         m_bitmapY = _loc4_.y;
      }
      
      public function resetRender() : void
      {
         var _loc3_:Point = null;
         _loc3_ = createPoint();
         m_dstX = _loc3_.x;
         m_dstY = _loc3_.y;
         m_moveSpeed = 0.1;
         m_waitTime = 1000;
         var _loc1_:Number = m_dstX - m_bitmapX;
         var _loc2_:Number = m_dstY - m_bitmapY;
         var _loc4_:Number = Math.sqrt(_loc1_ * _loc1_ + _loc2_ * _loc2_);
         m_dropSpeedX = m_moveSpeed * _loc1_ / _loc4_;
         m_dropSpeedY = m_moveSpeed * _loc2_ / _loc4_;
         m_scaleX = m_dropSpeedX > 0 ? 1 : -1;
      }
      
      override public function render(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:Boolean = false;
         if(m_moveStatus == 1)
         {
            _loc3_ = m_dstX > m_bitmapX;
            super.render(param1);
            _loc2_ = m_dstX > m_bitmapX;
            if(!_loc3_ && _loc2_ || _loc3_ && !_loc2_)
            {
               m_moveStatus = 0;
               m_dropSpeedX = 0;
               m_dropSpeedY = 0;
            }
         }
         else
         {
            m_waitTime -= param1;
            if(m_waitTime < 0)
            {
               m_moveStatus = 1;
               resetRender();
            }
            super.render(param1);
         }
      }
      
      override public function shouldRecicle() : Boolean
      {
         return false;
      }
      
      private function createPoint() : Point
      {
         return new Point(Math.random() * 800 + 100,Math.random() * 360 + 100);
      }
   }
}

