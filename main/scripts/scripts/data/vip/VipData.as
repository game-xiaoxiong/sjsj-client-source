package data.vip
{
   import func.specialReward.SpecialRewardControl;
   
   public class VipData
   {
      
      private var m_vipStatus:int;
      
      public var vipLevel:int;
      
      public var vipBrooding:int;
      
      public var vipDays:int;
      
      private var m_vipPower:int;
      
      public var hasYearCard:Boolean;
      
      private var m_hasGetWeekReward:Boolean;
      
      private var m_hasGetDayReward:Boolean;
      
      private var m_rewardCount:int;
      
      public function VipData()
      {
         super();
      }
      
      public function get vipPower() : int
      {
         if(vipLevel > 0)
         {
            return m_vipPower;
         }
         return 0;
      }
      
      public function set vipPower(param1:int) : void
      {
         m_vipPower = param1;
      }
      
      public function get vipStatus() : int
      {
         return m_vipStatus;
      }
      
      public function set vipStatus(param1:int) : void
      {
         m_vipStatus = param1;
         this.resetCount();
      }
      
      public function get hasGetDayReward() : Boolean
      {
         return m_hasGetDayReward;
      }
      
      public function set hasGetDayReward(param1:Boolean) : void
      {
         m_hasGetDayReward = param1;
         this.resetCount();
      }
      
      public function get hasGetWeekReward() : Boolean
      {
         return m_hasGetWeekReward;
      }
      
      public function set hasGetWeekReward(param1:Boolean) : void
      {
         m_hasGetWeekReward = param1;
         this.resetCount();
      }
      
      public function get rewardCount() : int
      {
         return m_rewardCount;
      }
      
      private function resetCount() : void
      {
         var _loc1_:int = 0;
         if(this.m_vipStatus != 0 && this.m_vipStatus != 2)
         {
            if(!m_hasGetDayReward)
            {
               _loc1_++;
            }
            if(!m_hasGetWeekReward)
            {
               _loc1_++;
            }
         }
         m_rewardCount = _loc1_;
         SpecialRewardControl.getInstance().updateCount(3,_loc1_);
      }
   }
}

