package control.buff.server
{
   import control.buff.AbsBuff;
   import control.effect.HitEffectControl;
   import control.hurt.HurtActControl;
   import control.player.RoleControl;
   import control.player.me.KeyMoveMeControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import data.RoleData;
   import flash.geom.Point;
   import ui.profile.RoleInfoManager;
   
   public class BuffChangeHPMPConstant extends AbsBuff
   {
      
      private var m_changeValue:int;
      
      private var m_interval:int;
      
      private var m_currentTime:int;
      
      private var m_times:int;
      
      private var m_finalToValue:int;
      
      private var m_realChangeHP:int;
      
      private var m_realChangeMP:int;
      
      public function BuffChangeHPMPConstant(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setEffectAction();
         setStroke();
         setChange();
      }
      
      private function setChange() : void
      {
         m_interval = m_data.interval;
         m_times = m_data.totalTime / m_interval;
         switch(m_data.values[0])
         {
            case 1:
               m_changeValue = m_data.values[1] / m_times;
               break;
            case 2:
               if(m_data.type == 3 || m_data.type == 66)
               {
                  if(m_data.values[1] > 0)
                  {
                     m_changeValue = Math.floor(m_data.values[1] * m_roleData.maxHP);
                  }
                  else
                  {
                     m_changeValue = -1 * Math.floor(-1 * m_data.values[1] * m_roleData.maxHP);
                  }
                  if(m_data.changeValue > 0)
                  {
                     m_changeValue = m_data.changeValue;
                  }
               }
               else if(m_data.values[1] > 0)
               {
                  m_changeValue = Math.floor(m_data.values[1] * m_roleData.maxMP);
               }
               else
               {
                  m_changeValue = -1 * Math.floor(-1 * m_data.values[1] * m_roleData.maxMP);
               }
               break;
            case 3:
               m_changeValue = Math.floor(m_data.values[1] + m_roleData.level * (m_data.values[2] - m_data.values[1]) / 100);
               break;
            case 5:
               m_changeValue = m_data.changeValue;
         }
         m_times = m_data.time / m_interval;
      }
      
      override protected function onComplete() : void
      {
         if(!m_completeByCheck)
         {
            while(m_times > 0)
            {
               if(m_data.values[0] == 2)
               {
                  if(m_data.type == 3 || m_data.type == 66)
                  {
                     if(m_data.values[1] > 0)
                     {
                        m_changeValue = Math.floor(m_data.values[1] * m_roleData.maxHP);
                     }
                     else
                     {
                        m_changeValue = -1 * Math.floor(-1 * m_data.values[1] * m_roleData.maxHP);
                     }
                     if(m_data.changeValue > 0)
                     {
                        m_changeValue = m_data.changeValue;
                     }
                  }
                  else if(m_data.values[1] > 0)
                  {
                     m_changeValue = Math.floor(m_data.values[1] * m_roleData.maxMP);
                  }
                  else
                  {
                     m_changeValue = -1 * Math.floor(-1 * m_data.values[1] * m_roleData.maxMP);
                  }
               }
               else if(m_data.values[0] == 3)
               {
                  m_changeValue = Math.floor(m_data.values[1] + m_roleData.level * (m_data.values[2] - m_data.values[1]) / 100);
               }
               setHPMP();
               effectAct();
            }
         }
         RoleControl.getInstance().updateMeUI(m_data.effectRoleID);
         RoleInfoManager.updateRole(m_roleData as RoleData);
         if(m_roleData.HP == 0 && !HurtActControl.getInstance().isHurting(m_roleData))
         {
            if(m_roleData.id == GameData.g_id)
            {
               KeyMoveMeControl.getInstance().forceStopMeEventIfAutoWalking();
            }
         }
      }
      
      public function checkLeftTimes(param1:int) : void
      {
         m_times -= param1;
         if(m_times > 0)
         {
            while(m_times > 0)
            {
               setHPMP();
               effectAct();
            }
            RoleControl.getInstance().updateMeUI(m_data.effectRoleID);
            RoleInfoManager.updateRole(m_roleData as RoleData);
            if(m_roleData.HP == 0 && !HurtActControl.getInstance().isHurting(m_roleData))
            {
               if(m_roleData.id == GameData.g_id)
               {
                  KeyMoveMeControl.getInstance().forceStopMeEventIfAutoWalking();
               }
            }
         }
      }
      
      private function effectAct() : void
      {
         var _loc1_:int = 0;
         if(m_data.type == 4 && m_roleData is MonsterData)
         {
            return;
         }
         if(m_data.type == 3 || m_data.type == 66)
         {
            if(m_changeValue > 0)
            {
               _loc1_ = 3;
            }
            else if(m_roleData.id == GameData.g_id)
            {
               _loc1_ = 4;
            }
            else
            {
               _loc1_ = 1;
            }
            if(m_realChangeHP != 0)
            {
               HitEffectControl.addHitNumber(_loc1_,m_realChangeHP,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
            }
         }
         else
         {
            if(m_changeValue > 0)
            {
               _loc1_ = 5;
            }
            else
            {
               _loc1_ = 6;
            }
            HitEffectControl.addHitNumber(_loc1_,m_realChangeMP,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
         }
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         m_currentTime += param1;
         if(!m_complete)
         {
            if(m_interval <= m_currentTime)
            {
               if(m_times > 0)
               {
                  if(m_data.values[0] == 2)
                  {
                     if(m_data.type == 3 || m_data.type == 66)
                     {
                        if(m_data.values[1] > 0)
                        {
                           m_changeValue = Math.floor(m_data.values[1] * m_roleData.maxHP);
                        }
                        else
                        {
                           m_changeValue = -1 * Math.floor(-1 * m_data.values[1] * m_roleData.maxHP);
                        }
                        if(m_data.values[2])
                        {
                           _loc2_ = Number(m_data.values[2]);
                           _loc3_ = GameData.me.HP / GameData.me.maxHP;
                           if(_loc3_ <= _loc2_)
                           {
                              m_changeValue = 0;
                           }
                        }
                     }
                     else if(m_data.values[1] > 0)
                     {
                        m_changeValue = Math.floor(m_data.values[1] * m_roleData.maxMP);
                     }
                     else
                     {
                        m_changeValue = -1 * Math.floor(-1 * m_data.values[1] * m_roleData.maxMP);
                     }
                  }
                  else if(m_data.values[0] == 3)
                  {
                     m_changeValue = Math.floor(m_data.values[1] + m_roleData.level * (m_data.values[2] - m_data.values[1]) / 100);
                  }
                  if(m_roleData is RoleData)
                  {
                     if((this.m_data.type == 3 || this.m_data.type == 66) && (m_roleData as RoleData).hpConstantValue > 0 && m_changeValue > 0)
                     {
                        m_changeValue = m_changeValue * (m_roleData as RoleData).hpConstantValue / 100;
                     }
                  }
                  setHPMP();
                  effectAct();
                  m_currentTime -= m_interval;
               }
            }
         }
         super.refresh(param1);
      }
      
      private function setHPMP() : void
      {
         m_times = m_times - 1;
         if(m_roleData.isDead)
         {
            return;
         }
         if(m_data.type == 4 && m_roleData is MonsterData)
         {
            return;
         }
         var _loc1_:int = int(m_roleData.MP);
         if(m_data.type == 3 || m_data.type == 66)
         {
            if(m_roleData.buffContainer)
            {
               m_realChangeHP = getRealChangeNum(m_changeValue,m_roleData.buffContainer.lockHPAdd(),m_roleData.buffContainer.lockHPMinus(),m_roleData.HP,m_roleData.maxHP);
            }
            else
            {
               m_realChangeHP = m_changeValue;
            }
            m_roleData.HP += m_realChangeHP;
            if(m_roleData.maxHP < m_roleData.HP)
            {
               m_roleData.HP = m_roleData.maxHP;
            }
            else if(m_roleData.HP < 0)
            {
               m_roleData.HP = 0;
            }
         }
         else
         {
            if(m_roleData.buffContainer)
            {
               m_realChangeMP = getRealChangeNum(m_changeValue,m_roleData.buffContainer.lockMPAdd(),m_roleData.buffContainer.lockMPMinus(),m_roleData.MP,m_roleData.maxMP);
            }
            else
            {
               m_realChangeMP = m_changeValue;
            }
            m_roleData.MP += m_realChangeMP;
            if(m_roleData.maxMP < m_roleData.MP)
            {
               m_roleData.MP = m_roleData.maxMP;
            }
            else if(m_roleData.MP < 0)
            {
               m_roleData.MP = 0;
            }
         }
         RoleControl.getInstance().updateMeUI(m_data.effectRoleID);
         RoleInfoManager.updateRole(m_roleData as RoleData);
      }
      
      private function getRealChangeNum(param1:int, param2:Point, param3:Point, param4:int, param5:int) : int
      {
         var _loc7_:Point = null;
         var _loc6_:int = param1;
         if(_loc6_ < 0)
         {
            if(param2 && param2.x < param2.y)
            {
               _loc7_ = new Point(param2.x * param5,param2.y * param5);
               if(param4 > _loc7_.x && param4 < _loc7_.y)
               {
                  _loc6_ = 0;
               }
               else if(param4 + _loc6_ < _loc7_.y)
               {
                  _loc6_ = _loc7_.y - param4;
               }
            }
         }
         else if(param3 && param3.x < param3.y)
         {
            _loc7_ = new Point(param3.x * param5,param3.y * param5);
            if(param4 > _loc7_.x && param4 <= _loc7_.y)
            {
               _loc6_ = 0;
            }
            else if(param4 + _loc6_ > _loc7_.x)
            {
               _loc6_ = _loc7_.x - param4;
            }
         }
         return _loc6_;
      }
   }
}

