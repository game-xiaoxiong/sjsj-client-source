package control.hurt.act
{
   import animation.BaseTween;
   import animation.ITweenAnimation;
   import cfg.staticCFG;
   import control.buff.BuffControl;
   import control.data.DataActionControl;
   import control.effect.HitEffectControl;
   import control.events.DamageDelayEvent;
   import control.events.DataRoleEvent;
   import control.hurt.IHurtAct;
   import control.map.MapGridControl;
   import control.player.ActionControl;
   import control.player.AttackControl;
   import control.player.RoleBulletControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.player.RoleSceneEffectControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkiilShootDamageDelayTimer;
   import control.skill.SkillActControl;
   import data.ActionData;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.ShootData;
   import data.TestResult;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import func.traveler.TravelerControll;
   import net.protocol.fight.Send;
   import render.IRenderItem;
   import render.sceneEffect.DoubleHitEffect;
   import soundPlayer.EffectSoundControl;
   import utils.BattleUtils;
   
   public class HurtActBullet extends EventDispatcher implements IHurtAct
   {
      
      private var m_hurtData:HurtData;
      
      private var m_roleData:IroleData;
      
      private var m_attackerData:IroleData;
      
      private var m_actTweens:Array;
      
      private var m_shootData:ShootData;
      
      private var m_complete:Boolean;
      
      private var m_isSetedAct:Boolean;
      
      private var m_isSetedMove:Boolean;
      
      private var m_moveTime:int;
      
      private var m_hurtRid:int = 1;
      
      private var m_index:int;
      
      private var m_flyDownAct:int;
      
      private var m_invincibleBuff:Boolean = false;
      
      private var m_isOpened:Boolean;
      
      private var m_isStop:Boolean;
      
      private var m_skillDamageDelayTimer:SkiilShootDamageDelayTimer;
      
      private var m_hurtStopTime:int;
      
      private var m_effectTimes:int;
      
      public function HurtActBullet(param1:HurtData, param2:IroleData, param3:ShootData, param4:SkiilShootDamageDelayTimer)
      {
         super();
         m_hurtData = param1;
         m_roleData = param2;
         m_shootData = param3;
         m_attackerData = HitTestCampManage.getRoleById(m_hurtData.m_attackerID);
         m_actTweens = [];
         m_skillDamageDelayTimer = param4;
      }
      
      public function act() : void
      {
         checkDamageDelayTimer(m_skillDamageDelayTimer);
      }
      
      private function checkDamageDelayTimer(param1:SkiilShootDamageDelayTimer) : void
      {
         m_skillDamageDelayTimer = param1;
         if(m_skillDamageDelayTimer == null)
         {
            stop();
         }
         else
         {
            if(m_skillDamageDelayTimer.duration <= 0 && m_skillDamageDelayTimer.Arrived)
            {
               stop();
            }
            m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.TIME_OUT,onDamageDelayTimeOut);
            m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.START_HURTSTOP,onDamageDelayStartHurtStop);
         }
      }
      
      private function onDamageDelayTimeOut(param1:DamageDelayEvent) : void
      {
         if(m_shootData == null)
         {
            return;
         }
         if(m_effectTimes != m_shootData.damageDelay.length)
         {
            stop();
         }
      }
      
      private function onDamageDelayStartHurtStop(param1:DamageDelayEvent) : void
      {
         if(m_shootData == null)
         {
            return;
         }
         if(m_effectTimes != m_shootData.damageDelay.length)
         {
            stop();
         }
      }
      
      public function stop() : void
      {
         var _loc1_:int = 0;
         if(!m_isOpened)
         {
            dispatchEvent(new Event("open"));
            m_isOpened = true;
         }
         m_isStop = true;
         if(m_roleData == null)
         {
            return;
         }
         effectRole();
         actRole();
         m_effectTimes = m_effectTimes + 1;
         if(m_shootData)
         {
            _loc1_ = int(m_shootData.hitStop);
            m_roleData.pauseTime = _loc1_;
            m_hurtStopTime = _loc1_;
         }
         m_roleData.dir = 0;
         m_isSetedMove = false;
      }
      
      public function get skillData() : SkillData
      {
         return null;
      }
      
      public function get hurtData() : HurtData
      {
         return m_hurtData;
      }
      
      public function get roleData() : IroleData
      {
         return m_roleData;
      }
      
      private function effectRole() : void
      {
         var _loc1_:int = 1;
         if(m_shootData.damageDelay && m_shootData.damageDelay.length > 1)
         {
            _loc1_ = int(m_shootData.damageDelay.length);
         }
         var _loc3_:int = m_hurtData.m_hurterHP / _loc1_;
         if(m_hurtData.m_hurterID == GameData.g_id)
         {
            HitEffectControl.addHitNumber(m_hurtData.m_crit == 0 ? 4 : 2,_loc3_,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer);
            TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
         }
         else
         {
            HitEffectControl.addHitNumber(m_hurtData.m_crit == 0 ? 1 : 2,_loc3_,m_roleData.x,m_roleData.y + m_roleData.h,m_roleData.buffContainer,m_hurtData.activeType,m_hurtData.isRestraint);
            TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
         }
         HitEffectControl.addHitEffect(m_shootData.hurtEffect,m_roleData,m_attackerData);
         if(m_hurtData.m_crit == 2)
         {
            HitEffectControl.addHitEffect(15,m_roleData,m_attackerData);
         }
         if(m_roleData.id == GameData.me.id)
         {
            BattleUtils.createShootData(m_shootData.shootid,5,m_hurtData.m_hurterHP);
         }
         DoubleHitEffect.getInstance().doubleHit(m_hurtData.m_attackerID);
         if(this.m_hurtData.m_isAllDeadID != 0 && m_hurtData.m_isAllDeadID == m_roleData.id)
         {
            m_hurtData.m_isAllDeadID = 0;
            AttackControl.getInstance().killAllMonster(m_hurtData.m_attackerID,m_hurtData.m_attackerDir,m_hurtData.m_hurterID);
         }
         var _loc2_:IRenderItem = RoleMonsterControl.getInstance().getMonster(m_roleData.id);
         var _loc4_:IRenderItem = RolePlayerControl.getInstance().getPlayer(m_hurtData.m_attackerID);
         EffectSoundControl.getInstance().addNormalHit();
      }
      
      private function actRole() : void
      {
         var _loc3_:IRenderItem = null;
         var _loc1_:ActionData = null;
         var _loc2_:ITweenAnimation = null;
         if(m_isSetedAct == false)
         {
            if(m_shootData && m_roleData)
            {
               m_roleData.addHurtTime = m_shootData.addHurtTime;
            }
            if(m_roleData.buffContainer == null || !m_roleData.buffContainer.blockHurtAct(m_hurtData))
            {
               SkillActControl.getInstance().killSkillWhenHurtByOtherRole(m_roleData);
               if(m_roleData.id > 0)
               {
                  RoleBulletControl.getInstance().removeBulletByHurt(m_roleData.id);
               }
               ActionControl.getInstance().forceRemoveJumpUpAndDown(m_roleData);
               if(m_hurtData.m_hurterAction == 8 || m_hurtData.m_hurterAction == 9)
               {
                  if(m_roleData.id > 0)
                  {
                     _loc3_ = RolePlayerControl.getInstance().getPlayer(this.m_roleData.id);
                     _loc3_.refresh(0);
                  }
               }
            }
            else if(m_roleData.buffContainer != null && Boolean(m_roleData.buffContainer.blockHurtAct(m_hurtData)) && Boolean(m_roleData.buffContainer.blockKeyMove(-1)))
            {
               if(m_roleData.h < 0)
               {
                  ActionControl.getInstance().startJumpDown(m_roleData);
               }
            }
            m_roleData.panelDir = m_hurtData.m_attackerDir * -1;
            if(m_hurtData.m_hurterAction == 8 || m_hurtData.m_hurterAction == 9)
            {
               m_flyDownAct = m_hurtData.m_hurterAction;
            }
            else
            {
               m_flyDownAct = 12;
            }
            if(m_roleData.h < 0 && (m_roleData.actID == 11 || m_roleData.actID == 10))
            {
               m_flyDownAct = 12;
            }
            else if(SkillActControl.getInstance().checkIsInterruptSkill(this.m_roleData.id))
            {
               m_roleData.actID = 0;
               m_roleData.actID = m_hurtData.m_hurterAction;
            }
            if(!m_roleData.isDead)
            {
               if(m_hurtData.m_hurterHMove != 0)
               {
                  m_hurtRid = 1;
               }
               else if(m_roleData.h < 0)
               {
                  m_hurtRid = 1;
                  _loc2_ = new BaseTween();
                  _loc2_.tweenType = 6;
                  m_actTweens.push(_loc2_);
                  _loc2_.addEventListener("complete",onFlyDownComplete);
                  _loc2_.start(m_roleData,"h",m_roleData.h,0,getHMoveTime(m_roleData.h),0);
               }
               else
               {
                  _loc1_ = DataActionControl.getInstance().getMonsterActionData("ACT_monster",m_roleData.classID,m_roleData.actID);
                  if(!_loc1_)
                  {
                     _loc1_ = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_roleData.classID,m_roleData.suitBodyId,m_roleData.actID);
                  }
                  m_hurtRid = _loc1_.m_rid;
                  m_roleData.h = 0;
               }
               if(m_roleData)
               {
                  m_roleData.addHurtTime = 0;
               }
            }
            else
            {
               m_hurtRid = 13;
               m_flyDownAct = 13;
            }
            if(m_roleData.id == GameData.me.id)
            {
               BattleUtils.createShootData(m_shootData.shootid,4,0);
            }
            m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            m_isSetedAct = true;
         }
      }
      
      private function onActIdChange(param1:Event) : void
      {
         var _loc2_:IroleData = param1.target as IroleData;
         if(_loc2_.actID == 12 && (m_hurtRid == 1 || m_hurtRid == 33 || m_hurtRid == 38 || m_hurtRid == 50))
         {
            if(_loc2_.id > 0 && Boolean(staticCFG.isPkMode))
            {
               m_invincibleBuff = true;
            }
         }
         var _loc3_:int = int(_loc2_.actID);
         if(_loc3_ == 3 || _loc3_ == 32 || _loc3_ == 37 || _loc3_ == 34)
         {
            _loc3_ = 1;
         }
         if(m_hurtRid == _loc3_)
         {
            _loc2_.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            if(m_invincibleBuff == true)
            {
               BuffControl.getInstance().addBuff(701,m_roleData.id,0,0,500);
            }
            completeHurt();
         }
      }
      
      private function refreshTweens(param1:int) : void
      {
         var _loc2_:ITweenAnimation = null;
         for each(_loc2_ in m_actTweens)
         {
            _loc2_.refresh(param1);
         }
      }
      
      private function clearTweens() : void
      {
         var _loc1_:ITweenAnimation = null;
         for each(_loc1_ in m_actTweens)
         {
            _loc1_.destroy();
         }
         m_actTweens.length = 0;
      }
      
      private function caculateTweenToValues() : Array
      {
         var _loc1_:Array = [];
         if(m_roleData.panelDir == 0)
         {
            m_roleData.panelDir = 1;
         }
         var _loc2_:int = m_roleData.x + m_hurtData.hurterXMove;
         var _loc4_:int = m_roleData.y + m_hurtData.m_hurterYMove;
         var _loc3_:int = m_roleData.h + m_hurtData.m_hurterHMove * -1;
         if(_loc3_ > 0)
         {
            _loc3_ = 0;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         var _loc5_:TestResult = MapGridControl.getInstance().hitTestMap(m_roleData.x,m_roleData.y,_loc2_,_loc4_);
         if(_loc5_.ceaseX)
         {
            _loc2_ = MapGridControl.getInstance().hitTestMapHurt(m_roleData.x,m_roleData.y,_loc2_,_loc4_).value;
         }
         if(_loc5_.ceaseY)
         {
            _loc4_ = int(m_roleData.y);
         }
         _loc1_.push(_loc2_);
         _loc1_.push(_loc4_);
         _loc1_.push(_loc3_);
         return _loc1_;
      }
      
      private function getHMoveTime(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 != 0)
         {
            _loc2_ = ActionControl.getJumpTime(param1);
         }
         else
         {
            _loc2_ = 50;
            if(m_hurtData.moveTime2 > 0)
            {
               _loc2_ = int(m_hurtData.moveTime2);
            }
         }
         return _loc2_;
      }
      
      private function moveRole() : void
      {
         var _loc3_:ITweenAnimation = null;
         var _loc2_:int = 0;
         if(m_isSetedMove)
         {
            return;
         }
         m_isSetedMove = true;
         var _loc1_:Array = caculateTweenToValues();
         m_moveTime = getHMoveTime(-m_hurtData.m_hurterHMove);
         if(m_shootData && m_shootData.attackDown && m_roleData.h != 0)
         {
            _loc2_ = getHMoveTime(m_roleData.h);
            _loc3_ = new BaseTween();
            _loc3_.tweenType = 6;
            _loc3_.start(m_roleData,"h",m_roleData.h,0,m_moveTime,0);
            _loc3_.addEventListener("complete",onFlyDownComplete);
            m_actTweens.push(_loc3_);
            trace("受击偏移   ",_loc1_,new Error("受击偏移").getStackTrace());
         }
         else if(m_hurtData.m_hurterHMove > 0)
         {
            _loc2_ = m_moveTime;
            _loc3_ = new BaseTween();
            _loc3_.tweenType = 5;
            _loc3_.start(m_roleData,"h",m_roleData.h,-m_hurtData.m_hurterHMove + m_roleData.h,m_moveTime,0);
            m_actTweens.push(_loc3_);
            m_moveTime = getHMoveTime(-m_hurtData.m_hurterHMove + m_roleData.h);
            _loc3_ = new BaseTween();
            _loc3_.tweenType = 6;
            _loc3_.start(m_roleData,"h",-m_hurtData.m_hurterHMove + m_roleData.h,0,m_moveTime,_loc2_);
            _loc3_.addEventListener("complete",onFlyDownComplete);
            m_actTweens.push(_loc3_);
         }
         else if(m_hurtData.m_hurterHMove < 0 && m_roleData.h != 0)
         {
            _loc2_ = getHMoveTime(m_roleData.h);
            _loc3_ = new BaseTween();
            _loc3_.tweenType = 6;
            _loc3_.start(m_roleData,"h",m_roleData.h,0,m_moveTime,0);
            _loc3_.addEventListener("complete",onFlyDownComplete);
            m_actTweens.push(_loc3_);
         }
         if(m_hurtData.hurterXMove != 0)
         {
            _loc3_ = new BaseTween();
            _loc3_.tweenType = 1;
            if(m_hurtData.m_hurterHMove != 0)
            {
               _loc3_.start(m_roleData,"x",m_roleData.x,_loc1_[0],_loc2_ + m_moveTime);
            }
            else
            {
               _loc3_.start(m_roleData,"x",m_roleData.x,_loc1_[0],m_moveTime);
            }
            m_actTweens.push(_loc3_);
            if(this.m_hurtData.checkHitBlock)
            {
               _loc3_.isHitBlock = true;
               _loc3_.hitBlockValue = _loc1_[0];
               _loc3_.addEventListener("HURT_HIT_BLOCK",hitBlockChange);
            }
         }
         if(m_hurtData.m_hurterYMove != 0)
         {
            _loc3_ = new BaseTween();
            _loc3_.tweenType = 1;
            _loc3_.start(m_roleData,"y",m_roleData.y,_loc1_[1],0);
            m_actTweens.push(_loc3_);
         }
      }
      
      private function hitBlockChange(param1:Event = null) : void
      {
         if(this.hurtData.checkHitBlockMove[2] != 0)
         {
            Send.sendAttackMove2(this.m_roleData.id);
         }
      }
      
      private function onFlyDownComplete(param1:Event) : void
      {
         param1.target.removeEventListener("complete",onFlyDownComplete);
         RoleSceneEffectControl.getInstance().addEffectItem(13,m_roleData.x,m_roleData.y);
         m_roleData.actID = this.m_flyDownAct;
         if(m_hurtData && m_hurtData.m_hurterHMove > 0)
         {
            ActionControl.getInstance().directlySendMove(m_roleData);
         }
         if(m_shootData && m_shootData.attackDown)
         {
            m_roleData.h = 0;
         }
      }
      
      private function completeHurt() : void
      {
         m_roleData.h = 0;
         m_complete = true;
         m_invincibleBuff = false;
         dispatchEvent(new Event("complete"));
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_roleData == null)
         {
            return;
         }
         if(this.m_roleData.buffContainer && this.m_roleData.buffContainer.pauseSkill())
         {
            return;
         }
         if(this.m_roleData.isDead && Boolean(this.m_roleData.isRemoveFromStage))
         {
            this.completeHurt();
            return;
         }
         if(m_isStop)
         {
            this.m_hurtStopTime -= param1;
            if(this.m_hurtStopTime > 0)
            {
               return;
            }
            if(SkillActControl.getInstance().checkIsInterruptSkill(this.m_roleData.id))
            {
               this.moveRole();
            }
            resume();
         }
         refreshTweens(param1);
         m_hurtStopTime = 0;
      }
      
      public function destroy() : void
      {
         clearTweens();
         resume();
         m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         m_roleData = null;
         m_hurtData = null;
         m_actTweens.length = 0;
         m_actTweens = null;
         m_hurtRid = -1;
         m_shootData = null;
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
      }
      
      private function resume() : void
      {
         this.m_isStop = false;
         this.m_roleData.pauseTime = 0;
      }
   }
}

