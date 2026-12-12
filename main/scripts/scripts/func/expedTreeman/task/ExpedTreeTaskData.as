package func.expedTreeman.task
{
   import data.newTask.NewSubTaskData;
   import func.mission.DataSubMissionControl;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class ExpedTreeTaskData
   {
      
      private var m_subTask:NewSubTaskData;
      
      private var m_rewardList:Array;
      
      private var m_index:int;
      
      private var m_startYear:int;
      
      private var m_startMonth:int;
      
      private var m_startDay:int;
      
      private var m_passDescription:String;
      
      private var m_rewardStatus:int;
      
      private var m_storyId:int;
      
      private var m_soulHead:String = "";
      
      private var m_placeName:String = "";
      
      private var m_passId:int;
      
      public function ExpedTreeTaskData(param1:Object)
      {
         super();
         m_index = param1.TaskID;
         m_rewardList = StringUtil.extractStringToArrayInArray(param1.RewardList);
         m_subTask = DataSubMissionControl.getInstance().getSubTask(param1.CondId);
         m_startYear = param1.Year;
         m_startMonth = param1.Month;
         m_startDay = param1.Day;
         m_passId = param1.AdId;
         if(param1.PassDescription)
         {
            m_passDescription = param1.PassDescription;
         }
         else
         {
            m_passDescription = "";
         }
         m_storyId = param1.StoryId;
         if(param1.hasOwnProperty("SoulId"))
         {
            m_soulHead = param1.SoulId;
         }
         if(param1.hasOwnProperty("PlaceName"))
         {
            m_placeName = param1.PlaceName;
         }
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get subTask() : NewSubTaskData
      {
         return m_subTask;
      }
      
      public function get startYear() : int
      {
         return m_startYear;
      }
      
      public function get startMonth() : int
      {
         return m_startMonth;
      }
      
      public function get startDay() : int
      {
         return m_startDay;
      }
      
      public function get shouldShow() : Boolean
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         if(_loc1_.fullYearUTC > m_startYear)
         {
            return true;
         }
         if(_loc1_.fullYearUTC < m_startYear)
         {
            return false;
         }
         if(_loc1_.monthUTC + 1 > m_startMonth)
         {
            return true;
         }
         if(_loc1_.monthUTC + 1 < m_startMonth)
         {
            return false;
         }
         if(_loc1_.dateUTC >= m_startDay)
         {
            return true;
         }
         return false;
      }
      
      public function set rewardStatus(param1:int) : void
      {
         m_rewardStatus = param1;
      }
      
      public function get rewardStatus() : int
      {
         return m_rewardStatus;
      }
      
      public function get passDescription() : String
      {
         return m_passDescription;
      }
      
      public function get storyId() : int
      {
         return m_storyId;
      }
      
      public function get passId() : int
      {
         return m_passId;
      }
      
      public function get rewardList() : Array
      {
         return m_rewardList;
      }
      
      public function get soulHead() : String
      {
         return m_soulHead;
      }
      
      public function get placeName() : String
      {
         return m_placeName;
      }
   }
}

