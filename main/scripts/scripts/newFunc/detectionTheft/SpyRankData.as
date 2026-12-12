package newFunc.detectionTheft
{
   public class SpyRankData
   {
      
      private var m_playerId:int;
      
      private var m_playerName:String;
      
      private var m_totalScore:int;
      
      private var m_score:int;
      
      private var m_position:int;
      
      private var m_isSpy:int;
      
      private var m_rankType:int;
      
      private var m_sort:int;
      
      public function SpyRankData()
      {
         super();
      }
      
      public function get playerId() : int
      {
         return m_playerId;
      }
      
      public function set playerId(param1:int) : void
      {
         m_playerId = param1;
      }
      
      public function get playerName() : String
      {
         return m_playerName;
      }
      
      public function set playerName(param1:String) : void
      {
         m_playerName = param1;
      }
      
      public function get totalScore() : int
      {
         return m_totalScore;
      }
      
      public function set totalScore(param1:int) : void
      {
         m_totalScore = param1;
      }
      
      public function get score() : int
      {
         return m_score;
      }
      
      public function set score(param1:int) : void
      {
         m_score = param1;
      }
      
      public function get position() : int
      {
         return m_position;
      }
      
      public function set position(param1:int) : void
      {
         m_position = param1;
      }
      
      public function get isSpy() : int
      {
         return m_isSpy;
      }
      
      public function set isSpy(param1:int) : void
      {
         m_isSpy = param1;
      }
      
      public function get rankType() : int
      {
         return m_rankType;
      }
      
      public function set rankType(param1:int) : void
      {
         m_rankType = param1;
      }
      
      public function get sort() : int
      {
         return m_sort;
      }
      
      public function set sort(param1:int) : void
      {
         m_sort = param1;
      }
   }
}

