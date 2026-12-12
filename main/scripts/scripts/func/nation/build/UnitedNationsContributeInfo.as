package func.nation.build
{
   import data.newTask.NewSubTaskData;
   import func.mission.DataSubMissionControl;
   
   public class UnitedNationsContributeInfo
   {
      
      private var m_index:int;
      
      private var m_subTask:NewSubTaskData;
      
      private var m_addPop:int;
      
      private var m_delPop:int;
      
      private var m_addGlory:int;
      
      public function UnitedNationsContributeInfo(param1:Object)
      {
         super();
         m_index = param1.ContributeId;
         m_subTask = DataSubMissionControl.getInstance().getSubTask(param1.ConditionId);
         m_addPop = param1.AddPop;
         m_delPop = param1.DelPop;
         m_addGlory = param1.AddGlory;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get subTask() : NewSubTaskData
      {
         return m_subTask;
      }
      
      public function get addPop() : int
      {
         return this.m_addPop;
      }
      
      public function get delPop() : int
      {
         return this.m_delPop;
      }
      
      public function get addGlory() : int
      {
         return this.m_addGlory;
      }
   }
}

