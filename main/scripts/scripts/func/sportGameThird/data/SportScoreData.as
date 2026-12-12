package func.sportGameThird.data
{
   public class SportScoreData
   {
      
      private var m_todayScore:int;
      
      private var m_totalScore:int;
      
      private var m_exchangedScore:int;
      
      private var m_unExchangedScore:int;
      
      private var m_todayPosition:int;
      
      private var m_isSpy:int;
      
      private var m_spyScore:int;
      
      private var m_onSubmit:int;
      
      public function SportScoreData()
      {
         super();
      }
      
      public function get unExchangedScore() : int
      {
         return m_totalScore - m_exchangedScore;
      }
      
      public function get exchangedScore() : int
      {
         return m_exchangedScore;
      }
      
      public function set exchangedScore(param1:int) : void
      {
         m_exchangedScore = param1;
      }
      
      public function get totalScore() : int
      {
         return m_totalScore;
      }
      
      public function set totalScore(param1:int) : void
      {
         m_totalScore = param1;
      }
      
      public function get todayScore() : int
      {
         return m_todayScore;
      }
      
      public function set todayScore(param1:int) : void
      {
         m_todayScore = param1;
      }
      
      public function get todayPosition() : int
      {
         return m_todayPosition;
      }
      
      public function set todayPosition(param1:int) : void
      {
         m_todayPosition = param1;
      }
      
      public function get isSpy() : int
      {
         return m_isSpy;
      }
      
      public function set isSpy(param1:int) : void
      {
         m_isSpy = param1;
      }
      
      public function get spyScore() : int
      {
         return m_spyScore;
      }
      
      public function set spyScore(param1:int) : void
      {
         m_spyScore = param1;
      }
      
      public function get onSubmit() : int
      {
         return m_onSubmit;
      }
      
      public function set onSubmit(param1:int) : void
      {
         m_onSubmit = param1;
      }
   }
}

