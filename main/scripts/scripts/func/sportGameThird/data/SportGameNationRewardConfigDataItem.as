package func.sportGameThird.data
{
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class SportGameNationRewardConfigDataItem
   {
      
      private var m_iRank:int;
      
      private var m_arrMale:Vector.<PropBaseData>;
      
      private var m_arrFemale:Vector.<PropBaseData>;
      
      public function SportGameNationRewardConfigDataItem(param1:Object)
      {
         super();
         m_arrMale = new Vector.<PropBaseData>();
         m_arrFemale = new Vector.<PropBaseData>();
         m_iRank = param1["NationRank"];
         m_arrMale = StringUtil.readRewardVecFromXML(param1["RewardListMale"]);
         m_arrFemale = StringUtil.readRewardVecFromXML(param1["RewardListFemale"]);
      }
      
      public function get Rank() : int
      {
         return m_iRank;
      }
      
      public function get Male() : Vector.<PropBaseData>
      {
         return m_arrMale;
      }
      
      public function get Female() : Vector.<PropBaseData>
      {
         return m_arrFemale;
      }
   }
}

