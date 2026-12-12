package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.BuffDirection;
   import control.player.me.KeyMoveMeControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   
   public class BuffBlockToMove extends AbsBuff
   {
      
      private var m_playerData:PlayerData;
      
      private var m_monsterData:MonsterData;
      
      public function BuffBlockToMove(param1:BuffData)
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
         if(m_playerData && m_playerData == GameData.me)
         {
            if(m_data.values[0] == 1)
            {
               m_blockCastSkill = true;
               m_blockJump = true;
               switch(int(GameData.me.panelDir) - -1)
               {
                  case 0:
                     m_blockDir = new BuffDirection(1,-1,-1,-1);
                     break;
                  case 1:
                  case 2:
                     m_blockDir = new BuffDirection(-1,1,-1,-1);
               }
            }
            else if(m_data.values[0] == 2)
            {
               switch(int(GameData.me.panelDir) - -1)
               {
                  case 0:
                     m_blockDir = new BuffDirection(1,-1,0,0);
                     break;
                  case 1:
                  case 2:
                     m_blockDir = new BuffDirection(-1,1,0,0);
               }
            }
            else
            {
               m_blockCastSkill = true;
               m_blockJump = true;
               switch(int(GameData.me.panelDir) - -1)
               {
                  case 0:
                     m_blockDir = new BuffDirection(1,-1,-1,-1);
                     break;
                  case 1:
                  case 2:
                     m_blockDir = new BuffDirection(-1,1,-1,-1);
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         if(m_playerData && m_playerData == GameData.me && (m_playerData.actID == 3 || m_playerData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || m_playerData.actID == 32))
         {
            KeyMoveMeControl.getInstance().stopMeDirectly();
            trace("甄姬buff结束，玩家停止移动");
         }
         super.destroy();
      }
   }
}

