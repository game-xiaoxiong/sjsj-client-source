package control.hurt.act
{
   import control.effect.HitEffectControl;
   import control.events.DamageDelayEvent;
   import control.hurt.IHurtAct;
   import control.player.AttackControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillDamageDelayTimer;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.PlayerData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import func.traveler.TravelerControll;
   import render.IRenderItem;
   import render.sceneEffect.DoubleHitEffect;
   import soundPlayer.EffectSoundControl;
   
   public class HurtActSupper extends EventDispatcher implements IHurtAct
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_attackerData:IroleData;
      
      private var m_hurtData:HurtData;
      
      private var m_complete:Boolean;
      
      private var m_skillDamageDelayTimer:SkillDamageDelayTimer;
      
      private var m_index:int;
      
      private var m_effectTimes:int;
      
      public function HurtActSupper(param1:SkillData, param2:IroleData, param3:HurtData, param4:SkillDamageDelayTimer)
      {
         super();
         this.m_skillData = param1;
         this.m_roleData = param2;
         this.m_hurtData = param3;
         m_attackerData = HitTestCampManage.getRoleById(m_hurtData.m_attackerID);
         this.m_skillDamageDelayTimer = param4;
      }
      
      public function act() : void
      {
         this.setSkillDamageDelay();
      }
      
      private function setSkillDamageDelay() : void
      {
         if(this.m_skillDamageDelayTimer == null)
         {
            this.effectRole();
            this.m_complete = true;
            dispatchEvent(new Event("complete"));
            return;
         }
         if(this.m_skillDamageDelayTimer.duration <= 0 && this.m_skillDamageDelayTimer.Arrived)
         {
            this.effectRole();
            this.m_complete = true;
            dispatchEvent(new Event("complete"));
         }
         else
         {
            this.m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.START_HURTSTOP,this.onDamageDelayStartHurtStop);
            this.m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.COMPLETE,this.onComplete);
            this.m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.TIME_OUT,this.onComplete);
         }
      }
      
      private function onComplete(param1:DamageDelayEvent) : void
      {
         this.m_complete = true;
         dispatchEvent(new Event("complete"));
      }
      
      private function onDamageDelayStartHurtStop(param1:DamageDelayEvent) : void
      {
         this.effectRole();
      }
      
      private function effectRole() : void
      {
         showNumber();
         if(this.m_hurtData.m_isAllDeadID != 0 && m_hurtData.m_isAllDeadID == m_roleData.id)
         {
            m_hurtData.m_isAllDeadID = 0;
            AttackControl.getInstance().killAllMonster(m_hurtData.m_attackerID,m_hurtData.m_attackerDir,m_hurtData.m_hurterID);
         }
         dispatchEvent(new Event("open"));
         var _loc1_:IRenderItem = RoleMonsterControl.getInstance().getMonster(m_roleData.id);
         var _loc2_:IRenderItem = RolePlayerControl.getInstance().getPlayer(m_hurtData.m_attackerID);
         EffectSoundControl.getInstance().addBaTiHit();
      }
      
      private function showNumber() : void
      {
         var _loc1_:int = 0;
         if(m_hurtData.m_crit != 3)
         {
            if(m_hurtData.m_hurterID == GameData.g_id)
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 4 : 2,m_hurtData.m_hurterHP / m_skillData.damageDelay.length,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            else
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 1 : 2,m_hurtData.m_hurterHP / m_skillData.damageDelay.length,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            _loc1_ = int(m_skillData.hurtEffect);
            if(m_attackerData && m_attackerData.id > 0 && m_skillData.getSkinHurtEffect((m_attackerData as PlayerData).skinItem) > 0)
            {
               _loc1_ = int(m_skillData.getSkinHurtEffect((m_attackerData as PlayerData).skinItem));
            }
            HitEffectControl.addHitEffect(_loc1_,m_roleData,m_attackerData);
         }
         if(m_hurtData.m_crit == 2)
         {
            HitEffectControl.addHitEffect(15,m_roleData,m_attackerData);
         }
         DoubleHitEffect.getInstance().doubleHit(m_hurtData.m_attackerID);
         this.m_effectTimes++;
      }
      
      public function get skillData() : SkillData
      {
         return this.m_skillData;
      }
      
      public function get hurtData() : HurtData
      {
         return this.m_hurtData;
      }
      
      public function get roleData() : IroleData
      {
         return this.m_roleData;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function set index(param1:int) : void
      {
         this.m_index = param1;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_complete && this.m_roleData)
         {
            this.m_complete = true;
            dispatchEvent(new Event("complete"));
         }
      }
      
      public function destroy() : void
      {
         while(this.m_effectTimes < this.m_skillData.damageDelay.length)
         {
            this.showNumber();
         }
         if(this.m_skillDamageDelayTimer)
         {
            this.m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.TIME_OUT,this.onComplete);
            this.m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.START_HURTSTOP,this.onDamageDelayStartHurtStop);
            this.m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.COMPLETE,this.onComplete);
         }
         this.m_skillData = null;
         this.m_roleData = null;
         this.m_hurtData = null;
         this.m_skillDamageDelayTimer = null;
      }
   }
}

