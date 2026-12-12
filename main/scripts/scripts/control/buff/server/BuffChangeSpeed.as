package control.buff.server
{
   import cfg.*;
   import control.buff.*;
   import data.*;
   import ui.log.*;
   
   public class BuffChangeSpeed extends AbsBuff
   {
      
      private var m_changedX:Number;
      
      private var m_changedY:Number;
      
      public function BuffChangeSpeed(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         var _loc2_:PlayerData = m_roleData as PlayerData;
         var _loc1_:MonsterData = m_roleData as MonsterData;
         if(m_roleData && m_data)
         {
            if(_loc2_)
            {
               if(m_data.values[0] == 1)
               {
                  if(_loc2_.speed + m_data.values[1] > 0)
                  {
                     m_changedX = m_data.values[1];
                     _loc2_.speed += m_data.values[1];
                  }
                  else
                  {
                     m_changedX = -_loc2_.speed;
                     _loc2_.speed = 0;
                  }
               }
               else if(m_data.values[0] == 2)
               {
                  m_changedX = _loc2_.speed * m_data.values[1] - _loc2_.speed;
                  _loc2_.speed *= m_data.values[1];
               }
            }
            else if(_loc1_)
            {
               if(m_data.values[0] == 1)
               {
                  if(_loc1_.speedX + m_data.values[3] / 1000 > 0)
                  {
                     _loc1_.speedX += m_data.values[3] / 1000;
                     m_changedX = m_data.values[3] / 1000;
                  }
                  else
                  {
                     _loc1_.speedX = 0;
                     m_changedX = -_loc1_.speedX;
                  }
                  if(_loc1_.speedY + m_data.values[4] / 1000 > 0)
                  {
                     _loc1_.speedY += m_data.values[4] / 1000;
                     m_changedY = m_data.values[4] / 1000;
                  }
                  else
                  {
                     _loc1_.speedY = 0;
                     m_changedY = -_loc1_.speedY;
                  }
               }
               else if(m_data.values[0] == 2)
               {
                  m_changedX = _loc1_.speedX * (m_data.values[3] / 1000) - _loc1_.speedX;
                  m_changedY = _loc1_.speedY * (m_data.values[4] / 1000) - _loc1_.speedY;
                  _loc1_.speedX *= m_data.values[3] / 1000;
                  _loc1_.speedY *= m_data.values[4] / 1000;
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         var _loc2_:PlayerData = m_roleData as PlayerData;
         var _loc1_:MonsterData = m_roleData as MonsterData;
         if(m_roleData && m_data)
         {
            if(_loc2_)
            {
               if(m_data.values[0] == 1)
               {
                  _loc2_.speed -= m_changedX;
               }
               else if(m_data.values[0] == 2)
               {
                  _loc2_.speed -= m_changedX;
               }
            }
            else if(_loc1_)
            {
               if(m_data.values[0] == 1)
               {
                  _loc1_.speedX -= m_changedX;
                  _loc1_.speedY -= m_changedY;
               }
               else if(m_data.values[0] == 2)
               {
                  _loc1_.speedX -= m_changedX;
                  _loc1_.speedY -= m_changedY;
               }
            }
         }
         super.destroy();
      }
   }
}

