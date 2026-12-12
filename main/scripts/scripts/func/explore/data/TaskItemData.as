package func.explore.data
{
   import data.propData.PropBaseData;
   
   public class TaskItemData
   {
      
      public static const UNFINISHED_STATUS:int = 0;
      
      public static const FINISHED_STATUS:int = 1;
      
      public static const REWARDED_STATUS:int = 2;
      
      private var m_taskId:int;
      
      private var m_taskInfo:String;
      
      private var m_status:int;
      
      private var m_propVec:Vector.<PropBaseData>;
      
      public function TaskItemData(param1:int)
      {
         super();
         setTaskId(param1);
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
      }
      
      public function get taskInfo() : String
      {
         return m_taskInfo;
      }
      
      public function get taskId() : int
      {
         return m_taskId;
      }
      
      private function setTaskId(param1:int) : void
      {
         m_taskId = param1;
         var _loc2_:ExploreTaskConfigDataItem = ExploreTaskConfigData.getInstance().taskDic[m_taskId] as ExploreTaskConfigDataItem;
         m_taskInfo = _loc2_.m_taskInfo;
         m_propVec = _loc2_.m_rewardVec;
      }
   }
}

