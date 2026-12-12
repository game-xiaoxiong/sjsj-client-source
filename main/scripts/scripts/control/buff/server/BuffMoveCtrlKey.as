package control.buff.server
{
   import control.KeyControl;
   import control.buff.AbsBuff;
   import control.buff.BuffDirection;
   import control.player.me.KeyMoveMeControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   
   public class BuffMoveCtrlKey extends AbsBuff
   {
      
      public static const MOVE_DISTANCE:int = 0;
      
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
      
      private var keyTime:int = 0;
      
      private var keyCode:int = 0;
      
      private var isRelease:Boolean;
      
      private var releaseCnt:int = 0;
      
      public function BuffMoveCtrlKey(param1:BuffData)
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
               keyTime = m_data.values[0];
               keyCode = m_data.values[1];
               isRelease = false;
               releaseCnt = 0;
            }
         }
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_playerData && m_playerData == GameData.me)
         {
            if(m_senderData)
            {
               if(m_senderData.x > m_playerData.x)
               {
                  _left = 1;
                  _right = -1;
               }
               else if(m_senderData.x <= m_playerData.x)
               {
                  _left = -1;
                  _right = 1;
               }
               if(m_senderData.y > m_playerData.y)
               {
                  _up = 1;
                  _down = -1;
               }
               else if(m_senderData.y <= m_playerData.y)
               {
                  _up = -1;
                  _down = 1;
               }
               if(!isRelease)
               {
                  updateMove();
               }
               keyTime -= param1;
               if(keyTime <= 0 && keyCode > 0)
               {
                  m_blockCastSkill = false;
                  m_blockJump = false;
                  m_blockDir = new BuffDirection(0,0,0,0);
                  stopMove();
                  releaseCnt += 1;
                  KeyControl.doKeyUp(keyCode);
                  if(releaseCnt < 5)
                  {
                     KeyControl.doKeyDown(keyCode);
                  }
                  isRelease = true;
                  keyTime = 500;
               }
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
      
      private function stopMove() : void
      {
         if(m_playerData && m_playerData == GameData.me && (m_playerData.actID == 3 || m_playerData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || m_playerData.actID == 32))
         {
            m_playerData.actID = 1;
            KeyMoveMeControl.getInstance().stopMeDirectly();
            trace("玩家停止移动");
         }
      }
      
      override public function destroy() : void
      {
         KeyControl.doKeyUp(keyCode);
         stopMove();
         super.destroy();
      }
   }
}

