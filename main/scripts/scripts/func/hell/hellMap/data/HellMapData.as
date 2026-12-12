package func.hell.hellMap.data
{
   import func.hell.hellMission.data.HellMissionData;
   
   public class HellMapData
   {
      
      public static const MAX_TEST_NUM:int = 8;
      
      private var m_isReady:Boolean = false;
      
      private var m_reputation:int;
      
      private var m_openList:Array = [1,2,3,4,5];
      
      private var m_camp:int = 1;
      
      private var m_curQuesId:int = 1;
      
      private var m_quesCount:int = 0;
      
      private var m_testStatus:int = 1;
      
      private var m_recommendCamp:int;
      
      private var m_exchangeNum:int = 0;
      
      private var m_selectedList:Array;
      
      private var m_selectableList:Array;
      
      private var m_finishedCount:int;
      
      private var m_refreshedCount:int;
      
      private var m_refreshStamp:int;
      
      private var m_getReputationReward:int;
      
      private var m_exchangeStateIds:Array = [];
      
      public function HellMapData()
      {
         super();
      }
      
      public function get isReady() : Boolean
      {
         return m_isReady;
      }
      
      public function set isReady(param1:Boolean) : void
      {
         m_isReady = param1;
      }
      
      public function set camp(param1:int) : void
      {
         m_camp = param1;
      }
      
      public function get exchangeNum() : int
      {
         return m_exchangeNum;
      }
      
      public function set exchangeNum(param1:int) : void
      {
         m_exchangeNum = param1;
      }
      
      public function get recommendCamp() : int
      {
         return m_recommendCamp;
      }
      
      public function set recommendCamp(param1:int) : void
      {
         m_recommendCamp = param1;
      }
      
      public function get testStatus() : int
      {
         return m_testStatus;
      }
      
      public function set testStatus(param1:int) : void
      {
         m_testStatus = param1;
      }
      
      public function get quesCount() : int
      {
         return m_quesCount;
      }
      
      public function set quesCount(param1:int) : void
      {
         m_quesCount = param1;
      }
      
      public function get curQuesId() : int
      {
         return m_curQuesId;
      }
      
      public function set curQuesId(param1:int) : void
      {
         m_curQuesId = param1;
      }
      
      public function get camp() : int
      {
         return m_camp;
      }
      
      public function get openList() : Array
      {
         return m_openList;
      }
      
      public function set openList(param1:Array) : void
      {
         m_openList = param1;
      }
      
      public function get reputation() : int
      {
         return m_reputation;
      }
      
      public function set reputation(param1:int) : void
      {
         m_reputation = param1;
      }
      
      public function checkHasHighQualityTask() : Boolean
      {
         for each(var _loc1_:HellMissionData in m_selectableList)
         {
            if(_loc1_ && _loc1_.quality == 5)
            {
               return true;
            }
         }
         return false;
      }
      
      public function set selectedList(param1:Array) : void
      {
         m_selectedList = param1;
      }
      
      public function get selectedList() : Array
      {
         return m_selectedList;
      }
      
      public function checkMissionSelected(param1:int) : Boolean
      {
         for each(var _loc2_:HellMissionData in m_selectedList)
         {
            if(_loc2_ && _loc2_.condId == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function set selectableList(param1:Array) : void
      {
         m_selectableList = param1;
      }
      
      public function get selectableList() : Array
      {
         return m_selectableList;
      }
      
      public function set finishedCount(param1:int) : void
      {
         m_finishedCount = param1;
      }
      
      public function get finishedCount() : int
      {
         return m_finishedCount;
      }
      
      public function set refreshedCount(param1:int) : void
      {
         m_refreshedCount = param1;
      }
      
      public function get refreshedCount() : int
      {
         return m_refreshedCount;
      }
      
      public function set refreshStamp(param1:int) : void
      {
         m_refreshStamp = param1;
      }
      
      public function get refreshStamp() : int
      {
         return m_refreshStamp;
      }
      
      public function set getReputationReward(param1:int) : void
      {
         m_getReputationReward = param1;
      }
      
      public function get getReputationReward() : int
      {
         return m_getReputationReward;
      }
      
      public function get exchangeStateIds() : Array
      {
         return m_exchangeStateIds;
      }
      
      public function set exchangeStateIds(param1:Array) : void
      {
         m_exchangeStateIds = param1;
      }
   }
}

