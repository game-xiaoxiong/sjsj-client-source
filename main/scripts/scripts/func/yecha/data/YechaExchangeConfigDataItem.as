package func.yecha.data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class YechaExchangeConfigDataItem
   {
      
      private var m_exchangeId:int;
      
      private var m_costVec:Vector.<PropBaseData>;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_isOnce:int;
      
      private var m_showIndex:int;
      
      public function YechaExchangeConfigDataItem(param1:Object)
      {
         var _loc2_:* = null;
         super();
         m_exchangeId = int(param1["ExchangeId"]);
         m_costVec = new Vector.<PropBaseData>();
         m_rewardVec = new Vector.<PropBaseData>();
         m_showIndex = int(param1["ShowIndex"]);
         m_rewardVec = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
         m_costVec = CommonUtils.readRewardVecFromXML(param1["Cost"]);
         m_isOnce = int(param1["IsOnce"]);
      }
      
      public function get showIndex() : int
      {
         return m_showIndex;
      }
      
      public function get isOnce() : int
      {
         return m_isOnce;
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return m_rewardVec;
      }
      
      public function get costVec() : Vector.<PropBaseData>
      {
         return m_costVec;
      }
      
      public function get exchangeId() : int
      {
         return m_exchangeId;
      }
   }
}

