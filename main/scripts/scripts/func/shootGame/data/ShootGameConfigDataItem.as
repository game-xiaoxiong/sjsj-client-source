package func.shootGame.data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class ShootGameConfigDataItem
   {
      
      private var m_radio:int;
      
      private var m_id:int;
      
      private var m_rewardList:Vector.<PropBaseData>;
      
      public function ShootGameConfigDataItem(param1:*)
      {
         super();
         m_radio = param1["Ratio"];
         m_id = param1["ID"];
         m_rewardList = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
      }
      
      public function get radio() : int
      {
         return m_radio;
      }
      
      public function get rewardList() : Vector.<PropBaseData>
      {
         return m_rewardList;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

