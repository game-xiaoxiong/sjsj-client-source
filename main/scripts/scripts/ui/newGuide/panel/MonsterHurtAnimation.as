package ui.newGuide.panel
{
   import animation.BaseTween;
   import animation.ITween;
   import animation.ITweenAnimation;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.data.DataSkillControl;
   import control.effect.EffectControl;
   import control.effect.HitEffectControl;
   import control.map.MapGridControl;
   import control.player.ActionControl;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.MonsterData;
   import data.RoleData;
   import data.ShootData;
   import data.TestResult;
   import data.skill.SkillData;
   import flash.events.Event;
   import render.IRenderItem;
   import render.role.Monster4Story;
   import wx.core.UIComponent;
   
   public class MonsterHurtAnimation extends UIComponent implements ITween
   {
      
      private var m_monsterImage:Monster4Story;
      
      private var m_monsterData:MonsterData;
      
      private var m_acttackerData:RoleData;
      
      private var m_ox:int;
      
      private var m_oy:int;
      
      private var m_delayTime:int = 0;
      
      private var m_flagTime:int = 0;
      
      private var m_isHurt:Boolean = false;
      
      private var m_isSetedMove:Boolean = false;
      
      private var m_actTweens:Array = [];
      
      private var m_countHurtTime:Boolean = false;
      
      private var testH:Number = 2147483647;
      
      public function MonsterHurtAnimation(param1:Monster4Story, param2:MonsterData)
      {
         super();
         m_monsterImage = param1;
         m_monsterData = param2;
         m_ox = m_monsterData.x;
         m_oy = m_monsterData.y;
      }
      
      public function getShootHurt(param1:int, param2:IroleData) : void
      {
         var _loc3_:ShootData = DataSkillControl.getInstance().getShootSkillDataFromListOrXML(param1);
         HitEffectControl.addHitEffect(_loc3_.hurtEffect,m_monsterData,param2,m_monsterImage.parent);
         m_monsterData.actID = _loc3_.hurtAction;
         if(m_isHurt == false)
         {
            m_flagTime = 0;
            TweenControl.getInstance().addTween(this);
            m_isHurt = true;
            m_delayTime = _loc3_.hurtActionTime;
         }
         else
         {
            m_delayTime -= m_flagTime;
            m_delayTime += _loc3_.hurtActionTime;
         }
         moveRole(_loc3_.hurtMoveLens[0],_loc3_.hurtMoveLens[1],_loc3_.hurtMoveLens[2]);
         m_monsterImage.reset(m_monsterData);
      }
      
      public function beSafe() : void
      {
         var _loc1_:ITweenAnimation = null;
         for each(_loc1_ in m_actTweens)
         {
            _loc1_.destroy();
         }
         m_monsterData.actID = 1;
         m_monsterData.x = m_ox;
         m_monsterData.y = m_oy;
         m_monsterData.h = 0;
         m_monsterImage.reset(m_monsterData);
         m_actTweens.length = 0;
         m_isHurt = false;
      }
      
      public function getSkillHurt(param1:int, param2:IroleData) : void
      {
         var _loc3_:SkillData = GameData.g_skillAll.getSkill(param1);
         if(m_isHurt == false)
         {
            m_flagTime = 0;
            TweenControl.getInstance().addTween(this);
            m_isHurt = true;
            m_delayTime = _loc3_.hurtActionTime;
         }
         else
         {
            m_delayTime -= m_flagTime;
            m_delayTime += _loc3_.hurtActionTime;
         }
         HitEffectControl.addHitEffect(_loc3_.hurtEffect,m_monsterData,param2,m_monsterImage.parent);
         m_monsterData.actID = _loc3_.hurtAction;
         m_monsterImage.reset(m_monsterData);
      }
      
      private function hurtEnd() : void
      {
         m_delayTime = 0;
         m_flagTime = 0;
         m_isHurt = false;
         if(!(m_monsterData.actID >= 10 && m_monsterData.actID <= 12))
         {
            m_monsterData.actID = 1;
            m_monsterImage.reset(m_monsterData);
         }
      }
      
      private function actRole(param1:SkillData, param2:HurtData) : void
      {
         var _loc4_:* = null;
         var _loc3_:* = null;
         if(!m_monsterData)
         {
            destroy();
            return;
         }
         if(param1 && m_monsterData)
         {
            m_monsterData.addHurtTime = param1.addHurtTime;
         }
         m_monsterData.panelDir = param2.m_attackerDir * -1;
         m_monsterData.actID = 0;
         m_monsterData.actID = param2.m_hurterAction;
         m_monsterData.addHurtTime = 0;
      }
      
      private function effectRole(param1:HurtData) : void
      {
         if(param1.m_finalHP <= 0)
         {
            EffectControl.getInstance().addMonsterDeathEffect(m_monsterData);
            BuffControl.getInstance().removeRoleBuffContainer(m_monsterData);
         }
         var _loc2_:IRenderItem = m_monsterImage;
      }
      
      private function caculateTweenToValues(param1:int, param2:int, param3:int) : Array
      {
         var _loc4_:Array = [];
         if(m_monsterData.panelDir == 0)
         {
            m_monsterData.panelDir = 1;
         }
         var _loc5_:int = m_monsterData.x + param1;
         var _loc7_:int = m_monsterData.y + param2;
         var _loc6_:int = m_monsterData.h + param3 * -1;
         if(_loc6_ > 0)
         {
            _loc6_ = 0;
         }
         if(_loc5_ < 0)
         {
            _loc5_ = 0;
         }
         var _loc8_:TestResult = MapGridControl.getInstance().hitTestMap(m_monsterData.x,m_monsterData.y,_loc5_,_loc7_);
         if(_loc8_.ceaseX)
         {
            _loc5_ = MapGridControl.getInstance().hitTestMapHurt(m_monsterData.x,m_monsterData.y,_loc5_,_loc7_).value;
         }
         if(_loc8_.ceaseY)
         {
            _loc7_ = int(m_monsterData.y);
         }
         _loc4_.push(_loc5_);
         _loc4_.push(_loc7_);
         _loc4_.push(_loc6_);
         return _loc4_;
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
         }
         return _loc2_;
      }
      
      private function moveRole(param1:int, param2:int, param3:int) : void
      {
         var _loc7_:ITweenAnimation = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         m_isSetedMove = true;
         var _loc4_:Array = caculateTweenToValues(param1,param2,param3);
         _loc5_ = getHMoveTime(-param3);
         if(param3 != 0)
         {
            _loc6_ = _loc5_;
            _loc7_ = new BaseTween(false);
            _loc7_.tweenType = 5;
            _loc7_.start(m_monsterData,"h",m_monsterData.h,-param3 + m_monsterData.h,_loc6_,0);
            m_actTweens.push(_loc7_);
            _loc5_ = getHMoveTime(-param3 + m_monsterData.h);
            _loc7_ = new BaseTween(false);
            _loc7_.tweenType = 6;
            _loc7_.start(m_monsterData,"h",-param3 + m_monsterData.h,0,_loc5_,_loc6_);
            _loc7_.addEventListener("complete",onFlyDownComplete);
            m_actTweens.push(_loc7_);
         }
         if(param1 != 0)
         {
            _loc7_ = new BaseTween(false);
            _loc7_.tweenType = 1;
            if(param3 != 0)
            {
               _loc7_.start(m_monsterData,"x",m_monsterData.x,_loc4_[0],_loc6_ + _loc5_,0);
            }
            else
            {
               _loc7_.start(m_monsterData,"x",m_monsterData.x,_loc4_[0],_loc5_,0);
            }
            m_actTweens.push(_loc7_);
         }
         if(param2 != 0)
         {
            _loc7_ = new BaseTween(false);
            _loc7_.tweenType = 1;
            _loc7_.start(m_monsterData,"y",m_monsterData.y,_loc4_[1],0,0);
            m_actTweens.push(_loc7_);
         }
      }
      
      private function refreshActTweens(param1:uint) : void
      {
         var _loc2_:ITweenAnimation = null;
         for each(_loc2_ in m_actTweens)
         {
            _loc2_.refresh(param1);
         }
      }
      
      private function onFlyDownComplete(param1:Event) : void
      {
         m_monsterData.actID = 12;
         m_monsterImage.reset(m_monsterData);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_isHurt)
         {
            m_flagTime += param1;
            if(m_flagTime >= m_delayTime)
            {
               hurtEnd();
            }
         }
         refreshActTweens(param1);
      }
   }
}

