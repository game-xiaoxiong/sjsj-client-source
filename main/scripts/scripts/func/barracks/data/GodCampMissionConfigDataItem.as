package func.barracks.data
{
   import utils.StringUtil;
   
   public class GodCampMissionConfigDataItem
   {
      
      private var m_missionId:int;
      
      private var m_colorType:int;
      
      private var m_rewardPack:Array = [];
      
      private var m_rewardDesc:String;
      
      public function GodCampMissionConfigDataItem(param1:*)
      {
         var _loc2_:int = 0;
         super();
         m_missionId = param1["CondId"];
         m_colorType = param1["Color"];
         m_rewardDesc = param1["rewardDesc"];
         var _loc3_:Array = StringUtil.extractStringToArray(param1["RewardPack"]);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            m_rewardPack.push(_loc3_[0]);
            _loc2_++;
         }
      }
      
      public function get rewardDesc() : String
      {
         return m_rewardDesc;
      }
      
      public function get rewardPack() : Array
      {
         return m_rewardPack;
      }
      
      public function get colorType() : int
      {
         return m_colorType;
      }
      
      public function get missionId() : int
      {
         return m_missionId;
      }
   }
}

