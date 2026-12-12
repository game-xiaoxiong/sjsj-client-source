package newFunc.detectionTheft
{
   public class SpyNationData
   {
      
      private var m_index:int;
      
      private var m_playerId:int;
      
      private var m_spyId:int;
      
      private var m_playerName:String;
      
      private var m_gp:int;
      
      private var m_sex:int;
      
      private var m_nation:int;
      
      private var m_score:int;
      
      private var m_state:int;
      
      private var m_catchError:int;
      
      public function SpyNationData()
      {
         super();
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
      }
      
      public function get playerId() : int
      {
         return m_playerId;
      }
      
      public function set playerId(param1:int) : void
      {
         m_playerId = param1;
      }
      
      public function get spyId() : int
      {
         return m_spyId;
      }
      
      public function set spyId(param1:int) : void
      {
         m_spyId = param1;
      }
      
      public function get playerName() : String
      {
         return m_playerName;
      }
      
      public function set playerName(param1:String) : void
      {
         m_playerName = param1;
      }
      
      public function get gp() : int
      {
         return m_gp;
      }
      
      public function set gp(param1:int) : void
      {
         m_gp = param1;
      }
      
      public function get sex() : String
      {
         if(m_sex)
         {
            return "男";
         }
         return "女";
      }
      
      public function set sexNum(param1:int) : void
      {
         m_sex = param1;
      }
      
      public function get nation() : int
      {
         return m_nation;
      }
      
      public function set nation(param1:int) : void
      {
         m_nation = param1;
      }
      
      public function get state() : int
      {
         return m_state;
      }
      
      public function set state(param1:int) : void
      {
         m_state = param1;
      }
      
      public function get score() : int
      {
         return m_score;
      }
      
      public function set score(param1:int) : void
      {
         m_score = param1;
      }
      
      public function get catchError() : int
      {
         return m_catchError;
      }
      
      public function set catchError(param1:int) : void
      {
         m_catchError = param1;
      }
   }
}

