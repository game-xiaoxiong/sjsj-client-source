package control.skill.state
{
   import control.data.DataSkillControl;
   import control.player.ActionControl;
   import control.player.me.SkillMeActControl;
   import control.skill.SkillActControl;
   import data.GameData;
   import data.IroleData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class StateSkillComplete extends EventDispatcher implements IStateSkill
   {
      
      private var m_roleData:IroleData;
      
      private var m_skillData:SkillData;
      
      private var m_releaseTime:int;
      
      public function StateSkillComplete(param1:SkillData, param2:IroleData)
      {
         super();
         m_roleData = param2;
         m_skillData = param1;
      }
      
      public function checkSkill(param1:int) : Boolean
      {
         return this.m_skillData && this.m_skillData.id == param1;
      }
      
      public function getSkillData() : SkillData
      {
         return this.m_skillData;
      }
      
      public function start() : void
      {
         if(!m_skillData || m_skillData.releaseTime <= 0)
         {
            stateComplete();
            return;
         }
         if(m_skillData.releaseAction > 0)
         {
            m_roleData.actID = m_skillData.releaseAction;
         }
         DataSkillControl.changeSkillCoolDown(m_roleData,m_skillData,false);
      }
      
      public function stateComplete() : void
      {
         if(m_skillData)
         {
            if(m_skillData.releaseAction > 0)
            {
               m_roleData.actID = 1;
            }
            if(m_skillData.isShowAct)
            {
               if(m_skillData.isEffectByGravity == 1)
               {
                  ActionControl.getInstance().addJumpUporJumpDownByActId(m_roleData);
               }
               else if(m_roleData.h != 0 && !m_roleData.isChangeHeight)
               {
                  if(m_roleData.id == GameData.me.id)
                  {
                     if(!SkillMeActControl.getInstance().keyCodeStiffAction)
                     {
                        ActionControl.getInstance().startJumpDown(m_roleData);
                     }
                  }
                  else
                  {
                     ActionControl.getInstance().startJumpDown(m_roleData);
                  }
               }
            }
         }
         dispatchEvent(new Event("complete"));
      }
      
      public function refresh(param1:int) : void
      {
         m_releaseTime += param1;
         if(m_releaseTime >= m_skillData.releaseTime)
         {
            stateComplete();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         if(m_skillData.releaseTime > 0)
         {
            DataSkillControl.changeSkillCoolDown(m_roleData,m_skillData,true);
         }
         if(m_skillData.id == 202106014 || m_skillData.boxid == 8 || m_skillData.boxid == 14 && m_skillData.id % 10 == 3)
         {
            SkillActControl.getInstance().removeAwakeSkillMovie();
         }
         m_roleData = null;
         m_skillData = null;
      }
   }
}

