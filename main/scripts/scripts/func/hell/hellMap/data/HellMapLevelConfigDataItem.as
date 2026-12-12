package func.hell.hellMap.data
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import utils.StringUtil;
   
   public class HellMapLevelConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_reputationStart:int;
      
      private var m_reputationEnd:int;
      
      private var m_voteNum:int;
      
      private var m_packItemVec:Vector.<PackRewardConfigDataItem>;
      
      private var m_titleName:String;
      
      public function HellMapLevelConfigDataItem(param1:Object = null)
      {
         var _loc3_:int = 0;
         super();
         if(param1 == null)
         {
            m_id = 13;
            return;
         }
         m_packItemVec = new Vector.<PackRewardConfigDataItem>();
         m_id = param1["Level"];
         m_reputationStart = param1["MinReputation"];
         m_reputationEnd = param1["MaxReputation"];
         var _loc2_:Array = StringUtil.extractStringToIntArray(param1["DailyRewardId"]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            m_packItemVec.push(PackRewardConfigData.getInstance().getItem(_loc2_[_loc3_]));
            _loc3_++;
         }
         m_titleName = param1["Title"];
      }
      
      public function get packItemVec() : Vector.<PackRewardConfigDataItem>
      {
         return m_packItemVec;
      }
      
      public function get titleName() : String
      {
         return m_titleName;
      }
      
      public function get voteNum() : int
      {
         return m_voteNum;
      }
      
      public function get reputationEnd() : int
      {
         return m_reputationEnd;
      }
      
      public function get reputationStart() : int
      {
         return m_reputationStart;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

