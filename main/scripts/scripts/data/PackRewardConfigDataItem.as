package data
{
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class PackRewardConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_type:int;
      
      private var m_rawList:Vector.<PropBaseData>;
      
      private var m_itemId:int;
      
      public function PackRewardConfigDataItem(param1:*)
      {
         super();
         m_id = int(param1["PacksId"]);
         m_type = int(param1["PacksType"]);
         m_rawList = CommonUtils.readRewardVecFromXML(param1["RawList"]);
         m_itemId = int(param1["ItemId"]);
      }
      
      public function get itemId() : int
      {
         return m_itemId;
      }
      
      public function get rawList() : Vector.<PropBaseData>
      {
         return m_rawList;
      }
      
      public function get type() : int
      {
         return m_type;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function getRewardById(param1:int) : PropBaseData
      {
         for each(var _loc2_:PropBaseData in m_rawList)
         {
            if(_loc2_ && _loc2_.itemId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

