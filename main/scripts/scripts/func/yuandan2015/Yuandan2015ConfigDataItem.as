package func.yuandan2015
{
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class Yuandan2015ConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_propVec:Vector.<PropBaseData>;
      
      private var m_exchageCoinArr:Array;
      
      private var m_limitExch:int;
      
      private var m_showExch:Array;
      
      private var m_rewardList:Array;
      
      public function Yuandan2015ConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["Index"];
         m_propVec = StringUtil.readRewardVecFromXML(param1["RewardList"]);
         m_rewardList = StringUtil.extractStringToArrayInArray(param1["RewardList"]);
         m_exchageCoinArr = StringUtil.extractStringToArray(param1["ExchCoins"]);
         m_limitExch = param1["MaxExchCnt"];
         m_showExch = StringUtil.extractStringToArrayArr(param1["ShowExch"]);
      }
      
      public function get limitExch() : int
      {
         return m_limitExch;
      }
      
      public function get exchageCoinArr() : Array
      {
         return m_exchageCoinArr;
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get showExch() : Array
      {
         return m_showExch;
      }
      
      public function get getRewardList() : Array
      {
         return m_rewardList;
      }
   }
}

