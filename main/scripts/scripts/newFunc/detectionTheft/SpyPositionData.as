package newFunc.detectionTheft
{
   public class SpyPositionData
   {
      
      private var m_sort:int;
      
      private var m_playerId:int;
      
      private var m_playerName:String;
      
      private var m_isReCalled:int;
      
      private var m_catchTimes:int;
      
      private var m_successTimes:int;
      
      public function SpyPositionData()
      {
         super();
      }
      
      public function get catchRate() : int
      {
         return m_successTimes * 100 / m_catchTimes;
      }
      
      public function get position() : int
      {
         if(m_sort == 1)
         {
            return 1;
         }
         if(m_sort == 2 || m_sort == 3)
         {
            return 2;
         }
         return 3;
      }
      
      public function get sort() : int
      {
         return m_sort;
      }
      
      public function set sort(param1:int) : void
      {
         m_sort = param1;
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
      
      public function get isReCalled() : int
      {
         return m_isReCalled;
      }
      
      public function set isReCalled(param1:int) : void
      {
         m_isReCalled = param1;
      }
      
      public function get catchTimes() : int
      {
         return m_catchTimes;
      }
      
      public function set catchTimes(param1:int) : void
      {
         m_catchTimes = param1;
      }
      
      public function get successTimes() : int
      {
         return m_successTimes;
      }
      
      public function set successTimes(param1:int) : void
      {
         m_successTimes = param1;
      }
   }
}

