package func.anniversary.handBookTask
{
   public class OneTaskData
   {
      
      private var m_taskId:int;
      
      private var m_hasReward:int;
      
      private var m_conId:int;
      
      private var m_status:int;
      
      private var m_progress:int;
      
      public function OneTaskData(param1:int, param2:int, param3:int, param4:int, param5:int)
      {
         super();
         m_taskId = param1;
         m_hasReward = param2;
         m_conId = param3;
         m_status = param4;
         m_progress = param5;
      }
      
      public function get taskId() : int
      {
         return m_taskId;
      }
      
      public function get hasReward() : int
      {
         return m_hasReward;
      }
      
      public function get conId() : int
      {
         return m_conId;
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function get progress() : int
      {
         return m_progress;
      }
   }
}

