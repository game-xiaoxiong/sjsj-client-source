package control.buff.server
{
   import control.MessageControl;
   import control.buff.AbsBuff;
   import control.player.ActionControl;
   import control.skill.SkillActControl;
   import data.BuffData;
   import data.GameData;
   import data.MonsterData;
   import utils.MoveUtils;
   
   public class BuffPauseTime extends AbsBuff
   {
      
      private static const PAUSETIME:int = 9999;
      
      private var currentJumpXSpeed:Number = 0;
      
      private var m_origionX:int;
      
      private var m_origionY:int;
      
      private var m_origionH:int;
      
      public function BuffPauseTime(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setStroke();
         setEffectAction();
         setColor();
         m_roleData.pauseTime = 9999;
         m_blockAction = true;
         m_blockCastSkill = true;
         m_blockJump = true;
         m_blockKeyMove = true;
         m_pauseSkill = true;
         if(m_roleData.id > 0)
         {
            ActionControl.getInstance().stopJumpUpOrDnow(m_roleData.id);
            ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData,-1,true);
            currentJumpXSpeed = m_roleData.jumpSpeedX;
            m_roleData.jumpSpeedX = 0;
         }
         if(m_roleData is MonsterData)
         {
            m_roleData.speedX = 0;
            m_roleData.speedY = 0;
            m_roleData.speedZ = 0;
         }
         SkillActControl.getInstance().killSkillWhenPrepareByBuff(m_roleData);
         MessageControl.getInstance().sendBuffPos(m_roleData);
      }
      
      override protected function onComplete() : void
      {
         m_pauseSkill = false;
         m_roleData.pauseTime = 0;
         ActionControl.getInstance().resumeJumpUpOrDnow(m_roleData.id);
         ActionControl.getInstance().addJumpUporJumpDownByActId(m_roleData);
         m_roleData.jumpSpeedX = this.currentJumpXSpeed;
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         if(!m_complete)
         {
            m_roleData.pauseTime = 9999;
            ActionControl.getInstance().stopJumpUpOrDnow(m_roleData.id);
         }
      }
      
      override public function destroy() : void
      {
         if(m_roleData.pauseTime == 9999)
         {
            m_roleData.pauseTime = 0;
         }
         if(m_roleData.id == GameData.g_id && m_roleData.curSkillID == 0)
         {
            m_roleData.dir = MoveUtils.getDir();
            ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData);
         }
         ActionControl.getInstance().resumeJumpUpOrDnow(m_roleData.id);
         super.destroy();
      }
   }
}

