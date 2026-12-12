package data.compete
{
   public class CompeteRewardData
   {
      
      private var m_rewardArr:Array;
      
      public function CompeteRewardData()
      {
         super();
         this.m_rewardArr = [];
      }
      
      public function addReward(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(m_rewardArr[param1] != null)
         {
            throw new Error("竞技奖励未清空就再次加入奖励");
         }
         m_rewardArr[param1] = {
            "playerId":param2,
            "rewardId":param3,
            "rewardCount":param4
         };
      }
      
      public function clear() : void
      {
         this.m_rewardArr = [];
      }
      
      public function get RewardArray() : Array
      {
         return m_rewardArr;
      }
      
      public function getRewardByCount(param1:int) : Object
      {
         return m_rewardArr[param1];
      }
   }
}

