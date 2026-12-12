package control.hurt.act
{
   import control.effect.HitEffectControl;
   import control.hurt.IHurtAct;
   import control.skill.HitTestCampManage;
   import control.skill.SkillDamageDelayTimer;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.skill.SkillData;
   import flash.events.EventDispatcher;
   import func.traveler.TravelerControll;
   
   public class NoHurtAct extends EventDispatcher implements IHurtAct
   {
      
      private var m_skillData:SkillData;
      
      private var m_damageDelay:SkillDamageDelayTimer;
      
      private var m_hurtData:HurtData;
      
      private var m_roleData:IroleData;
      
      private var m_attackerData:IroleData;
      
      private var m_hurtEffect:int;
      
      public function NoHurtAct(param1:int, param2:IroleData, param3:HurtData, param4:SkillDamageDelayTimer = null)
      {
         super();
         m_attackerData = HitTestCampManage.getRoleById(param3.m_attackerID);
         m_hurtData = param3;
         m_roleData = param2;
         m_damageDelay = param4;
         m_hurtEffect = param1;
         showEffect();
         destroy();
      }
      
      private function showEffect() : void
      {
         if(m_hurtData.m_crit != 3)
         {
            if(m_hurtData.m_hurterID == GameData.g_id)
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 4 : 2,m_hurtData.m_hurterHP,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            else
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 1 : 2,m_hurtData.m_hurterHP,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            HitEffectControl.addHitEffect(m_hurtEffect,m_roleData,m_attackerData);
         }
         if(m_hurtData.m_crit == 2)
         {
            HitEffectControl.addHitEffect(15,m_roleData,m_attackerData);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function destroy() : void
      {
         m_attackerData = null;
         m_skillData = null;
         m_hurtData = null;
         m_roleData = null;
         m_damageDelay = null;
      }
      
      public function get skillData() : SkillData
      {
         return null;
      }
      
      public function get hurtData() : HurtData
      {
         return null;
      }
      
      public function get roleData() : IroleData
      {
         return null;
      }
      
      public function get index() : int
      {
         return 0;
      }
      
      public function set index(param1:int) : void
      {
      }
      
      public function act() : void
      {
      }
   }
}

