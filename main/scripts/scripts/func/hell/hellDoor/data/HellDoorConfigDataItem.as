package func.hell.hellDoor.data
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.newTask.NewSubTaskData;
   import func.mission.DataSubMissionControl;
   
   public class HellDoorConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_missionId:int;
      
      private var m_startStoryId:int;
      
      private var m_endStoryId:int;
      
      private var m_packRewardId:int;
      
      private var m_missionName:String;
      
      private var m_rewardItem:PackRewardConfigDataItem;
      
      private var m_missionDataItem:NewSubTaskData;
      
      public function HellDoorConfigDataItem(param1:*)
      {
         super();
         m_id = int(param1["HellDoorMissionId"]);
         m_missionId = int(param1["MissionId"]);
         var _loc2_:NewSubTaskData = DataSubMissionControl.getInstance().getSubTask(m_missionId);
         m_missionDataItem = _loc2_;
         m_endStoryId = int(param1["AfterStoryId"]);
         m_startStoryId = int(param1["BeforeStoryId"]);
         m_missionName = param1["MissionName"];
         m_packRewardId = param1["PacksId"];
         var _loc3_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(m_packRewardId);
         m_rewardItem = _loc3_;
      }
      
      public function get missionDataItem() : NewSubTaskData
      {
         return m_missionDataItem;
      }
      
      public function get rewardItem() : PackRewardConfigDataItem
      {
         return m_rewardItem;
      }
      
      public function get rewardId() : int
      {
         return m_packRewardId;
      }
      
      public function get missionName() : String
      {
         return m_missionName;
      }
      
      public function get endStoryId() : int
      {
         return m_endStoryId;
      }
      
      public function get startStoryId() : int
      {
         return m_startStoryId;
      }
      
      public function get missionId() : int
      {
         return m_missionId;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

