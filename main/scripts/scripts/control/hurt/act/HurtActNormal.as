package control.hurt.act
{
   import animation.BaseTween;
   import animation.ITweenAnimation;
   import animation.TweenAnimationContainer;
   import cfg.constCFG;
   import cfg.staticCFG;
   import control.buff.BuffControl;
   import control.data.DataActionControl;
   import control.effect.HitEffectControl;
   import control.events.DamageDelayEvent;
   import control.events.DataRoleEvent;
   import control.hurt.IHurtAct;
   import control.map.MapGridControl;
   import control.player.ActionControl;
   import control.player.RoleBulletControl;
   import control.player.RolePlayerControl;
   import control.player.RoleSceneEffectControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import control.skill.SkillDamageDelayTimer;
   import data.ActionData;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.PlayerData;
   import data.TestResult;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import func.traveler.TravelerControll;
   import net.protocol.fight.Send;
   import render.IRenderItem;
   import render.role.Player;
   import render.sceneEffect.DoubleHitEffect;
   import soundPlayer.EffectSoundControl;
   import utils.BattleUtils;
   
   public class HurtActNormal extends EventDispatcher implements IHurtAct
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_hurtData:HurtData;
      
      private var m_attackerData:IroleData;
      
      private var m_skillDamageDelayTimer:SkillDamageDelayTimer;
      
      private var m_hurtStopTime:int;
      
      private var m_totalTime:int;
      
      private var m_complete:Boolean;
      
      private var m_index:int;
      
      private var m_isStop:Boolean;
      
      private var m_actTweens:TweenAnimationContainer;
      
      private var m_unStopTween:TweenAnimationContainer;
      
      private var m_moveTime:int;
      
      private var m_isSetedAct:Boolean;
      
      private var m_isSetedMove:Boolean;
      
      private var m_hurtRid:int = 1;
      
      private var m_hurtRid2:int = 1;
      
      private var m_flyDownAct:int;
      
      private var m_effectTimes:int;
      
      private var m_isOpened:Boolean;
      
      private var m_test:int;
      
      private var m_damageNumber:int;
      
      private var m_invincibleBuff:Boolean = false;
      
      private var m_endPoint:Point;
      
      private var m_startPoint:Point;
      
      private var m_stopTime:int;
      
      public function HurtActNormal(param1:SkillData, param2:IroleData, param3:HurtData, param4:SkillDamageDelayTimer)
      {
         super();
         this.m_skillData = param1;
         this.m_roleData = param2;
         this.m_hurtData = param3;
         this.m_actTweens = new TweenAnimationContainer();
         this.m_unStopTween = new TweenAnimationContainer();
         m_attackerData = HitTestCampManage.getRoleById(m_hurtData.m_attackerID);
         this.m_skillDamageDelayTimer = param4;
      }
      
      public function act() : void
      {
         this.checkDamageDelayTimer(this.m_skillDamageDelayTimer);
      }
      
      private function checkDamageDelayTimer(param1:SkillDamageDelayTimer) : void
      {
         this.m_skillDamageDelayTimer = param1;
         if(this.m_skillDamageDelayTimer == null)
         {
            this.stop();
         }
         else
         {
            this.m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.TIME_OUT,this.onDamageDelayTimeOut);
            this.m_skillDamageDelayTimer.addEventListener(DamageDelayEvent.START_HURTSTOP,this.onDamageDelayStartHurtStop);
            if(this.m_skillDamageDelayTimer.duration <= 0 && this.m_skillDamageDelayTimer.Arrived)
            {
               this.m_skillDamageDelayTimer.stopOnce();
            }
         }
      }
      
      private function onDamageDelayTimeOut(param1:DamageDelayEvent) : void
      {
         if(this.m_effectTimes != this.m_skillData.damageDelay.length)
         {
            this.stop();
         }
      }
      
      private function onDamageDelayStartHurtStop(param1:DamageDelayEvent) : void
      {
         if(this.m_effectTimes != this.m_skillData.damageDelay.length)
         {
            this.stop();
         }
      }
      
      private function effectRole() : void
      {
         var _loc5_:IRenderItem = null;
         var _loc2_:IRenderItem = null;
         var _loc3_:Player = null;
         var _loc4_:Player = null;
         var _loc1_:int = 0;
         if(this.m_skillData)
         {
            if(!m_skillDamageDelayTimer)
            {
               m_damageNumber = m_hurtData.m_hurterHP;
            }
            else if(m_skillDamageDelayTimer.index + 1 == m_skillData.damageDelay.length)
            {
               m_damageNumber = m_hurtData.m_hurterHP - int(m_hurtData.m_hurterHP / m_skillData.damageDelay.length) * m_skillDamageDelayTimer.index;
            }
            else
            {
               m_damageNumber = m_hurtData.m_hurterHP / m_skillData.damageDelay.length;
            }
            if(m_hurtData.m_hurterID == GameData.g_id)
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 4 : 2,m_damageNumber,this.m_roleData.x,this.m_roleData.y + this.m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            else
            {
               HitEffectControl.addHitNumber(this.m_hurtData.m_crit == 0 ? 1 : 2,m_damageNumber,this.m_roleData.x,this.m_roleData.y + this.m_roleData.h,m_roleData.buffContainer);
               TravelerControll.instance.culTravelerSkill(m_roleData,m_hurtData.m_hurterHP,m_attackerData);
            }
            if(m_roleData.id == GameData.me.id)
            {
               BattleUtils.createData(m_skillData.id,5,m_damageNumber);
            }
            _loc5_ = RolePlayerControl.getInstance().getPlayer(m_hurtData.m_attackerID);
            _loc2_ = RolePlayerControl.getInstance().getPlayer(m_roleData.id);
            _loc3_ = _loc5_ as Player;
            _loc4_ = _loc2_ as Player;
            if(_loc3_ && _loc3_.data.buffContainer)
            {
               if(_loc3_.data.buffContainer.getBuffById(30101101) && this.m_hurtData.m_crit == 1)
               {
                  _loc4_.startSoulBreak();
               }
            }
            EffectSoundControl.getInstance().addNormalHit();
            if(this.m_hurtData.m_crit == 2)
            {
               HitEffectControl.addHitEffect(15,m_roleData,m_attackerData);
            }
            _loc1_ = int(m_skillData.hurtEffect);
            if(m_attackerData && m_attackerData.id > 0 && m_skillData.getSkinHurtEffect((m_attackerData as PlayerData).skinItem) > 0)
            {
               _loc1_ = int(m_skillData.getSkinHurtEffect((m_attackerData as PlayerData).skinItem));
            }
            HitEffectControl.addHitEffect(_loc1_,m_roleData,m_attackerData);
            DoubleHitEffect.getInstance().doubleHit(m_hurtData.m_attackerID);
         }
         this.m_effectTimes++;
      }
      
      private function actRole() : void
      {
         var _loc3_:IRenderItem = null;
         var _loc1_:ActionData = null;
         var _loc2_:ITweenAnimation = null;
         if(m_isSetedAct == false)
         {
            if(m_skillData && m_roleData)
            {
               m_roleData.addHurtTime = m_skillData.addHurtTime;
            }
            if(!m_roleData.buffContainer || !m_roleData.buffContainer.blockHurtAct(m_hurtData))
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
                     _loc3_ = RolePlayerControl.getInstance().getPlayer(m_roleData.id);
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
            else if(m_roleData.actID == 12 && m_roleData.HP > 0)
            {
               if(m_hurtData.m_hurterHMove != 0)
               {
                  if(SkillActControl.getInstance().checkIsInterruptSkill(m_roleData.id))
                  {
                     m_roleData.actID = 0;
                     m_roleData.actID = m_hurtData.m_hurterAction;
                  }
                  if(m_roleData.id == GameData.me.id)
                  {
                     BattleUtils.createData(m_skillData.id,4,0);
                  }
               }
            }
            else
            {
               if(SkillActControl.getInstance().checkIsInterruptSkill(m_roleData.id))
               {
                  m_roleData.actID = 0;
                  m_roleData.actID = m_hurtData.m_hurterAction;
               }
               if(m_roleData.id == GameData.me.id)
               {
                  BattleUtils.createData(m_skillData.id,4,0);
               }
            }
            if(!m_roleData.isDead)
            {
               if(m_hurtData.m_hurterHMove != 0)
               {
                  m_hurtRid = 1;
                  m_hurtRid2 = 3;
               }
               else if(m_roleData.h < 0)
               {
                  m_hurtRid = 1;
                  m_hurtRid2 = 3;
                  _loc2_ = new BaseTween();
                  _loc2_.tweenType = 6;
                  _loc2_.addEventListener("complete",onFlyDownComplete);
                  m_unStopTween.addAnimation(_loc2_);
                  _loc2_.start(m_roleData,"h",m_roleData.h,0,getHMoveTime(m_roleData.h),0);
                  trace("flyDown");
               }
               else if(m_roleData.actID == 12)
               {
                  m_hurtRid = 1;
                  m_hurtRid2 = 3;
                  this.checkAddInvincibleBuff(m_roleData);
               }
               else if(!m_roleData.buffContainer || !m_roleData.buffContainer.blockHurtAct(m_hurtData))
               {
                  _loc1_ = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_roleData.classID,m_roleData.suitBodyId,m_roleData.actID);
                  m_hurtRid = _loc1_.m_rid;
                  m_hurtRid2 = m_hurtRid;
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
               m_hurtRid2 = m_hurtRid;
               m_flyDownAct = 13;
            }
            m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            m_isSetedAct = true;
         }
      }
      
      private function onActIdChange(param1:Event) : void
      {
         var _loc2_:IroleData = param1.target as IroleData;
         this.checkAddInvincibleBuff(_loc2_);
         if(m_hurtRid == _loc2_.actID || m_hurtRid2 == _loc2_.actID)
         {
            if(m_hurtData && m_hurtData.m_hurterHMove > 0)
            {
               ActionControl.getInstance().directlySendMove(m_roleData);
            }
            if(m_invincibleBuff == true)
            {
               BuffControl.getInstance().addBuff(701,m_roleData.id,0,0,500);
            }
            _loc2_.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            completeHurt();
         }
      }
      
      private function checkAddInvincibleBuff(param1:IroleData) : void
      {
         if(param1.actID == 12 && (m_hurtRid == 1 || m_hurtRid == 33 || m_hurtRid == 38))
         {
            if(param1.id > 0 && Boolean(staticCFG.isPkMode))
            {
               m_invincibleBuff = true;
            }
         }
      }
      
      private function stop() : void
      {
         var _loc1_:int = 0;
         if(!this.m_isOpened)
         {
            dispatchEvent(new Event("open"));
            this.m_isOpened = true;
         }
         this.m_isStop = true;
         if(this.m_roleData == null)
         {
            return;
         }
         this.effectRole();
         this.actRole();
         if(this.m_skillData)
         {
            _loc1_ = int(m_skillData.hitStop);
            this.m_roleData.pauseTime = _loc1_;
            this.m_hurtStopTime = _loc1_;
         }
         this.m_roleData.dir = 0;
         m_isSetedMove = false;
         this.m_actTweens.clear();
      }
      
      private function resume() : void
      {
         this.m_isStop = false;
         this.m_roleData.pauseTime = 0;
      }
      
      private function refreshTweens(param1:int) : void
      {
         if(this.m_actTweens)
         {
            this.m_actTweens.refresh(param1);
         }
         if(this.m_unStopTween)
         {
            this.m_unStopTween.refresh(param1);
         }
      }
      
      private function caculateTweenToValues() : Array
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:TestResult = null;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = [];
         if(this.m_roleData.panelDir == 0)
         {
            this.m_roleData.panelDir = 1;
         }
         var _loc8_:int = int(this.m_skillData.damageDelay.length);
         var _loc10_:Number = 1 / _loc8_;
         if(!m_endPoint)
         {
            _loc5_ = this.m_roleData.x + this.m_hurtData.hurterXMove;
            _loc7_ = this.m_roleData.y + this.m_hurtData.m_hurterYMove;
            if(_loc5_ < 0)
            {
               _loc5_ = 0;
            }
            _loc1_ = MapGridControl.getInstance().hitTestMap(this.m_roleData.x,this.m_roleData.y,_loc5_,_loc7_);
            if(_loc1_.ceaseX)
            {
               _loc5_ = MapGridControl.getInstance().hitTestMapHurt(this.m_roleData.x,this.m_roleData.y,_loc5_,_loc7_).value;
            }
            if(_loc1_.ceaseY)
            {
               _loc7_ = int(this.m_roleData.y);
            }
            m_endPoint = new Point(_loc5_,_loc7_);
            m_startPoint = new Point(m_roleData.x,m_roleData.y);
         }
         var _loc2_:int = m_roleData.h + m_hurtData.m_hurterHMove * _loc10_ * -1;
         if(_loc2_ > 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ == 0 && _loc8_ != this.m_stopTime)
         {
            _loc9_ = this.m_endPoint.x - this.m_startPoint.x;
            _loc4_ = this.m_hurtData.hurterXMove * _loc10_ * this.m_stopTime;
            if(Math.abs(_loc4_) > Math.abs(_loc9_))
            {
               _loc4_ = _loc9_;
            }
            _loc6_ = this.m_startPoint.x + _loc4_;
            _loc3_.push(_loc6_);
         }
         else
         {
            _loc3_.push(m_endPoint.x);
         }
         _loc3_.push(m_endPoint.y);
         _loc3_.push(_loc2_);
         return _loc3_;
      }
      
      private function getHMoveTime(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 != 0)
         {
            _loc2_ = ActionControl.getJumpTime(param1) * constCFG.DROP_TIME_FIX_CONST;
         }
         else
         {
            _loc2_ = m_skillData.hurtMoveTimes[1] / this.m_skillData.damageDelay.length;
            if(m_hurtData.moveTime2 > 0)
            {
               _loc2_ = m_hurtData.moveTime2 / this.m_skillData.damageDelay.length;
            }
         }
         return _loc2_;
      }
      
      private function getDownMoveTime(param1:int) : int
      {
         var _loc2_:int = 150;
         if(param1 != 0)
         {
            _loc2_ = ActionControl.getJumpTime(param1) * constCFG.DROP_TIME_FIX_CONST / 2.5;
         }
         return _loc2_;
      }
      
      private function onFlyUpComplete(param1:Event) : void
      {
         param1.target.removeEventListener("complete",this.onFlyUpComplete);
         this.m_moveTime = this.getHMoveTime(this.m_roleData.h);
         var _loc2_:ITweenAnimation = new BaseTween();
         _loc2_.tweenType = 6;
         _loc2_.start(this.m_roleData,"h",this.m_roleData.h,0,this.m_moveTime,0);
         _loc2_.addEventListener("complete",this.onFlyDownComplete);
         this.m_actTweens.addAnimation(_loc2_);
      }
      
      private function moveRole() : void
      {
         var _loc5_:ITweenAnimation = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         if(this.m_isSetedMove)
         {
            return;
         }
         m_stopTime = m_stopTime + 1;
         this.m_isSetedMove = true;
         var _loc1_:Array = this.caculateTweenToValues();
         var _loc3_:int = _loc1_[2] - this.m_roleData.h;
         var _loc4_:int = _loc1_[0] - this.m_roleData.x;
         var _loc7_:int = _loc1_[1] - this.m_roleData.y;
         this.m_moveTime = this.getHMoveTime(_loc3_);
         if(this.m_skillData.attackMoveDown == 1 || this.m_skillData.attackMoveDown == 2)
         {
            _loc5_ = new BaseTween();
            _loc8_ = getDownMoveTime(this.m_roleData.h);
            _loc5_.tweenType = 6;
            _loc5_.start(this.m_roleData,"h",this.m_roleData.h,0,_loc8_,0);
            this.m_actTweens.addAnimation(_loc5_);
            _loc5_.addEventListener("complete",this.onFlyDownComplete);
         }
         else if(_loc3_ != 0)
         {
            _loc5_ = new BaseTween();
            _loc5_.tweenType = 5;
            _loc5_.start(this.m_roleData,"h",this.m_roleData.h,_loc3_ + this.m_roleData.h,this.m_moveTime,0);
            this.m_actTweens.addAnimation(_loc5_);
            _loc5_.addEventListener("complete",this.onFlyUpComplete);
         }
         var _loc2_:int = this.getHMoveTime(_loc1_[2]);
         if(_loc4_ != 0)
         {
            _loc5_ = new BaseTween();
            _loc5_.tweenType = 1;
            if(_loc3_ != 0)
            {
               _loc5_.start(this.m_roleData,"x",this.m_roleData.x,_loc1_[0],_loc2_ + this.m_moveTime);
            }
            else
            {
               _loc5_.start(this.m_roleData,"x",this.m_roleData.x,_loc1_[0],this.m_moveTime);
            }
            this.m_actTweens.addAnimation(_loc5_);
            if(this.m_hurtData.checkHitBlock)
            {
               _loc5_.isHitBlock = true;
               _loc5_.hitBlockValue = _loc1_[0];
               _loc5_.addEventListener("HURT_HIT_BLOCK",hitBlockChange);
            }
         }
         else if(this.m_hurtData.checkHitBlock)
         {
            this.hitBlockChange();
         }
         if(_loc7_ != 0)
         {
            _loc5_ = new BaseTween();
            _loc5_.tweenType = 1;
            _loc5_.start(this.m_roleData,"y",this.m_roleData.y,_loc1_[1],0);
            this.m_actTweens.addAnimation(_loc5_);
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
         m_roleData.actID = m_flyDownAct;
         if(m_hurtData && m_hurtData.m_hurterHMove > 0)
         {
            ActionControl.getInstance().directlySendMove(m_roleData);
         }
      }
      
      private function completeHurt() : void
      {
         trace("结束受击");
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
         if(this.m_isStop)
         {
            this.m_hurtStopTime -= param1;
            if(this.m_hurtStopTime > 0)
            {
               return;
            }
            this.moveRole();
            this.resume();
         }
         this.refreshTweens(param1);
         this.m_hurtStopTime = 0;
      }
      
      public function destroy() : void
      {
         this.m_actTweens.clear();
         this.m_unStopTween.clear();
         this.resume();
         if(this.m_skillDamageDelayTimer)
         {
            this.m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.TIME_OUT,this.onDamageDelayTimeOut);
            this.m_skillDamageDelayTimer.removeEventListener(DamageDelayEvent.START_HURTSTOP,this.onDamageDelayStartHurtStop);
         }
         this.m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,this.onActIdChange);
         this.m_hurtRid = -1;
         this.m_skillData = null;
         this.m_roleData = null;
         this.m_hurtData = null;
         this.m_skillDamageDelayTimer = null;
         this.m_actTweens = null;
         m_unStopTween = null;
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
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function set index(param1:int) : void
      {
         this.m_index = param1;
      }
   }
}

