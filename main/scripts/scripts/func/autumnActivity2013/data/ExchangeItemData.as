package func.autumnActivity2013.data
{
   import data.propData.PropBaseData;
   
   public class ExchangeItemData
   {
      
      private var m_prop:PropBaseData;
      
      private var m_isOnce:Boolean;
      
      private var m_moonCakeNum:int;
      
      private var m_isExchanged:Boolean;
      
      private var m_exchangeId:int;
      
      private var m_limitCnt:int;
      
      public function ExchangeItemData()
      {
         super();
      }
      
      public function get exchangeId() : int
      {
         return m_exchangeId;
      }
      
      public function set exchangeId(param1:int) : void
      {
         m_exchangeId = param1;
      }
      
      public function get isExchanged() : Boolean
      {
         return m_isExchanged;
      }
      
      public function set isExchanged(param1:Boolean) : void
      {
         m_isExchanged = param1;
      }
      
      public function get moonCakeNum() : int
      {
         return m_moonCakeNum;
      }
      
      public function set moonCakeNum(param1:int) : void
      {
         m_moonCakeNum = param1;
      }
      
      public function get isOnce() : Boolean
      {
         return m_isOnce;
      }
      
      public function set isOnce(param1:Boolean) : void
      {
         m_isOnce = param1;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function set prop(param1:PropBaseData) : void
      {
         m_prop = param1;
      }
      
      public function get limitCnt() : int
      {
         return m_limitCnt;
      }
      
      public function set limitCnt(param1:int) : void
      {
         m_limitCnt = param1;
      }
   }
}

