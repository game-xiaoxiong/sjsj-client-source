package utils
{
   public class Range
   {
      
      private var m_start:int;
      
      private var m_end:int;
      
      public function Range(param1:int, param2:int)
      {
         super();
         m_start = param1;
         m_end = param2;
      }
      
      public function get end() : int
      {
         return m_end;
      }
      
      public function set end(param1:int) : void
      {
         m_end = param1;
      }
      
      public function get start() : int
      {
         return m_start;
      }
      
      public function set start(param1:int) : void
      {
         m_start = param1;
      }
   }
}

