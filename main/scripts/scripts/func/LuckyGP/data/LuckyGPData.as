package func.LuckyGP.data
{
   public class LuckyGPData
   {
      
      public static const REWARDED:int = 2;
      
      public static const CAN_REWARD:int = 1;
      
      public static const CANNOT_REWARD:int = 0;
      
      private var m_isLuckyDog:Boolean;
      
      private var m_leaveDay:int;
      
      private var m_rewardStatus:int;
      
      private var m_endTime:Number;
      
      public function LuckyGPData()
      {
         super();
      }
      
      public function get endTime() : Number
      {
         return m_endTime;
      }
      
      public function set endTime(param1:Number) : void
      {
         m_endTime = param1;
      }
      
      public function get rewardStatus() : int
      {
         return m_rewardStatus;
      }
      
      public function set rewardStatus(param1:int) : void
      {
         m_rewardStatus = param1;
      }
      
      public function get leaveDay() : int
      {
         return m_leaveDay;
      }
      
      public function set leaveDay(param1:int) : void
      {
         m_leaveDay = param1;
      }
      
      public function get isLuckyDog() : Boolean
      {
         return m_isLuckyDog;
      }
      
      public function set isLuckyDog(param1:Boolean) : void
      {
         m_isLuckyDog = param1;
      }
      
      public function checkCanShow() : Boolean
      {
         if(m_rewardStatus == 2)
         {
            return false;
         }
         if(m_isLuckyDog && (m_leaveDay >= 1 && m_leaveDay <= 7 || m_endTime == 0))
         {
            return true;
         }
         if(m_rewardStatus == 1)
         {
            return true;
         }
         return false;
      }
   }
}

