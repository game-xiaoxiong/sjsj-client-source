package func.catchAGhost.data
{
   public class NeedItem
   {
      
      private var m_index:int;
      
      private var m_num:int;
      
      public function NeedItem()
      {
         super();
      }
      
      public function get num() : int
      {
         return m_num;
      }
      
      public function set num(param1:int) : void
      {
         m_num = param1;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
      }
   }
}

