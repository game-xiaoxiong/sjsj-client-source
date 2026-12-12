package control.skill.act
{
   import control.MessageControl;
   import control.data.DataSkillControl;
   import control.map.MapGridControl;
   import control.player.me.SkillMeActControl;
   import control.render.RenderContainerControl;
   import control.skill.ISkillAct;
   import control.skill.SkillActControl;
   import control.skill.state.IStateSkill;
   import data.GameData;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import ui.shortcut.ShortcutControl;
   
   public class SkillActAccumulate extends EventDispatcher implements ISkillAct
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_complete:Boolean;
      
      private var m_isAccumulateComplete:Boolean;
      
      private var m_started:Boolean;
      
      private var m_currentTime:int;
      
      private var m_showCircleSkill:SkillData;
      
      private var m_speedDown:Boolean;
      
      private var m_block:Boolean;
      
      public function SkillActAccumulate(param1:SkillData, param2:IroleData)
      {
         super();
         m_skillData = param1;
         m_roleData = param2;
         this.checkShowCircle();
      }
      
      private function checkShowCircle() : void
      {
         var _loc1_:SkillData = null;
         if(m_roleData.id == GameData.g_id)
         {
            _loc1_ = GameData.g_skillAll.getSkill(m_skillData.nextSkill[1]);
            if(_loc1_ && _loc1_.type == 8)
            {
               m_showCircleSkill = _loc1_;
            }
         }
      }
      
      public function get skillData() : SkillData
      {
         return m_skillData;
      }
      
      public function get target() : IroleData
      {
         return m_roleData;
      }
      
      public function act() : void
      {
         var _loc1_:Number = NaN;
         ShortcutControl.getInstance().getShortcutView().lockTheKeyBar();
         if(m_showCircleSkill)
         {
            SkillActControl.getInstance().showSelectCircle(0,0);
         }
         if(this.checkSpeedDown())
         {
            RenderContainerControl.getInstance().changeAllSpeed(0);
            RenderContainerControl.getInstance().changeOneSpeed(this.m_roleData,1);
            m_speedDown = true;
         }
         if(m_started == false)
         {
            DataSkillControl.changeSkillCoolDown(m_roleData,m_skillData,false);
            m_roleData.actID = m_skillData.attackActions[0];
            m_started = true;
            GameData.me.skillReleaseX = m_roleData.x;
            GameData.me.skillReleaseY = m_roleData.y;
            MessageControl.getInstance().sendSkillCMD(m_roleData,m_skillData);
         }
         else
         {
            if(m_isAccumulateComplete)
            {
               SkillMeActControl.getInstance().actNextSkill(m_skillData.nextSkill[0],1,true);
            }
            else
            {
               _loc1_ = m_currentTime / m_skillData.hitDelay;
               SkillMeActControl.getInstance().actNextSkill(m_skillData.nextSkill[1],_loc1_,true);
            }
            m_complete = true;
            if(m_showCircleSkill)
            {
               SkillActControl.getInstance().removeSelectCircle();
            }
            dispatchEvent(new Event("complete"));
         }
         if(m_roleData && !m_roleData.isChangeHeight)
         {
            m_roleData.h = 0;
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
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Point = null;
         dispatchEvent(new Event("enterFrame"));
         m_currentTime += param1;
         if(!m_block && m_showCircleSkill)
         {
            _loc2_ = m_showCircleSkill.getPoint(new Point(GameData.me.x,GameData.me.y),GameData.me.panelDir,m_currentTime * 1 / m_skillData.hitDelay);
            if(MapGridControl.getInstance().checkCanMove(_loc2_.x,_loc2_.y))
            {
               SkillActControl.getInstance().moveCircle(_loc2_.x,_loc2_.y);
            }
            else
            {
               m_block = true;
            }
         }
         if(m_currentTime >= m_skillData.hitDelay)
         {
            m_isAccumulateComplete = true;
            if(m_skillData.accumulateSkillAuto && m_roleData.id == GameData.g_id)
            {
               act();
            }
         }
      }
      
      public function destroy() : void
      {
         if(m_speedDown == true)
         {
            RenderContainerControl.getInstance().changeAllSpeed(1);
         }
         m_skillData = null;
         m_roleData = null;
         ShortcutControl.getInstance().getShortcutView().unLockTheKeyBar();
         if(m_showCircleSkill)
         {
            SkillActControl.getInstance().removeSelectCircle();
         }
      }
      
      public function cancel() : Boolean
      {
         return false;
      }
      
      public function releaseFromServer() : void
      {
      }
      
      public function set doKeyDown(param1:Boolean) : void
      {
      }
      
      public function hitAutoCast() : Boolean
      {
         return false;
      }
      
      public function get stateComplete() : IStateSkill
      {
         return null;
      }
      
      public function get bulletData() : ShootData
      {
         return null;
      }
      
      public function get index() : int
      {
         return 0;
      }
   }
}

