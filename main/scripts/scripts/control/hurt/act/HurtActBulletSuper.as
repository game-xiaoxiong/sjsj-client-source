package control.hurt.act
{
   import control.effect.HitEffectControl;
   import control.hurt.IHurtAct;
   import control.player.AttackControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import func.traveler.TravelerControll;
   import render.IRenderItem;
   import render.sceneEffect.DoubleHitEffect;
   import soundPlayer.EffectSoundControl;
   
   public class HurtActBulletSuper extends EventDispatcher implements IHurtAct
   {
      
      private var m_shootData:ShootData;
      
      private var m_roleData:IroleData;
      
      private var m_hurtData:HurtData;
      
      private var m_attackerData:IroleData;
      
      private var m_complete:Boolean;
      
      private var m_index:int;
      
      public function HurtActBulletSuper(param1:HurtData, param2:IroleData, param3:ShootData)
      {
         super();
         this.m_roleData = param2;
         this.m_hurtData = param1;
         this.m_shootData = param3;
         m_attackerData = HitTestCampManage.getRoleById(m_hurtData.m_attackerID);
      }
      
      public function act() : void
      {
         this.effectRole();
         this.actRole();
      }
      
      public function get skillData() : SkillData
      {
         return null;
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
      
      private function effectRole() : void
      {
         if(m_hurtData.m_crit != 3)
         {
            if(m_hurtData.m_hurterID == GameData.g_id)
            {
               HitEffectControl.addHitNumber(4,this.m_hurtData.m_hurterHP,this.m_roleData.x,this.m_roleData.y + this.m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            else
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 1 : 2,this.m_hurtData.m_hurterHP,this.m_roleData.x,this.m_roleData.y + this.m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
         }
         HitEffectControl.addHitEffect(m_shootData.hurtEffect,m_roleData,m_attackerData);
         if(this.m_hurtData.m_crit == 2)
         {
            HitEffectControl.addHitEffect(15,m_roleData,m_attackerData);
         }
         DoubleHitEffect.getInstance().doubleHit(this.m_hurtData.m_attackerID);
         if(this.m_hurtData.m_isAllDeadID != 0 && this.m_hurtData.m_isAllDeadID == this.m_roleData.id)
         {
            this.m_hurtData.m_isAllDeadID = 0;
            AttackControl.getInstance().killAllMonster(this.m_hurtData.m_attackerID,this.m_hurtData.m_attackerDir,this.m_hurtData.m_hurterID);
         }
         var _loc1_:IRenderItem = RoleMonsterControl.getInstance().getMonster(m_roleData.id);
         var _loc2_:IRenderItem = RolePlayerControl.getInstance().getPlayer(m_hurtData.m_attackerID);
         EffectSoundControl.getInstance().addBaTiHit();
      }
      
      private function actRole() : void
      {
         dispatchEvent(new Event("complete"));
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function destroy() : void
      {
         this.m_roleData = null;
         this.m_hurtData = null;
         this.m_shootData = null;
      }
   }
}

