package control.skill.state
{
   import data.IroleData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class StateSkillPrepareWaitForServer extends EventDispatcher implements IStateSkill
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_prepareTime:int;
      
      private var m_prepareAction:int;
      
      public function StateSkillPrepareWaitForServer(param1:SkillData, param2:IroleData)
      {
         super();
         m_skillData = param1;
         m_roleData = param2;
         m_prepareTime = param1.prepareTime;
         m_prepareAction = param1.prepareAction;
      }
      
      public function start() : void
      {
         if(m_prepareTime <= 0)
         {
            dispatchEvent(new Event("complete"));
            return;
         }
         if(m_skillData && m_skillData.prepareAction > 0)
         {
            m_roleData.actID = m_skillData.prepareAction;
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
         m_skillData = null;
         m_roleData = null;
      }
   }
}

