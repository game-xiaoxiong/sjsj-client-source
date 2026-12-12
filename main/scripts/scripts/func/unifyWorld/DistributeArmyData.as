package func.unifyWorld
{
   import data.propData.PropBaseData;
   
   public class DistributeArmyData
   {
      
      public static const SOULLISTCOUNT:int = 4;
      
      public static const ARMYLISTCOUNT:int = 3;
      
      public static const WEEKCOUNT:int = 7;
      
      private var m_currentSoulSlotId:int;
      
      private var m_currentSoulData:PropBaseData;
      
      private var m_flag:Boolean;
      
      private var m_allSoulsPower:int;
      
      private var m_protcolLock:Boolean;
      
      private var m_protcolLockNum:int;
      
      public function DistributeArmyData()
      {
         super();
      }
      
      public function get protcolLockNum() : int
      {
         return m_protcolLockNum;
      }
      
      public function set protcolLockNum(param1:int) : void
      {
         m_protcolLockNum = param1;
      }
      
      public function get protcolLock() : Boolean
      {
         return m_protcolLock;
      }
      
      public function set protcolLock(param1:Boolean) : void
      {
         m_protcolLock = param1;
      }
      
      public function get allSoulsPower() : int
      {
         return m_allSoulsPower;
      }
      
      public function set allSoulsPower(param1:int) : void
      {
         m_allSoulsPower = param1;
      }
      
      public function get flag() : Boolean
      {
         return m_flag;
      }
      
      public function set flag(param1:Boolean) : void
      {
         m_flag = param1;
      }
      
      public function get currentSoulData() : PropBaseData
      {
         return m_currentSoulData;
      }
      
      public function set currentSoulData(param1:PropBaseData) : void
      {
         m_currentSoulData = param1;
      }
      
      public function get currentSoulSlotId() : int
      {
         return m_currentSoulSlotId;
      }
      
      public function set currentSoulSlotId(param1:int) : void
      {
         m_currentSoulSlotId = param1;
      }
   }
}

