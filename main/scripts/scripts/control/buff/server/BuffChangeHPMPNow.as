package control.buff.server
{
   import cfg.staticCFG;
   import control.buff.AbsBuff;
   import control.effect.HitEffectControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import flash.geom.Point;
   
   public class BuffChangeHPMPNow extends AbsBuff
   {
      
      private var m_realChangeHP:int;
      
      private var m_realChangeMP:int;
      
      public function BuffChangeHPMPNow(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setEffectAction();
         setStroke();
         setHPMP();
         effectAct();
      }
      
      private function setHPMP() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         if(m_data.type == 2 && m_roleData is MonsterData)
         {
            return;
         }
         if(m_data.type == 1)
         {
            if(m_data.values[0] == 1)
            {
               _loc2_ = int(m_data.values[1]);
            }
            else if(m_data.values[0] == 2)
            {
               _loc2_ = m_roleData.maxHP * m_data.values[1];
            }
            else if(m_data.values[0] == 5 || m_data.values[0] == 7)
            {
               _loc2_ = int(m_data.changeValue);
            }
            if(m_roleData.buffContainer)
            {
               m_realChangeHP = getRealChangeNum(_loc2_,m_roleData.buffContainer.lockHPAdd(),m_roleData.buffContainer.lockHPMinus(),m_roleData.HP,m_roleData.maxHP);
            }
            else
            {
               m_realChangeHP = _loc2_;
            }
            if(m_roleData is MonsterData)
            {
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
         }
         else
         {
            if(staticCFG.isPking())
            {
               if(m_data.valuesForPlayer && m_data.valuesForPlayer.length > 0)
               {
                  _loc1_ = m_data.valuesForPlayer;
               }
               else
               {
                  _loc1_ = m_data.valuesForMonster;
               }
            }
            else
            {
               _loc1_ = m_data.valuesForMonster;
            }
            if(_loc1_[0] == 1)
            {
               _loc2_ = int(_loc1_[1]);
            }
            else if(_loc1_[0] == 2)
            {
               _loc2_ = m_roleData.maxMP * _loc1_[1];
            }
            if(m_roleData.buffContainer)
            {
               m_realChangeMP = getRealChangeNum(_loc2_,m_roleData.buffContainer.lockMPAdd(),m_roleData.buffContainer.lockMPMinus(),m_roleData.MP,m_roleData.maxMP);
            }
            else
            {
               m_realChangeMP = _loc2_;
            }
            if(m_roleData.maxMP < m_roleData.MP)
            {
               m_roleData.MP = m_roleData.maxMP;
            }
            else if(m_roleData.MP < 0)
            {
               m_roleData.MP = 0;
            }
         }
      }
      
      private function effectAct() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(m_data.type == 2 && m_roleData is MonsterData)
         {
            return;
         }
         if(m_data.values[0] == 1)
         {
            _loc2_ = int(m_data.values[1]);
         }
         else if(m_data.values[0] == 2)
         {
            if(m_data.type == 1)
            {
               _loc2_ = m_roleData.maxHP * m_data.values[1];
            }
            else
            {
               _loc2_ = m_roleData.maxMP * m_data.values[1];
            }
         }
         if(m_data.type == 1)
         {
            if(_loc2_ > 0)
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
            HitEffectControl.addHitNumber(_loc1_,this.m_realChangeHP,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
         }
         else if(m_data.type == 2)
         {
            if(_loc2_ > 0)
            {
               _loc1_ = 5;
            }
            else
            {
               _loc1_ = 6;
            }
            HitEffectControl.addHitNumber(_loc1_,this.m_realChangeMP,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
         }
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

