package func.pumpkinCity.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class GhostLevelConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_exploitStart:int;
      
      private var m_exploitEnd:int;
      
      private var m_voteNum:int;
      
      private var m_propVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_titleId:String;
      
      private var m_titleName:String;
      
      private var m_storyId:int;
      
      public function GhostLevelConfigDataItem(param1:Object = null)
      {
         var _loc2_:Array = null;
         var _loc3_:PropBaseData = null;
         super();
         if(param1 == null)
         {
            m_id = 13;
            return;
         }
         m_id = param1["Id"];
         var _loc4_:Array = StringUtil.extractStringToIntArray(param1["ExploitRange"]);
         m_exploitStart = _loc4_[0];
         m_exploitEnd = _loc4_[1];
         _loc4_ = StringUtil.extractStringToArray(param1["RewardList"].toString(),";");
         for each(var _loc5_:String in _loc4_)
         {
            _loc2_ = StringUtil.extractStringToIntArray(_loc5_);
            _loc3_ = GameData.g_propList.getProp(_loc2_[0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc2_[1];
               m_propVec.push(_loc3_);
            }
         }
         m_titleId = param1["TitleId"];
         m_titleName = param1["Title"];
         m_voteNum = param1["VoteNum"];
         m_storyId = param1["StoryId"];
      }
      
      public function get storyId() : int
      {
         return m_storyId;
      }
      
      public function get titleName() : String
      {
         return m_titleName;
      }
      
      public function get titleId() : String
      {
         return m_titleId;
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function get voteNum() : int
      {
         return m_voteNum;
      }
      
      public function get exploitEnd() : int
      {
         return m_exploitEnd;
      }
      
      public function get exploitStart() : int
      {
         return m_exploitStart;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

