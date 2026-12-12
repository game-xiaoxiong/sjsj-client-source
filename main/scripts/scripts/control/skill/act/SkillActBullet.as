package control.skill.act
{
   import control.events.DamageDelayEvent;
   import control.events.SkillEvent;
   import control.player.RoleBulletControl;
   import control.skill.ISkillAct;
   import control.skill.SkiilShootDamageDelayTimer;
   import control.skill.SkillActControl;
   import control.skill.SkillHitTestControl;
   import control.skill.state.IStateSkill;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.ShootData;
   import data.skill.SkillData;
   import data.skill.SpeedMath;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import ui.prompt.PromptControl;
   
   public class SkillActBullet extends EventDispatcher implements ISkillAct
   {
      
      private var m_data:ShootData;
      
      private var m_roleData:RoleData;
      
      private var m_sender:RoleData;
      
      private var m_trajectory:SpeedMath;
      
      private var m_complete:Boolean;
      
      private var m_hitTimes:int;
      
      private var testOrgX:int;
      
      private var m_damageDelay:SkiilShootDamageDelayTimer;
      
      private var m_hitStopTime:int;
      
      public function SkillActBullet(param1:ShootData, param2:SkiilShootDamageDelayTimer = null)
      {
         var _loc3_:int = 0;
         super();
         m_damageDelay = param2;
         m_data = param1;
         m_hitTimes = param1.lifecycle / param1.hitSpace;
         testOrgX = m_data.x;
         m_data.nextHitTime = m_data.startHitDelay;
         if(m_data.trajectory != 0)
         {
            if(m_data.trajectory == 4 || m_data.trajectory == 12)
            {
               _loc3_ = int(m_data.targetPlayerID);
            }
            else
            {
               _loc3_ = int(m_data.sendPlayerID);
            }
            if(_loc3_ > 0)
            {
               m_roleData = GameData.g_playerList.getPlayer(_loc3_);
            }
            else
            {
               m_roleData = GameData.g_monsterList.getMonster(_loc3_);
            }
            if(m_roleData)
            {
               m_trajectory = SpeedMath.getData(m_data,m_roleData);
            }
         }
         if(param1.isHung != 0)
         {
            if(param1.sendPlayerID > 0)
            {
               m_roleData = GameData.g_playerList.getPlayer(param1.sendPlayerID);
            }
            else if(param1.sendPlayerID < 0)
            {
               m_roleData = GameData.g_monsterList.getMonster(param1.sendPlayerID);
            }
         }
         initDamageDelayTimer();
      }
      
      public function forceSetHung(param1:PlayerData) : void
      {
         m_roleData = param1;
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:RoleData = null;
         var _loc3_:* = undefined;
         _loc2_ = null;
         _loc3_ = undefined;
         dispatchEvent(new Event("enterFrame"));
         m_hitStopTime -= param1;
         if(m_sender && this.m_data.hitStopTime > 0)
         {
            m_sender.pauseTime -= param1;
         }
         if(m_hitStopTime > 0)
         {
            return;
         }
         if(m_sender)
         {
            if(m_sender.pauseTime < 0)
            {
               m_sender.pauseTime = 0;
            }
         }
         if(m_data.showDelayTime > 0)
         {
            if(this.m_data.checkAction && this.m_data.checkAction.length > 0)
            {
               if(m_data.sendPlayerID > 0)
               {
                  _loc2_ = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
                  _loc3_ = _loc2_.actID;
                  if(_loc2_.buffActId && _loc2_.buffActId != 0)
                  {
                     _loc3_ = _loc2_.buffActId;
                  }
                  if(this.m_data.checkAction.indexOf(_loc3_) < 0)
                  {
                     RoleBulletControl.getInstance().removeBullet(m_data.id,0);
                     SkillActControl.getInstance().killSkillActBulletById(m_data.id);
                     return;
                  }
               }
            }
            if(this.m_data.checkActionAppear && this.m_data.checkActionAppear.length > 0)
            {
               if(m_data.sendPlayerID > 0)
               {
                  _loc2_ = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
                  _loc3_ = _loc2_.actID;
                  if(_loc2_.buffActId && _loc2_.buffActId != 0)
                  {
                     _loc3_ = _loc2_.buffActId;
                  }
                  if(this.m_data.checkActionAppear.indexOf(_loc3_) < 0)
                  {
                     RoleBulletControl.getInstance().removeBullet(m_data.id,0);
                     SkillActControl.getInstance().killSkillActBulletById(m_data.id);
                     return;
                  }
               }
            }
            if(m_data.showDelayTime > param1)
            {
               m_data.showDelayTime -= param1;
               param1 = 0;
               return;
            }
            m_data.showDelayTime = 0;
            param1 -= m_data.showDelayTime;
         }
         if(m_data.status == 1)
         {
            if(m_trajectory)
            {
               m_trajectory.updateSpeed(param1,m_data,m_roleData);
            }
            if(m_data.isHung != 0 && m_roleData)
            {
               m_data.dir = m_roleData.panelDir;
               m_data.x = m_roleData.x + m_data.placeX * m_roleData.panelDir;
               m_data.h = m_roleData.h + m_data.placeZ;
               if(m_data.rangeExpand && m_data.rangeExpand[1])
               {
                  m_data.y = m_roleData.y - m_data.placeY + m_data.rangeExpand[1] * m_data.rangeExpandTimes;
               }
               else
               {
                  m_data.y = m_roleData.y - m_data.placeY;
               }
            }
            if(m_data.nextHitTime - param1 <= 0)
            {
               if(m_hitTimes > 0)
               {
                  m_data.nextHitTime += m_data.hitSpace;
                  dispatchEvent(new SkillEvent("startHistest"));
                  m_hitTimes = m_hitTimes - 1;
               }
            }
            if(GameData.me && m_data.sendPlayerID == GameData.me.id)
            {
               if(m_data.destoryFlyItem > 0)
               {
                  SkillHitTestControl.getInstance().bulletHitTestNowFrame(m_data);
               }
            }
         }
         if(m_data.lifecycle <= 0)
         {
            if(testOrgX == m_data.x)
            {
            }
            onComplete();
            return;
         }
         if(m_trajectory && m_trajectory.isGoBack && m_roleData)
         {
            if(Math.abs(m_data.x - m_roleData.x) < 20)
            {
               m_data.lifecycle = 1;
               onComplete();
               return;
            }
         }
         m_data.nextHitTime -= param1;
      }
      
      private function onComplete() : void
      {
         if(m_complete)
         {
            return;
         }
         if(m_hitTimes > 0)
         {
            m_data.nextHitTime += m_data.hitSpace;
            m_hitTimes = m_hitTimes - 1;
            dispatchEvent(new SkillEvent("startHistest"));
         }
         m_complete = true;
         dispatchEvent(new Event("complete"));
      }
      
      public function get bulletData() : ShootData
      {
         return m_data;
      }
      
      public function get stateComplete() : IStateSkill
      {
         return null;
      }
      
      public function set doKeyDown(param1:Boolean) : void
      {
      }
      
      public function hitAutoCast() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         m_data = null;
      }
      
      public function act() : void
      {
      }
      
      public function cancel() : Boolean
      {
         return false;
      }
      
      public function releaseFromServer() : void
      {
      }
      
      public function get index() : int
      {
         return 0;
      }
      
      public function get skillData() : SkillData
      {
         return null;
      }
      
      public function get target() : IroleData
      {
         return null;
      }
      
      private function initDamageDelayTimer() : void
      {
         if(m_damageDelay)
         {
            m_damageDelay.addEventListener(DamageDelayEvent.START_HURTSTOP,onDamageDelayStartHurtStop);
         }
      }
      
      private function onDamageDelayStartHurtStop(param1:DamageDelayEvent) : void
      {
         if(m_data)
         {
            m_hitStopTime = m_data.hitStop;
            m_data.hitStopTime = m_hitStopTime;
            if(m_data.sendPlayerID > 0)
            {
               m_sender = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
            }
            else
            {
               m_sender = GameData.g_monsterList.getMonster(m_data.sendPlayerID);
            }
            if(m_data.shootid != 211806013)
            {
               if(m_sender)
               {
                  m_sender.pauseTime = m_hitStopTime;
               }
            }
            PromptControl.getInstance().debugText("time" + m_data.shootid + " id:" + m_data.id);
         }
      }
   }
}

