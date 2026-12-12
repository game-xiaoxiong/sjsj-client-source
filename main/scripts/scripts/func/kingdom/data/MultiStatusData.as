package func.kingdom.data
{
   public class MultiStatusData
   {
      
      private var m_status:int;
      
      public function MultiStatusData()
      {
         super();
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function receiveStatus(param1:int) : void
      {
         m_status = param1;
      }
   }
}

