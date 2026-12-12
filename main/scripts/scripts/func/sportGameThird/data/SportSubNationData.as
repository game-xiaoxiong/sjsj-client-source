package func.sportGameThird.data
{
   public class SportSubNationData
   {
      
      private var m_nationId:int;
      
      private var m_totalScore:int;
      
      private var m_todayScore:int;
      
      private var m_rank:int;
      
      public function SportSubNationData()
      {
         super();
      }
      
      public function get rank() : int
      {
         return m_rank;
      }
      
      public function set rank(param1:int) : void
      {
         m_rank = param1;
      }
      
      public function get todayScore() : int
      {
         return m_todayScore;
      }
      
      public function set todayScore(param1:int) : void
      {
         m_todayScore = param1;
      }
      
      public function get totalScore() : int
      {
         return m_totalScore;
      }
      
      public function set totalScore(param1:int) : void
      {
         m_totalScore = param1;
      }
      
      public function get nationId() : int
      {
         return m_nationId;
      }
      
      public function set nationId(param1:int) : void
      {
         m_nationId = param1;
      }
   }
}

