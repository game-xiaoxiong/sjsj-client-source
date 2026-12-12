package func.clientClue
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class ClientClueConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_stepTypeArr:Array = [];
      
      private var m_tips:String;
      
      private var m_itemBitmap:String;
      
      private var m_itemGift:int;
      
      public function ClientClueConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["ClueID"];
         m_rewardVec = CommonUtils.readRewardVecFromXML(param1["RewardList"]);
         m_stepTypeArr = StringUtil.extractStringToArrayArr(param1["StepType"]);
         m_itemGift = param1["Item"];
      }
      
      public function get itemGift() : int
      {
         return m_itemGift;
      }
      
      public function getFindConfig(param1:int) : int
      {
         var _loc2_:FindSisterConfigDataItem = null;
         if(m_stepTypeArr[param1 - 1])
         {
            switch(m_stepTypeArr[param1 - 1][0])
            {
               case 1:
                  return -1;
               case 2:
                  _loc2_ = FindSisterConfigData.getInstance().getItem(m_stepTypeArr[param1 - 1][1]);
                  return _loc2_.id;
               case 3:
                  return 100;
            }
         }
         return -1;
      }
      
      public function getItemBitmap(param1:int) : String
      {
         var _loc2_:FindSisterConfigDataItem = null;
         if(m_stepTypeArr[param1 - 1])
         {
            switch(m_stepTypeArr[param1 - 1][0])
            {
               case 1:
                  return "完成";
               case 2:
                  _loc2_ = FindSisterConfigData.getInstance().getItem(m_stepTypeArr[param1 - 1][1]);
                  return "FindYourSister_Special" + _loc2_.specialId;
               case 3:
                  return "FindYourSister_Other11";
            }
         }
         return "";
      }
      
      public function geTips(param1:int) : String
      {
         var _loc2_:FindSisterConfigDataItem = null;
         if(m_stepTypeArr[param1 - 1])
         {
            switch(m_stepTypeArr[param1 - 1][0])
            {
               case 1:
                  return "完成";
               case 2:
                  _loc2_ = FindSisterConfigData.getInstance().getItem(m_stepTypeArr[param1 - 1][1]);
                  return StringUtil.format(_loc2_.tip);
               case 3:
                  return "去鳕鱼扒岛挖宝";
            }
         }
         return "";
      }
      
      public function get stepTypeArr() : Array
      {
         return m_stepTypeArr;
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return m_rewardVec;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

