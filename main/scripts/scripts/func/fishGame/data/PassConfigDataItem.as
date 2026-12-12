package func.fishGame.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class PassConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_score:int;
      
      private var m_probArr:Array;
      
      private var m_time:int;
      
      private var m_maxScore:int;
      
      private var m_toolsPrice:Array;
      
      private var m_rewardVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_fishStatusVec:Vector.<FishStatus> = new Vector.<FishStatus>();
      
      private var m_fishCountArr:Array;
      
      private var m_randomArr:Array = [];
      
      public function PassConfigDataItem(param1:Object)
      {
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:FishStatus = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super();
         m_id = int(param1["PassId"]);
         m_score = int(param1["GoalScore"]);
         m_maxScore = int(param1["MaxScore"]);
         m_toolsPrice = StringUtil.extractStringToIntArray(param1["ToolsPrice"]);
         var _loc7_:Array = StringUtil.extractStringToArray(param1["RewardList"].toString(),";");
         for each(var _loc8_:String in _loc7_)
         {
            _loc2_ = StringUtil.extractStringToIntArray(_loc8_);
            _loc5_ = GameData.g_propList.getProp(_loc2_[0]);
            if(_loc5_)
            {
               _loc5_.curHeapNum = _loc2_[1];
               m_rewardVec.push(_loc5_);
            }
         }
         _loc7_ = StringUtil.extractStringToArray(param1["Initial"].toString(),";");
         for each(var _loc9_:String in _loc7_)
         {
            _loc2_ = StringUtil.extractStringToIntArray(_loc9_);
            _loc6_ = new FishStatus(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]);
            m_fishStatusVec.push(_loc6_);
         }
         m_fishCountArr = StringUtil.extractStringToIntArray(param1["FishCount"]);
         _loc3_ = 0;
         while(_loc3_ < m_fishCountArr.length)
         {
            _loc4_ = 0;
            while(_loc4_ < m_fishCountArr[_loc3_])
            {
               m_randomArr.push(_loc3_ + 1);
               _loc4_++;
            }
            _loc3_++;
         }
         m_time = int(param1["Time"]);
      }
      
      public function get randomArr() : Array
      {
         return m_randomArr;
      }
      
      public function get fishCountArr() : Array
      {
         return m_fishCountArr;
      }
      
      public function get fishStatusVec() : Vector.<FishStatus>
      {
         return m_fishStatusVec;
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return m_rewardVec;
      }
      
      public function get maxScore() : int
      {
         return m_maxScore;
      }
      
      public function getToolPrice(param1:int) : int
      {
         return m_toolsPrice[param1 - 1];
      }
      
      public function get time() : int
      {
         return m_time;
      }
      
      public function get score() : int
      {
         return m_score;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

