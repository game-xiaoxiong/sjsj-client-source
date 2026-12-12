package func.anniversary.handBookTask
{
   import data.newTask.NewSubTaskData;
   import data.propData.PropBaseData;
   import func.mission.DataSubMissionControl;
   import utils.CommonUtils;
   
   public class AnniversaryHandBookTaskData
   {
      
      private var m_taskId:int;
      
      private var m_rewardList:Array;
      
      private var m_subTask:NewSubTaskData;
      
      private var m_puzzleStatus:int;
      
      private var m_avatarName:String;
      
      public function AnniversaryHandBookTaskData(param1:Object)
      {
         super();
         m_taskId = param1["TaskId"];
         m_rewardList = CommonUtils.readRewardArrFromXML(param1["RewardList"]);
         m_subTask = DataSubMissionControl.getInstance().getSubTask(param1["CondId"]);
         m_avatarName = param1["AvatarName"];
      }
      
      public function get taskId() : int
      {
         return m_taskId;
      }
      
      public function getRewardByIndex(param1:int) : PropBaseData
      {
         return m_rewardList[param1];
      }
      
      public function get subTask() : NewSubTaskData
      {
         return m_subTask;
      }
      
      public function get puzzleStatus() : int
      {
         return m_puzzleStatus;
      }
      
      public function set puzzleStatus(param1:int) : void
      {
         m_puzzleStatus = param1;
      }
      
      public function get avatarName() : String
      {
         return m_avatarName;
      }
   }
}

