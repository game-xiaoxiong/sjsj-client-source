package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.hurt.HurtActControl;
   import control.player.ActionControl;
   import data.BuffData;
   import data.PlayerData;
   import render.role.Player;
   
   public class BuffGhost extends AbsBuff implements IBuff
   {
      
      public function BuffGhost(param1:BuffData)
      {
         trace("初始化亡灵状态Buff");
         super(param1);
         init();
      }
      
      private function init() : void
      {
         m_blockHurtAct = true;
         m_pauseSkill = true;
         m_blockCastSkill = true;
         HurtActControl.getInstance().killHurtActByRoleID(m_roleData.id);
         ActionControl.getInstance().startJumpDown(m_roleData);
         setStroke();
         setEffectAction();
      }
      
      private function setRoleAlpha(param1:Number) : void
      {
         if(m_displayRole && m_roleData)
         {
            (m_displayRole as Player).alpha = param1;
         }
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         if(!m_displayRole || !m_roleData)
         {
            return;
         }
         (m_roleData as PlayerData).ghostState = true;
         setRoleAlpha(0.6);
      }
      
      override public function destroy() : void
      {
         m_blockHurtAct = false;
         m_pauseSkill = false;
         m_blockCastSkill = false;
         (m_roleData as PlayerData).ghostState = false;
         setRoleAlpha(1);
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         return 0.6;
      }
   }
}

