package control.skill.act
{
   import control.MessageControl;
   import control.data.DataSkillControl;
   import control.events.DataRoleEvent;
   import control.player.me.SkillMeActControl;
   import control.skill.ISkillAct;
   import control.skill.SkillActControl;
   import control.skill.state.IStateSkill;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import func.orbment.skill.OrbmentSkillConfig;
   import func.orbment.skillAnimation.OrbmentSkillAnimationControl;
   import ui.loading.ReleaseBar;
   import ui.shortcut.ShortcutControl;
   import utils.BattleUtils;
   
   public class SkillActSelectPoint extends EventDispatcher implements ISkillAct
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_complete:Boolean;
      
      private var m_currentTime:int;
      
      private var m_prepareTime:int;
      
      private var m_preparePassed:int;
      
      private var m_casted:Boolean;
      
      private var m_isNext:Boolean;
      
      public function SkillActSelectPoint(param1:SkillData, param2:IroleData, param3:Boolean = false)
      {
         super();
         m_skillData = param1;
         m_roleData = param2;
         m_isNext = param3;
      }
      
      public function get index() : int
      {
         return 0;
      }
      
      public function get skillData() : SkillData
      {
         return m_skillData;
      }
      
      public function get bulletData() : ShootData
      {
         return null;
      }
      
      public function get stateComplete() : IStateSkill
      {
         return null;
      }
      
      public function get target() : IroleData
      {
         return m_roleData;
      }
      
      public function act() : void
      {
         var _loc1_:int = 0;
         ShortcutControl.getInstance().getShortcutView().lockTheKeyBar();
         if(m_skillData.prepareTime > 0)
         {
            m_roleData.actID = m_skillData.prepareAction;
            m_prepareTime = m_skillData.prepareTime;
            BattleUtils.createData(m_skillData.id,0);
         }
         if(m_roleData.id == GameData.g_id)
         {
            if(!m_isNext)
            {
               _loc1_ = m_skillData.x * m_roleData.panelDir;
               SkillActControl.getInstance().showSelectCircle(_loc1_,0);
            }
            else
            {
               SkillActControl.getInstance().showSelectCircle(GameData.me.skillReleaseX - GameData.me.x,GameData.me.skillReleaseY - GameData.me.y);
            }
            MessageControl.getInstance().sendSkillPrepare(m_roleData,m_skillData);
         }
         if(m_roleData)
         {
            m_roleData.h = 0;
         }
         if(m_isNext)
         {
            SkillActControl.getInstance().isPrepareSkill = true;
            m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onChangeToJump);
         }
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Point = null;
         dispatchEvent(new Event("enterFrame"));
         if(m_casted)
         {
            return;
         }
         m_currentTime += param1;
         if(m_currentTime >= m_skillData.hitDelay + m_skillData.prepareTime)
         {
            m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,onChangeToJump);
            m_roleData.actID = m_skillData.attackActions[0];
            m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            if(m_roleData.id == GameData.g_id)
            {
               if(!this.m_isNext)
               {
                  ReleaseBar.getInstance().refreshBar(1,m_skillData.prepareTime,m_skillData.prepareTime,m_skillData.name);
               }
               _loc2_ = SkillActControl.getInstance().getSelectCircleXY();
               GameData.me.skillReleaseX = _loc2_.x;
               GameData.me.skillReleaseY = _loc2_.y;
               DataSkillControl.changeSkillCoolDown(m_roleData,m_skillData,true);
               MessageControl.getInstance().sendSkillCMD(m_roleData,m_skillData);
            }
            m_casted = true;
            if(this.m_roleData && this.m_roleData is PlayerData && OrbmentSkillConfig.getInstance().checkIsOrbmentSkill(this.m_skillData.id))
            {
               trace("使用星魂技能:",m_skillData.id,"类型:",m_skillData.type);
               OrbmentSkillAnimationControl.getInstance().showAnimation(m_roleData as PlayerData,this.m_skillData);
            }
            if(m_roleData.id == GameData.g_id)
            {
               this.checkNextSkill();
            }
         }
         else if(GameData.g_id == m_roleData.id)
         {
            if(!this.m_isNext)
            {
               ReleaseBar.getInstance().refreshBar(1,m_currentTime,m_skillData.prepareTime,m_skillData.name);
            }
         }
      }
      
      private function checkNextSkill() : void
      {
         var _loc2_:SkillData = null;
         var _loc1_:int = getNextSkill();
         if(_loc1_ != 0)
         {
            _loc2_ = GameData.g_skillList.getSkill(_loc1_);
         }
         if(_loc2_)
         {
            if(!(_loc2_ && _loc2_.type == 7))
            {
               SkillActControl.getInstance().removeSelectCircle();
            }
            m_complete = true;
            dispatchEvent(new Event("complete"));
            SkillMeActControl.getInstance().actNextSkill(_loc1_);
         }
         else
         {
            SkillActControl.getInstance().removeSelectCircle();
         }
      }
      
      private function getNextSkill() : int
      {
         if(this.m_skillData.nextSkill[0])
         {
            return this.m_skillData.nextSkill[0];
         }
         return 0;
      }
      
      private function onActIdChange(param1:Event) : void
      {
         var _loc2_:IroleData = param1.target as IroleData;
         _loc2_.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         _loc2_.removeEventListener(DataRoleEvent.CHANGE_ACTION,onChangeToJump);
         m_complete = true;
         dispatchEvent(new Event("complete"));
      }
      
      private function onChangeToJump(param1:Event) : void
      {
         var _loc2_:IroleData = param1.target as IroleData;
         if(_loc2_.actID == 5 || _loc2_.actID == 35)
         {
            onActIdChange(param1);
         }
      }
      
      public function destroy() : void
      {
         if(m_roleData.id == GameData.g_id)
         {
            SkillActControl.getInstance().removeSelectCircle();
         }
         SkillActControl.getInstance().isPrepareSkill = false;
         m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         m_roleData = null;
         m_skillData = null;
         ReleaseBar.getInstance().breakBar();
         ShortcutControl.getInstance().getShortcutView().unLockTheKeyBar();
      }
      
      public function cancel() : Boolean
      {
         return false;
      }
      
      public function set doKeyDown(param1:Boolean) : void
      {
      }
      
      public function hitAutoCast() : Boolean
      {
         return false;
      }
      
      public function releaseFromServer() : void
      {
      }
   }
}

