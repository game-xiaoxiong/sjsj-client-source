package func.hell.hellMission.data
{
   import data.newTask.NewSubTaskData;
   import func.mission.DataSubMissionControl;
   
   public class HellMissionData
   {
      
      private var m_subCond:NewSubTaskData;
      
      private var m_condId:int;
      
      public var camp:int;
      
      private var m_quality:int;
      
      public var reputation:int;
      
      public var rewardId:int;
      
      public var rewardStatus:int;
      
      public var index:int;
      
      public function HellMissionData()
      {
         super();
      }
      
      public function set condId(param1:int) : void
      {
         m_condId = param1;
         m_subCond = DataSubMissionControl.getInstance().getSubTask(param1);
      }
      
      public function get condId() : int
      {
         return m_condId;
      }
      
      public function get subCond() : NewSubTaskData
      {
         return m_subCond;
      }
      
      public function set subCond(param1:NewSubTaskData) : void
      {
         m_subCond = param1;
      }
      
      public function setQuality(param1:int) : void
      {
         if(param1 <= 0 || param1 > 5)
         {
            m_quality = 1;
         }
         else
         {
            m_quality = 6 - param1;
         }
      }
      
      public function set quality(param1:int) : void
      {
         m_quality = param1;
      }
      
      public function get quality() : int
      {
         return m_quality;
      }
      
      public function clone() : HellMissionData
      {
         var _loc1_:HellMissionData = new HellMissionData();
         if(m_subCond)
         {
            _loc1_.subCond = m_subCond.clone();
         }
         _loc1_.condId = condId;
         _loc1_.camp = camp;
         _loc1_.quality = m_quality;
         _loc1_.reputation = reputation;
         _loc1_.rewardId = rewardId;
         return _loc1_;
      }
   }
}

