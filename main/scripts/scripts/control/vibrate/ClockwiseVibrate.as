package control.vibrate
{
   import cfg.*;
   import data.*;
   
   public class ClockwiseVibrate extends AbsVibrate
   {
      
      private var orgX:int;
      
      private var orgY:int;
      
      public function ClockwiseVibrate(param1:*)
      {
         super(param1);
         if(param1 == Global.g_SceneManager)
         {
            param1.x = 0;
            param1.y = 0;
         }
      }
      
      override public function get complete() : Boolean
      {
         return m_currTime - delay >= lifeTime;
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(complete)
         {
            return;
         }
         m_currTime += param1;
         if(m_currTime > delay)
         {
            _loc2_ = Math.floor(m_currTime - delay) / (interval * 4);
            m_currScale = Math.pow(scales,_loc2_);
            _loc3_ = Math.floor((m_currTime - delay) / interval) % 4;
            if(m_dest is RoleData)
            {
               _loc4_ = int(m_dest.vibrateX);
               _loc5_ = int(m_dest.vibrateY);
            }
            else
            {
               _loc4_ = int(m_dest.x);
               _loc5_ = int(m_dest.y);
            }
            if(_loc3_ != m_currPosID)
            {
               _loc4_ -= m_currXAdd;
               _loc4_ = _loc4_ - m_currYAdd;
               switch(_loc3_)
               {
                  case 0:
                     m_currXAdd = 0;
                     m_currYAdd = 0;
                     break;
                  case 1:
                     m_currXAdd = xMove * m_currScale;
                     m_currYAdd = 0;
                     break;
                  case 2:
                     m_currXAdd = xMove * m_currScale;
                     m_currYAdd = yMove * m_currScale;
                     break;
                  case 3:
                     m_currXAdd = 0;
                     m_currYAdd = yMove * m_currScale;
               }
               _loc4_ += m_currXAdd;
               _loc4_ = _loc4_ + m_currYAdd;
               m_currPosID = _loc3_;
               if(m_dest is RoleData)
               {
                  m_dest.vibrateX = _loc4_;
                  m_dest.vibrateY = _loc5_;
               }
               else
               {
                  m_dest.x = _loc4_;
                  m_dest.y = _loc5_;
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         m_currTime = 0;
         if(m_dest is RoleData)
         {
            m_dest.vibrateX = 0;
            m_dest.vibrateY = 0;
         }
         else if(m_dest == Global.g_SceneManager)
         {
            m_dest.x = 0;
            m_dest.y = 0;
         }
         else
         {
            m_dest.x -= m_currXAdd;
            m_dest.y -= m_currYAdd;
         }
         m_dest = null;
      }
   }
}

