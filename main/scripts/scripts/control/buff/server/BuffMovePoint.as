package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.BuffDirection;
   import control.player.me.KeyMoveMeControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   
   public class BuffMovePoint extends AbsBuff
   {
      
      public static const MOVE_DISTANCE:int = 80;
      
      private var m_senderData:PlayerData;
      
      private var m_playerData:PlayerData;
      
      private var m_monsterData:MonsterData;
      
      private var attackX:int = 615;
      
      private var attackY:int = 320;
      
      private var targetX:int = 0;
      
      private var targetY:int = 0;
      
      private var _left:int = -1;
      
      private var _right:int = -1;
      
      private var _up:int = -1;
      
      private var _down:int = -1;
      
      public function BuffMovePoint(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setStroke();
         setEffectAction();
         setBuffEffect();
      }
      
      private function setBuffEffect() : void
      {
         m_playerData = m_roleData as PlayerData;
         m_monsterData = m_roleData as MonsterData;
         if(m_sender)
         {
            m_senderData = m_sender as PlayerData;
         }
         if(m_playerData && m_playerData == GameData.me)
         {
            m_blockCastSkill = true;
            m_blockJump = true;
            if(m_senderData)
            {
               attackX = m_senderData.x;
               attackY = m_senderData.y;
               if(m_playerData.x > attackX + 80)
               {
                  _left = 1;
                  targetX = attackX + 80;
               }
               if(m_playerData.x < attackX - 80)
               {
                  _right = 1;
                  targetX = attackX - 80;
               }
               if(m_playerData.y > attackY + 80)
               {
                  _up = 1;
                  targetY = attackY + 80;
               }
               if(m_playerData.y < attackY - 80)
               {
                  _down = 1;
                  targetY = attackY - 80;
               }
               updateMove();
            }
         }
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_playerData && m_playerData == GameData.me)
         {
            if(m_senderData)
            {
               if(_left == 1)
               {
                  if(m_playerData.x <= attackX + 80)
                  {
                     _left = -1;
                  }
               }
               if(_right == 1)
               {
                  if(m_playerData.x >= attackX - 80)
                  {
                     _right = -1;
                  }
               }
               if(_up == 1)
               {
                  if(m_playerData.y <= attackY + 80)
                  {
                     _up = -1;
                  }
               }
               if(_down == 1)
               {
                  if(m_playerData.y >= attackY - 80)
                  {
                     _down = -1;
                  }
               }
               updateMove();
            }
         }
         super.refresh(param1);
      }
      
      private function updateMove() : void
      {
         if(_right == 1 || _left == 1)
         {
            m_blockDir = new BuffDirection(_left,_right,-1,-1);
         }
         else
         {
            m_blockDir = new BuffDirection(_left,_right,_up,_down);
         }
         if(_left != 1 && _right != 1 && _up != 1 && _down != 1)
         {
            KeyMoveMeControl.getInstance().stopMeDirectly();
         }
      }
      
      override public function destroy() : void
      {
         if(m_playerData && m_playerData == GameData.me && (m_playerData.actID == 3 || m_playerData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || m_playerData.actID == 32))
         {
            KeyMoveMeControl.getInstance().stopMeDirectly();
            trace("魅惑buff结束，玩家停止移动");
         }
         super.destroy();
      }
   }
}

