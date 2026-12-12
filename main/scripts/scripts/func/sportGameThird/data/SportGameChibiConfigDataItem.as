package func.sportGameThird.data
{
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class SportGameChibiConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_passId:int;
      
      private var m_pointIndex:int;
      
      private var m_rewardList:Vector.<PropBaseData>;
      
      private var m_pointName:String;
      
      private var m_pointBmp:String;
      
      public function SportGameChibiConfigDataItem(param1:*)
      {
         super();
         m_id = param1["PointId"];
         m_passId = param1["PassId"];
         m_pointIndex = param1["PointIndex"];
         m_rewardList = StringUtil.readRewardVecFromXML(param1["RewardList"]);
         m_pointName = param1["PointName"];
         m_pointBmp = param1["PointBmp"];
      }
      
      public function get pointBmp() : String
      {
         return m_pointBmp;
      }
      
      public function get pointName() : String
      {
         return m_pointName;
      }
      
      public function get rewardList() : Vector.<PropBaseData>
      {
         return m_rewardList;
      }
      
      public function get pointIndex() : int
      {
         return m_pointIndex;
      }
      
      public function get passId() : int
      {
         return m_passId;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

