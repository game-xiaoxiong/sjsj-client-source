package control.buff.server
{
   import control.buff.AbsBuff;
   import control.hurt.HurtActControl;
   import control.player.ActionControl;
   import data.BuffData;
   import data.GameData;
   import utils.MoveUtils;
   
   public class BuffBladestorm extends AbsBuff
   {
      
      public function BuffBladestorm(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setStroke();
         setEffectAction();
         HurtActControl.getInstance().killHurtActByRoleID(m_roleData.id);
         ActionControl.getInstance().removeJumpUpAndDownNormally(m_roleData);
         m_roleData.h = 0;
         m_blockJump = true;
         m_roleData.buffActId = m_data.actId;
         if(m_data.changeJumpToSkill && m_data.changeJumpToSkill.length > 0)
         {
            m_blockJump = false;
         }
         var _loc1_:int = int(m_roleData.actID);
         m_roleData.actID = 0;
         m_roleData.actID = 0;
         m_roleData.actID = 1;
      }
      
      override public function destroy() : void
      {
         if(m_roleData)
         {
            m_roleData.buffActId = 0;
            if(m_roleData.id == GameData.g_id && m_roleData.curSkillID == 0)
            {
               m_roleData.dir = MoveUtils.getDir();
               ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData);
            }
         }
         super.destroy();
      }
   }
}

