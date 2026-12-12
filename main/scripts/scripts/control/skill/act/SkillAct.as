package control.skill.act
{
   import control.KeyControl;
   import control.data.DataSkillControl;
   import control.events.DamageDelayEvent;
   import control.events.SkillEvent;
   import control.player.ActionControl;
   import control.player.me.SkillMeActControl;
   import control.render.RenderContainerControl;
   import control.skill.ISkillAct;
   import control.skill.SkillDamageDelayTimer;
   import control.skill.state.IStateSkill;
   import control.skill.state.StateSkillComplete;
   import control.skill.state.StateSkillPrepareMe;
   import control.skill.state.StateSkillPrepareWaitForServer;
   import control.skill.state.StateSkillRelease;
   import data.GameData;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class SkillAct extends EventDispatcher implements ISkillAct
   {
      
      private var m_statePrepare:IStateSkill;
      
      private var m_stateRelease:IStateSkill;
      
      private var m_stateComplete:IStateSkill;
      
      private var m_currentState:IStateSkill;
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_skillDamageDelayTimer:SkillDamageDelayTimer;
      
      private var m_isPause:Boolean;
      
      private var m_hitStopTime:int;
      
      private var m_doKeyDown:Boolean;
      
      private var m_hasMiss:Boolean;
      
      private var m_hasHurtStop:Boolean;
      
      private var m_speedDown:Boolean = false;
      
      private var m_hitAutoCast:Boolean;
      
      public function SkillAct(param1:SkillData, param2:IroleData, param3:SkillDamageDelayTimer)
      {
         super();
         m_skillData = param1;
         m_roleData = param2;
         m_skillDamageDelayTimer = param3;
         if(m_skillData.autoCast == 1 && param2.id == GameData.g_id && param1.boxid != 9)
         {
            m_doKeyDown = true;
         }
         m_hitAutoCast = false;
         initState();
         initDamageDelayTimer();
      }
      
      private function initState() : void
      {
         if(GameData.g_id == m_roleData.id)
         {
            m_statePrepare = new StateSkillPrepareMe(m_skillData,m_roleData);
         }
         else
         {
            m_statePrepare = new StateSkillPrepareWaitForServer(m_skillData,m_roleData);
         }
         m_stateRelease = new StateSkillRelease(m_skillData,m_roleData);
         m_stateComplete = new StateSkillComplete(m_skillData,m_roleData);
         m_statePrepare.addEventListener("complete",onStatePrepareComplete);
         m_stateRelease.addEventListener("complete",onStateReleaseComplete);
         m_stateComplete.addEventListener("complete",onStateCompleteComplete);
         m_stateRelease.addEventListener("startHistest",onStateStartHittest);
      }
      
      private function initDamageDelayTimer() : void
      {
         if(m_skillDamageDelayTimer)
         {
            m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.START_HURTSTOP,onDamageDelayStartHurtStop);
            m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.HAS_MISS,onHasMiss);
         }
      }
      
      private function onDamageDelayStartHurtStop(param1:DamageDelayEvent) : void
      {
         startHitStop();
         if(m_roleData && m_roleData.id == GameData.g_id)
         {
            GameData.me.hasHitStop = true;
         }
      }
      
      private function onHasMiss(param1:DamageDelayEvent) : void
      {
         if(m_roleData && m_roleData.id == GameData.g_id && m_skillData.autoCast != 1)
         {
            GameData.me.hasMiss = true;
         }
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
      
      public function resumeSkill(param1:int) : void
      {
         m_isPause = false;
         if(m_roleData)
         {
            m_roleData.pauseTime = param1;
            ActionControl.getInstance().resumeJumpUpOrDnow(m_roleData.id);
         }
      }
      
      private function onStateStartHittest(param1:SkillEvent) : void
      {
         dispatchEvent(new SkillEvent("startHistest"));
      }
      
      private function onStateCompleteComplete(param1:Event) : void
      {
         dispatchEvent(new Event("complete"));
      }
      
      private function onStateReleaseComplete(param1:Event) : void
      {
         switchState(m_stateComplete);
      }
      
      private function onStatePrepareComplete(param1:Event) : void
      {
         switchState(m_stateRelease);
      }
      
      private function switchState(param1:IStateSkill) : void
      {
         if(m_currentState)
         {
            m_currentState.destroy();
         }
         m_currentState = param1;
         m_currentState.start();
      }
      
      public function cancel() : Boolean
      {
         return m_currentState == m_statePrepare;
      }
      
      public function act() : void
      {
         DataSkillControl.changeSkillCoolDown(m_roleData,m_skillData,true,KeyControl.copy_skill_id);
         var _loc1_:SkillData = GameData.g_skillAll.getSkill(m_skillData.id);
         if(_loc1_ && _loc1_.coolType == 2)
         {
            m_skillData.coolTime = 0;
         }
         switchState(m_statePrepare);
         if(this.checkSpeedDown())
         {
            RenderContainerControl.getInstance().changeAllSpeed(0);
            RenderContainerControl.getInstance().changeOneSpeed(this.m_roleData,1);
            m_speedDown = true;
         }
      }
      
      private function checkSpeedDown() : Boolean
      {
         if(m_skillData)
         {
            if(m_skillData.consumeType == 1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         dispatchEvent(new Event("enterFrame"));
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
         m_currentState.refresh(param1);
         if(m_doKeyDown && Boolean(GameData.me.stiff))
         {
            m_doKeyDown = false;
            SkillMeActControl.getInstance().keyDownToCastSkill(-1);
         }
      }
      
      public function set doKeyDown(param1:Boolean) : void
      {
         m_doKeyDown = param1;
         m_hitAutoCast = param1;
      }
      
      public function hitAutoCast() : Boolean
      {
         return this.m_hitAutoCast;
      }
      
      public function get stateComplete() : IStateSkill
      {
         return m_stateComplete;
      }
      
      public function get target() : IroleData
      {
         return m_roleData;
      }
      
      public function get skillData() : SkillData
      {
         return m_skillData;
      }
      
      public function releaseFromServer() : void
      {
         if(GameData.g_id != m_roleData.id)
         {
            switchState(m_stateRelease);
         }
      }
      
      public function get bulletData() : ShootData
      {
         return null;
      }
      
      public function get index() : int
      {
         return 0;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         if(m_speedDown == true)
         {
            RenderContainerControl.getInstance().changeAllSpeed(1);
         }
         if(m_roleData && m_roleData.id == GameData.g_id)
         {
            GameData.me.hasMiss = false;
            GameData.me.hasHitStop = false;
         }
         resumeSkill(0);
         if(m_statePrepare)
         {
            m_statePrepare.destroy();
            m_stateRelease.destroy();
            m_stateComplete.destroy();
            m_statePrepare.removeEventListener("complete",onStatePrepareComplete);
            m_stateRelease.removeEventListener("complete",onStateReleaseComplete);
            m_stateComplete.removeEventListener("complete",onStateCompleteComplete);
            m_stateRelease.removeEventListener("startHistest",onStateStartHittest);
         }
         if(m_skillDamageDelayTimer)
         {
            m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.START_HURTSTOP,onDamageDelayStartHurtStop);
            m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.HAS_MISS,onHasMiss);
         }
         m_hitAutoCast = false;
         m_stateComplete = null;
         m_stateRelease = null;
         m_statePrepare = null;
         m_roleData = null;
         m_skillData = null;
         m_skillDamageDelayTimer = null;
         m_currentState = null;
      }
   }
}

