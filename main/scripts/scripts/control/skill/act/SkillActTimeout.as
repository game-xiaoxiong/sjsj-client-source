package control.skill.act
{
   import control.MessageControl;
   import control.data.DataSkillControl;
   import control.events.DamageDelayEvent;
   import control.events.SkillEvent;
   import control.player.ActionControl;
   import control.player.me.SkillMeActControl;
   import control.skill.ISkillAct;
   import control.skill.SkillDamageDelayTimer;
   import control.skill.state.IStateSkill;
   import data.GameData;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import ui.shortcut.ShortcutControl;
   
   public class SkillActTimeout extends EventDispatcher implements ISkillAct
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_complete:Boolean;
      
      private var m_first:Boolean;
      
      private var m_second:Boolean;
      
      private var m_currentTime:int;
      
      private var m_skillDamageDelayTimer:SkillDamageDelayTimer;
      
      private var m_isPause:Boolean;
      
      private var m_hitStopTime:int;
      
      private var m_hitTestDelay:int;
      
      private var m_isHitTested:Boolean;
      
      public function SkillActTimeout(param1:SkillData, param2:IroleData, param3:SkillDamageDelayTimer)
      {
         super();
         m_skillData = param1;
         m_roleData = param2;
         m_skillDamageDelayTimer = param3;
         m_hitTestDelay = skillData.hitDelay;
         initDamageDelayTimer();
      }
      
      private function initDamageDelayTimer() : void
      {
         if(m_skillDamageDelayTimer)
         {
            m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.START_HURTSTOP,onDamageDelayStartHurtStop);
         }
      }
      
      private function onDamageDelayStartHurtStop(param1:DamageDelayEvent) : void
      {
         startHitStop();
      }
      
      private function startHitStop() : void
      {
         m_roleData.pauseTime = m_skillData.hitStop;
         m_hitStopTime = m_skillData.hitStop;
         pauseSkill();
      }
      
      public function pauseSkill() : void
      {
         m_isPause = true;
         ActionControl.getInstance().stopJumpUpOrDnow(m_roleData.id);
      }
      
      public function act() : void
      {
         ShortcutControl.getInstance().getShortcutView().lockTheKeyBar();
         if(m_first == false)
         {
            DataSkillControl.changeSkillCoolDown(m_roleData,m_skillData,true);
            m_roleData.actID = m_skillData.attackActions[0];
            m_first = true;
            GameData.me.skillReleaseX = m_roleData.x;
            GameData.me.skillReleaseY = m_roleData.y;
            MessageControl.getInstance().sendSkillCMD(m_roleData,m_skillData);
         }
         else if(m_second == false)
         {
            m_second = true;
            SkillMeActControl.getInstance().actNextSkill(m_skillData.nextSkill[0]);
            m_complete = true;
            dispatchEvent(new Event("complete"));
         }
         if(m_roleData)
         {
            m_roleData.h = 0;
         }
      }
      
      public function resumeSkill(param1:int) : void
      {
         m_isPause = false;
         m_roleData.pauseTime = param1;
         ActionControl.getInstance().resumeJumpUpOrDnow(m_roleData.id);
      }
      
      private function checkHitTest(param1:int) : void
      {
         m_hitTestDelay -= param1;
         if(m_hitTestDelay < 0 && !m_isHitTested)
         {
            dispatchEvent(new SkillEvent("startHistest"));
            m_isHitTested = true;
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_roleData.buffContainer && m_roleData.buffContainer.pauseSkill())
         {
            return;
         }
         m_hitStopTime -= param1;
         if(m_hitStopTime > 0)
         {
            return;
         }
         if(m_isPause)
         {
            resumeSkill(m_hitStopTime);
         }
         if(m_isPause)
         {
            return;
         }
         checkHitTest(param1);
         m_currentTime += param1;
         if(m_currentTime >= m_skillData.prepareTime)
         {
            if(m_second == false)
            {
               m_second = true;
               SkillMeActControl.getInstance().actNextSkill(m_skillData.nextSkill[0]);
               m_complete = true;
               dispatchEvent(new Event("complete"));
               if(m_roleData)
               {
                  m_roleData.h = 0;
               }
            }
         }
      }
      
      public function get skillData() : SkillData
      {
         return m_skillData;
      }
      
      public function get target() : IroleData
      {
         return m_roleData;
      }
      
      public function set doKeyDown(param1:Boolean) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function cancel() : Boolean
      {
         return false;
      }
      
      public function get stateComplete() : IStateSkill
      {
         return null;
      }
      
      public function releaseFromServer() : void
      {
      }
      
      public function hitAutoCast() : Boolean
      {
         return false;
      }
      
      public function get bulletData() : ShootData
      {
         return null;
      }
      
      public function get index() : int
      {
         return 0;
      }
      
      public function destroy() : void
      {
         resumeSkill(0);
         if(m_skillDamageDelayTimer)
         {
            m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.START_HURTSTOP,onDamageDelayStartHurtStop);
         }
         m_roleData = null;
         m_skillData = null;
         m_skillDamageDelayTimer = null;
         ShortcutControl.getInstance().getShortcutView().unLockTheKeyBar();
      }
   }
}

