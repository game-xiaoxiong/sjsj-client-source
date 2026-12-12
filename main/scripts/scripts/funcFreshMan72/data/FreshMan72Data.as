package funcFreshMan72.data
{
   import funcFreshMan72.FreshMan72Control;
   import utils.HashMap;
   
   public class FreshMan72Data
   {
      
      private var m_startTime:int;
      
      private var m_endTime:int;
      
      private var m_rewardedHashMap:HashMap;
      
      private var m_finalRewardStatus:int;
      
      private var m_isStart:Boolean = false;
      
      private var m_isEnd:Boolean = false;
      
      private var m_isShowButton:Boolean = false;
      
      private var m_progressHashMap:HashMap;
      
      public function FreshMan72Data()
      {
         super();
      }
      
      public function get progressHashMap() : HashMap
      {
         return m_progressHashMap;
      }
      
      public function set progressHashMap(param1:HashMap) : void
      {
         m_progressHashMap = param1;
      }
      
      public function checkIsFirstReward() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= FreshManConfigData.getInstance().getDicLength())
         {
            if(2 == getRewardStatus(_loc1_))
            {
               _loc2_++;
            }
            _loc1_++;
         }
         if(_loc2_ == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get isShowButton() : Boolean
      {
         return m_isStart && FreshMan72Control.getInstance().getDistanceTime() > 0 && checkAllMissionCompelete() == false || getLeaveRewardNum() > 0;
      }
      
      public function checkAllMissionCompelete() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= FreshManConfigData.getInstance().getDicLength())
         {
            if(2 != getRewardStatus(_loc1_))
            {
               return false;
            }
            _loc1_++;
         }
         if(m_finalRewardStatus != 2)
         {
            return false;
         }
         return true;
      }
      
      public function getLeaveRewardNum() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= FreshManConfigData.getInstance().getDicLength())
         {
            if(1 == getRewardStatus(_loc1_))
            {
               _loc2_++;
            }
            _loc1_++;
         }
         if(m_finalRewardStatus == 1)
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      public function getRewardStatus(param1:int) : int
      {
         if(rewardedHashMap && rewardedHashMap.getValue(param1))
         {
            return rewardedHashMap.getValue(param1);
         }
         return 0;
      }
      
      public function get isStart() : Boolean
      {
         return m_isStart;
      }
      
      public function get rewardedHashMap() : HashMap
      {
         return m_rewardedHashMap;
      }
      
      public function set rewardedHashMap(param1:HashMap) : void
      {
         m_rewardedHashMap = param1;
      }
      
      public function get finalRewardStatus() : int
      {
         return m_finalRewardStatus;
      }
      
      public function set finalRewardStatus(param1:int) : void
      {
         m_finalRewardStatus = param1;
      }
      
      public function get endTime() : int
      {
         return m_endTime;
      }
      
      public function set endTime(param1:int) : void
      {
         m_endTime = param1;
         m_isEnd = m_endTime != 0;
      }
      
      public function get startTime() : int
      {
         return m_startTime;
      }
      
      public function set startTime(param1:int) : void
      {
         m_startTime = param1;
         m_isStart = m_startTime != 0;
      }
   }
}

