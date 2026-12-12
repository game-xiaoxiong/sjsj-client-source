package func.weddingSnow.data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class WeddingExchangeConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_needNum:int;
      
      private var m_rewardList:Vector.<PropBaseData>;
      
      private var m_isOnce:Boolean;
      
      private var m_limitCnt:int;
      
      public function WeddingExchangeConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["ExchangeId"];
         m_needNum = param1["MoonCakeNum"];
         m_rewardList = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
         m_isOnce = int(param1["IsOnce"]) == 1;
         m_limitCnt = int(param1["LimitCnt"]);
      }
      
      public function get limitCnt() : int
      {
         return m_limitCnt;
      }
      
      public function set limitCnt(param1:int) : void
      {
         m_limitCnt = param1;
      }
      
      public function get isOnce() : Boolean
      {
         return m_limitCnt > 0;
      }
      
      public function get rewardList() : Vector.<PropBaseData>
      {
         return m_rewardList;
      }
      
      public function get needNum() : int
      {
         return m_needNum;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

