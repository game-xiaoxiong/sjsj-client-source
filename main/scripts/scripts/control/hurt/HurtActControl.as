package control.hurt
{
   import control.MessageControl;
   import control.TweenControl;
   import control.hurt.act.HurtActBullet;
   import control.hurt.act.HurtActBulletSuper;
   import control.hurt.act.HurtActMonster;
   import control.hurt.act.HurtActNormal;
   import control.hurt.act.HurtActSupper;
   import control.hurt.act.NoHurtAct;
   import control.skill.SkiilShootDamageDelayTimer;
   import control.skill.SkillActControl;
   import control.skill.SkillDamageDelayTimer;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import utils.BattleUtils;
   
   public class HurtActControl
   {
      
      private static var g_instance:HurtActControl;
      
      private var m_hurtActDic:Dictionary;
      
      private var m_hurtingDic:Dictionary;
      
      private var m_hurtIndex:int;
      
      public function HurtActControl()
      {
         super();
         m_hurtActDic = new Dictionary();
         m_hurtingDic = new Dictionary(true);
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : HurtActControl
      {
         if(g_instance == null)
         {
            g_instance = new HurtActControl();
         }
         return g_instance;
      }
      
      public function addHurtData(param1:HurtData, param2:SkillData, param3:IroleData, param4:int) : void
      {
         var _loc6_:IHurtAct = null;
         var _loc5_:SkillDamageDelayTimer = SkillActControl.getInstance().getSkillDamageDelayTimer(param1.m_attackerID,param1.m_skillID);
         if(param1.m_hurterAction == -2)
         {
            _loc6_ = new NoHurtAct(param2.hurtEffect,param3,param1,_loc5_);
            return;
         }
         if(param1.m_hurterAction == -1)
         {
            _loc6_ = new HurtActSupper(param2,param3,param1,_loc5_);
         }
         else
         {
            param3.curSkillID = 0;
            if(param3.id > 0)
            {
               _loc6_ = new HurtActNormal(param2,param3,param1,_loc5_);
            }
            else
            {
               _loc6_ = new HurtActMonster(param2,param3,param1,_loc5_);
            }
         }
         if(m_hurtActDic[param3.id] == null)
         {
            m_hurtActDic[param3.id] = [];
         }
         _loc6_.index = m_hurtIndex;
         m_hurtIndex = m_hurtIndex + 1;
         m_hurtActDic[param3.id].push(_loc6_);
         if(param1.m_attackerID == GameData.me.id && param2.completeAction == 1)
         {
            SkillActControl.getInstance().addSkillHurtDic(param1);
         }
         VibrateControl.getInstance().removeVibrateByOwnerID(param3.id);
         _loc6_.addEventListener("open",onHurtActOpen);
         _loc6_.act();
      }
      
      private function onHurtActOpen(param1:Event) : void
      {
         var _loc2_:IHurtAct = null;
         var _loc3_:IHurtAct = param1.target as IHurtAct;
         if(_loc3_.hurtData.m_hurterAction != -1)
         {
            _loc2_ = m_hurtingDic[_loc3_.roleData.id];
            if(_loc2_)
            {
               if(_loc2_.index > _loc3_.index)
               {
                  killHurtAct(_loc3_);
                  return;
               }
               killHurtAct(_loc2_);
            }
            if(_loc3_.roleData == null)
            {
               return;
            }
            this.addHurtingAct(_loc3_.roleData.id,_loc3_);
            if(_loc3_.hurtData.m_hurterAction >= 0)
            {
               SkillActControl.getInstance().removeSelectCircleWhenHurt(_loc3_.roleData.id);
            }
         }
         _loc3_.addEventListener("complete",this.onHurtActComplete);
         TweenControl.getInstance().addTween(_loc3_);
      }
      
      private function onHurtActComplete(param1:Event) : void
      {
         var _loc4_:IHurtAct = param1.target as IHurtAct;
         var _loc2_:Boolean = _loc4_.hurtData.m_hurterAction == -1 ? true : false;
         var _loc3_:IroleData = _loc4_.roleData;
         killHurtAct(_loc4_);
         if(_loc3_.id > 0 && _loc3_.id == GameData.g_id)
         {
            if(_loc2_)
            {
            }
            MessageControl.getInstance().sendMeMoveCMD(0);
         }
      }
      
      private function killHurtAct(param1:IHurtAct) : void
      {
         var _loc2_:IroleData = null;
         var _loc3_:int = 0;
         if(param1)
         {
            _loc2_ = param1.roleData;
            if(param1.hurtData.m_hurterAction != -1)
            {
               this.removeHurtingAct(_loc2_.id);
            }
            param1.removeEventListener("complete",onHurtActComplete);
            param1.removeEventListener("open",onHurtActOpen);
            param1.destroy();
            TweenControl.getInstance().removeTween(param1);
            _loc3_ = (m_hurtActDic[_loc2_.id] as Array).indexOf(param1);
            (m_hurtActDic[_loc2_.id] as Array).splice(_loc3_,1);
         }
      }
      
      public function killHurtActByRoleID(param1:int) : void
      {
         var _loc3_:IHurtAct = null;
         var _loc2_:Array = m_hurtActDic[param1] as Array;
         if(_loc2_)
         {
            for each(_loc3_ in _loc2_)
            {
               _loc3_.removeEventListener("complete",onHurtActComplete);
               _loc3_.removeEventListener("open",onHurtActOpen);
               _loc3_.destroy();
               TweenControl.getInstance().removeTween(_loc3_);
               this.removeHurtingAct(param1);
            }
            _loc2_.length = 0;
         }
         delete m_hurtActDic[param1];
      }
      
      public function addBulletHurtData(param1:HurtData, param2:IroleData, param3:ShootData) : void
      {
         var _loc5_:IHurtAct = null;
         var _loc6_:IHurtAct = null;
         var _loc4_:SkiilShootDamageDelayTimer = SkillActControl.getInstance().getSkillShootDamageDelayTimer(param3.id);
         BattleUtils.createHitData(param1.m_attackerID,param1.m_hurterID);
         if(param1.m_hurterAction == -2)
         {
            _loc5_ = new NoHurtAct(param3.hurtEffect,param2,param1);
            return;
         }
         if(param1.m_hurterAction == -1)
         {
            _loc5_ = new HurtActBulletSuper(param1,param2,param3);
         }
         else
         {
            _loc5_ = new HurtActBullet(param1,param2,param3,_loc4_);
         }
         if(m_hurtActDic[param2.id] == null)
         {
            m_hurtActDic[param2.id] = [];
         }
         _loc5_.index = m_hurtIndex;
         m_hurtIndex = m_hurtIndex + 1;
         m_hurtActDic[param2.id].push(_loc5_);
         if(param1.m_hurterAction != -1)
         {
            _loc6_ = this.m_hurtingDic[param2.id];
            if(_loc6_)
            {
               if(_loc6_.index > _loc5_.index)
               {
                  this.killHurtAct(_loc5_);
                  return;
               }
               this.killHurtAct(_loc6_);
            }
            this.addHurtingAct(param2.id,_loc5_);
         }
         VibrateControl.getInstance().removeVibrateByOwnerID(param2.id);
         if(param1.m_hurterAction >= 0)
         {
            SkillActControl.getInstance().removeSelectCircleWhenHurt(param2.id);
         }
         TweenControl.getInstance().addTween(_loc5_);
         _loc5_.addEventListener("complete",this.onHurtActComplete);
         _loc5_.act();
      }
      
      public function clear() : void
      {
         var _loc1_:Array = null;
         var _loc2_:IHurtAct = null;
         for each(_loc1_ in m_hurtActDic)
         {
            for each(_loc2_ in _loc1_)
            {
               _loc2_.removeEventListener("complete",onHurtActComplete);
               _loc2_.removeEventListener("open",onHurtActOpen);
               _loc2_.destroy();
               TweenControl.getInstance().removeTween(_loc2_);
            }
            _loc1_.length = 0;
         }
         m_hurtActDic = new Dictionary();
         m_hurtingDic = new Dictionary();
      }
      
      public function isHurting(param1:IroleData) : Boolean
      {
         return Boolean(m_hurtingDic[param1.id]);
      }
      
      private function addHurtingAct(param1:int, param2:IHurtAct) : void
      {
         m_hurtingDic[param1] = param2;
      }
      
      private function removeHurtingAct(param1:int) : void
      {
         delete m_hurtingDic[param1];
      }
   }
}

