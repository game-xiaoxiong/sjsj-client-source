package func.kingdom.kingdomAttack
{
   public class KingdomAttackReportData
   {
      
      private var m_attackPid:int;
      
      private var m_attackCamp:int;
      
      private var m_attackName:String;
      
      private var m_result:int;
      
      private var m_time:int;
      
      private var m_wallLv:int;
      
      private var m_rewarded:int;
      
      private var m_revenged:int;
      
      private var m_isRevenge:int;
      
      public function KingdomAttackReportData(param1:int, param2:String, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int, param9:int)
      {
         super();
         m_attackPid = param1;
         m_attackName = param2;
         m_result = param3;
         m_time = param4;
         m_wallLv = param5;
         m_rewarded = param6;
         m_attackCamp = param7;
         m_revenged = param8;
         m_isRevenge = param9;
      }
      
      public function get isRevenge() : int
      {
         return m_isRevenge;
      }
      
      public function set isRevenge(param1:int) : void
      {
         m_isRevenge = param1;
      }
      
      public function get revenged() : int
      {
         return m_revenged;
      }
      
      public function set revenged(param1:int) : void
      {
         m_revenged = param1;
      }
      
      public function get attackCamp() : int
      {
         return m_attackCamp;
      }
      
      public function get rewarded() : int
      {
         return m_rewarded;
      }
      
      public function get wallLv() : int
      {
         return m_wallLv;
      }
      
      public function get time() : int
      {
         return m_time;
      }
      
      public function get result() : int
      {
         return m_result;
      }
      
      public function get attackName() : String
      {
         return m_attackName;
      }
      
      public function get attackPid() : int
      {
         return m_attackPid;
      }
   }
}

