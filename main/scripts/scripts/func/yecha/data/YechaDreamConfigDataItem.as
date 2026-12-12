package func.yecha.data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class YechaDreamConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_killCnt:int;
      
      private var m_rewardList:Vector.<PropBaseData>;
      
      public function YechaDreamConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["IDX"];
         m_killCnt = param1["KillCnt"];
         m_rewardList = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
      }
      
      public function get rewardList() : Vector.<PropBaseData>
      {
         return m_rewardList;
      }
      
      public function get killCnt() : int
      {
         return m_killCnt;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

