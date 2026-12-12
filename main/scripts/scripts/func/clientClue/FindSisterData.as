package func.clientClue
{
   public class FindSisterData
   {
      
      private var m_time:int;
      
      private var m_findCnt:int;
      
      private var m_isWaed:Boolean;
      
      public function FindSisterData()
      {
         super();
      }
      
      public function get isWaed() : Boolean
      {
         return m_isWaed;
      }
      
      public function set isWaed(param1:Boolean) : void
      {
         m_isWaed = param1;
      }
      
      public function minusTime(param1:int = 2) : void
      {
         m_time -= param1 * 60;
      }
      
      public function plusTime(param1:int = 2) : void
      {
         m_time += param1 * 60;
      }
      
      public function get findCnt() : int
      {
         return m_findCnt;
      }
      
      public function set findCnt(param1:int) : void
      {
         m_findCnt = param1;
      }
      
      public function get time() : int
      {
         return m_time;
      }
      
      public function set time(param1:int) : void
      {
         m_time = param1;
      }
   }
}

