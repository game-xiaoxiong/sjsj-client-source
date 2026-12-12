package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.buff.IBuffHide;
   import data.BuffData;
   import data.GameData;
   import render.role.Monster;
   import render.role.Player;
   
   public class BuffHiding extends AbsBuff implements IBuff, IBuffHide
   {
      
      private static const SELF_ALPHA:Number = 0.3;
      
      private var m_orgAlpha:Number;
      
      private var m_curAlpha:Number;
      
      private var m_curTime:int;
      
      private var m_castSkill:Boolean;
      
      private var m_isOnce:Boolean;
      
      private var m_deltaAlpha:Number;
      
      private var m_hideType:int;
      
      public function BuffHiding(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         m_hideType = m_data.values[2];
         m_orgAlpha = 1;
         m_curAlpha = 1;
         m_curTime = m_data.values[1];
         m_castSkill = true;
         m_isOnce = m_data.values[0] == 1 ? true : false;
         m_deltaAlpha = (1 - 0.3) / (m_data.values[1] / 34);
         if(m_displayRole && m_roleData)
         {
            if(m_displayRole is Monster)
            {
               m_orgAlpha = (m_displayRole as Monster).alpha;
            }
            else if(m_displayRole is Player)
            {
               m_orgAlpha = (m_displayRole as Player).alpha;
            }
         }
         setStroke();
         setEffectAction();
      }
      
      private function setRoleAlpha(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         if(m_displayRole && m_roleData)
         {
            if(m_displayRole is Monster)
            {
               if(m_hideType == 1)
               {
                  (m_displayRole as Monster).alpha = 0;
               }
               else if(isSelfAlpha())
               {
                  if(m_hideType == 2)
                  {
                     (m_displayRole as Monster).alpha = 0.3;
                  }
                  else
                  {
                     _loc3_ = 0.3 > param1 ? 0.3 : param1;
                     (m_displayRole as Monster).alpha = _loc3_;
                  }
               }
               else
               {
                  (m_displayRole as Monster).alpha = param2;
               }
            }
            else if(m_displayRole is Player)
            {
               if(m_hideType == 1)
               {
                  (m_displayRole as Player).alpha = 0;
               }
               else if(isSelfAlpha())
               {
                  if(m_hideType == 2)
                  {
                     (m_displayRole as Player).alpha = 0.3;
                  }
                  else
                  {
                     _loc3_ = 0.3 > param1 ? 0.3 : param1;
                     (m_displayRole as Player).alpha = _loc3_;
                  }
               }
               else
               {
                  (m_displayRole as Player).alpha = param2;
               }
            }
         }
      }
      
      override public function onCastSkill(param1:int) : void
      {
         if(m_isOnce)
         {
            m_data.time = 0;
            m_castSkill = false;
            return;
         }
         m_curAlpha = 1;
         m_curTime = m_data.values[1];
         m_castSkill = true;
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         if(!m_castSkill)
         {
            return;
         }
         if(!m_displayRole || !m_roleData)
         {
            return;
         }
         m_curTime -= param1;
         if(m_curTime <= 0)
         {
            setRoleAlpha(0.3,0);
            m_castSkill = false;
            m_curAlpha = 0;
         }
         else
         {
            m_curAlpha -= m_deltaAlpha;
            setRoleAlpha(m_curAlpha,m_curAlpha);
         }
      }
      
      override public function destroy() : void
      {
         m_castSkill = false;
         m_curAlpha = 1;
         if(this.m_roleData && this.m_roleData.buffContainer)
         {
            if(m_displayRole is Monster)
            {
               (m_displayRole as Monster).alpha = this.m_roleData.buffContainer.resetBuffAlpha();
            }
            else if(m_displayRole is Player)
            {
               (m_displayRole as Player).alpha = this.m_roleData.buffContainer.resetBuffAlpha();
            }
         }
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         if(m_displayRole && m_roleData)
         {
            if(m_displayRole is Monster)
            {
               return this.m_curAlpha;
            }
            if(m_displayRole is Player)
            {
               if(isSelfAlpha())
               {
                  return 0.3 > m_curAlpha ? 0.3 : m_curAlpha;
               }
               return this.m_curAlpha;
            }
         }
         return 1;
      }
      
      private function isSelfAlpha() : Boolean
      {
         if(GameData.me.id == m_roleData.id || GameData.me.social == m_roleData.social)
         {
            return true;
         }
         return false;
      }
      
      public function get isHide() : Boolean
      {
         return (!isSelfAlpha() || m_hideType == 1) && m_curTime <= 0;
      }
      
      public function get hasHideBuff() : Boolean
      {
         return m_curTime <= 0;
      }
   }
}

