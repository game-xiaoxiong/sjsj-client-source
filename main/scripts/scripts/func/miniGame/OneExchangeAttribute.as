package func.miniGame
{
   public class OneExchangeAttribute
   {
      
      private var m_itemId:int;
      
      private var m_price:int;
      
      private var m_limit:int;
      
      private var m_index:int;
      
      private var m_itemNum:int;
      
      public function OneExchangeAttribute(param1:Object)
      {
         super();
         m_index = param1.id;
         m_itemId = param1.itemId;
         m_price = param1.price;
         m_limit = param1.limit;
         m_itemNum = param1.itemNum;
      }
      
      public function get itemNum() : int
      {
         return m_itemNum;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get itemId() : int
      {
         return m_itemId;
      }
      
      public function get price() : int
      {
         return m_price;
      }
      
      public function get limit() : int
      {
         return m_limit;
      }
   }
}

