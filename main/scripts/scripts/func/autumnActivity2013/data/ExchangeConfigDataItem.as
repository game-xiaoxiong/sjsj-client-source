package func.autumnActivity2013.data
{
   import data.propData.PropBaseData;
   
   public class ExchangeConfigDataItem
   {
      
      private var m_exchangeId:int;
      
      private var m_moonCakeNum:int;
      
      private var m_rewardPropVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_isOnce:Boolean;
      
      private var m_iWeight:int;
      
      private var m_limitCnt:int;
      
      public function ExchangeConfigDataItem()
      {
         super();
      }
      
      public function get isOnce() : Boolean
      {
         return m_isOnce;
      }
      
      public function set isOnce(param1:Boolean) : void
      {
         m_isOnce = param1;
      }
      
      public function get limitCnt() : int
      {
         return m_limitCnt;
      }
      
      public function set limitCnt(param1:int) : void
      {
         m_limitCnt = param1;
      }
      
      public function get rewardPropVec() : Vector.<PropBaseData>
      {
         return m_rewardPropVec;
      }
      
      public function set rewardPropVec(param1:Vector.<PropBaseData>) : void
      {
         m_rewardPropVec = param1;
      }
      
      public function get moonCakeNum() : int
      {
         return m_moonCakeNum;
      }
      
      public function set moonCakeNum(param1:int) : void
      {
         m_moonCakeNum = param1;
      }
      
      public function get exchangeId() : int
      {
         return m_exchangeId;
      }
      
      public function set exchangeId(param1:int) : void
      {
         m_exchangeId = param1;
      }
      
      public function get weight() : int
      {
         return m_iWeight;
      }
      
      public function set weight(param1:int) : void
      {
         m_iWeight = param1;
      }
   }
}

