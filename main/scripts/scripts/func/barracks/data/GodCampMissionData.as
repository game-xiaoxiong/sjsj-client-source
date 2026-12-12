package func.barracks.data
{
   import data.newTask.NewSubTaskData;
   
   public class GodCampMissionData
   {
      
      private var m_missionId:int;
      
      private var m_missionStatus:int;
      
      private var m_missionCondItem:NewSubTaskData;
      
      private var m_takeStatus:int;
      
      private var m_rewardStatus:int;
      
      private var m_rewardId:int;
      
      public function GodCampMissionData()
      {
         super();
      }
      
      public function set missionCondItem(param1:NewSubTaskData) : void
      {
         m_missionCondItem = param1;
      }
      
      public function set takeStatus(param1:int) : void
      {
         m_takeStatus = param1;
      }
      
      public function get missionStatus() : int
      {
         if(m_takeStatus == 0)
         {
            return 0;
         }
         if(m_missionCondItem.state == 0)
         {
            return 1;
         }
         if(m_rewardStatus == 0)
         {
            return 2;
         }
         return 3;
      }
      
      public function get rewardId() : int
      {
         return m_rewardId;
      }
      
      public function set rewardId(param1:int) : void
      {
         m_rewardId = param1;
      }
      
      public function set rewardStatus(param1:int) : void
      {
         m_rewardStatus = param1;
      }
      
      public function get missionCondItem() : NewSubTaskData
      {
         return m_missionCondItem;
      }
   }
}

