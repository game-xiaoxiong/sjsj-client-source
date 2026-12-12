package control.vibrate
{
   public class CounterClockwiseVibrate extends AbsVibrate
   {
      
      public function CounterClockwiseVibrate(param1:*)
      {
         super(param1);
      }
      
      override public function get complete() : Boolean
      {
         return m_currTime - delay >= lifeTime;
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.complete)
         {
            return;
         }
         m_currTime += param1;
         if(m_currTime > delay)
         {
            _loc2_ = Math.floor(m_currTime - delay) / (interval * 4);
            m_currScale = Math.pow(scales,_loc2_);
            _loc3_ = Math.floor((m_currTime - delay) / interval) % 4;
            if(_loc3_ != m_currPosID)
            {
               m_dest.x -= m_currXAdd;
               m_dest.y -= m_currYAdd;
               switch(_loc3_)
               {
                  case 0:
                     m_currXAdd = 0;
                     m_currYAdd = 0;
                     break;
                  case 1:
                     m_currXAdd = 0;
                     m_currYAdd = yMove * m_currScale;
                     break;
                  case 2:
                     m_currXAdd = xMove * m_currScale;
                     m_currYAdd = yMove * m_currScale;
                     break;
                  case 3:
                     m_currXAdd = xMove * m_currScale;
                     m_currYAdd = 0;
               }
               m_dest.x += m_currXAdd;
               m_dest.y += m_currYAdd;
               m_currPosID = _loc3_;
            }
         }
      }
      
      override public function destroy() : void
      {
         m_currTime = 0;
         m_dest.x -= m_currXAdd;
         m_dest.y -= m_currYAdd;
      }
   }
}

