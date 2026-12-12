package func.sportGameThird.data
{
   public class SportNationData
   {
      
      private var m_firstStepNationVec:Array = [];
      
      private var m_finalStepNationVec:Array = [];
      
      private var m_isNationRewarded:int;
      
      private var m_spyTodayScore:int;
      
      private var m_spyTodayState:int;
      
      public function SportNationData()
      {
         super();
      }
      
      public function get isNationRewarded() : int
      {
         return m_isNationRewarded;
      }
      
      public function set isNationRewarded(param1:int) : void
      {
         m_isNationRewarded = param1;
      }
      
      public function get finalStepNationVec() : Array
      {
         return m_finalStepNationVec;
      }
      
      public function set finalStepNationVec(param1:Array) : void
      {
         m_finalStepNationVec = param1;
      }
      
      public function get firstStepNationVec() : Array
      {
         return m_firstStepNationVec;
      }
      
      public function set firstStepNationVec(param1:Array) : void
      {
         m_firstStepNationVec = param1;
      }
      
      public function get spyTodayScore() : int
      {
         return m_spyTodayScore;
      }
      
      public function set spyTodayScore(param1:int) : void
      {
         m_spyTodayScore = param1;
      }
      
      public function get spyTodayState() : int
      {
         return m_spyTodayState;
      }
      
      public function set spyTodayState(param1:int) : void
      {
         m_spyTodayState = param1;
      }
   }
}

