package func.yecha.data
{
   import data.PlayerData;
   
   public class YechaDreamBagData
   {
      
      private var m_gpRewardStatus:int;
      
      private var m_dreamBagHaveNum:int;
      
      private var m_todayReceiveNum:int;
      
      private var m_showPlayerVec:Vector.<PlayerData>;
      
      public function YechaDreamBagData()
      {
         super();
      }
      
      public function get showPlayerVec() : Vector.<PlayerData>
      {
         return m_showPlayerVec;
      }
      
      public function set showPlayerVec(param1:Vector.<PlayerData>) : void
      {
         m_showPlayerVec = param1;
      }
      
      public function get todayReceiveNum() : int
      {
         return m_todayReceiveNum;
      }
      
      public function set todayReceiveNum(param1:int) : void
      {
         m_todayReceiveNum = param1;
      }
      
      public function get dreamBagHaveNum() : int
      {
         return m_dreamBagHaveNum;
      }
      
      public function set dreamBagHaveNum(param1:int) : void
      {
         m_dreamBagHaveNum = param1;
      }
      
      public function get gpRewardStatus() : int
      {
         return m_gpRewardStatus;
      }
      
      public function set gpRewardStatus(param1:int) : void
      {
         m_gpRewardStatus = param1;
      }
   }
}

