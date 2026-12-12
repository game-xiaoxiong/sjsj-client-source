package func.pumpkinCity.data
{
   public class TimePointConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_num:int;
      
      public function TimePointConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["Id"]);
         m_num = int(param1["Num"]);
      }
      
      public function get num() : int
      {
         return m_num;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

