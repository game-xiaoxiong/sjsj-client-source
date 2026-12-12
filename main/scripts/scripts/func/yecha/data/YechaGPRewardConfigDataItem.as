package func.yecha.data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class YechaGPRewardConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_month:int;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_isAccu:int;
      
      public function YechaGPRewardConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["RewardId"];
         m_month = param1["Month"];
         m_rewardVec = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
         m_isAccu = param1["IsAccumulated"];
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return m_rewardVec;
      }
      
      public function get month() : int
      {
         return m_month;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

