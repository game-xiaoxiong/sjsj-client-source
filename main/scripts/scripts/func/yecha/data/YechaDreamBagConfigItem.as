package func.yecha.data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class YechaDreamBagConfigItem
   {
      
      private var m_id:int;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      public function YechaDreamBagConfigItem(param1:Object)
      {
         super();
         m_id = param1["IDX"];
         m_rewardVec = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return m_rewardVec;
      }
      
      public function set rewardVec(param1:Vector.<PropBaseData>) : void
      {
         m_rewardVec = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
   }
}

