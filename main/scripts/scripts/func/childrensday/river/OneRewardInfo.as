package func.childrensday.river
{
   public class OneRewardInfo
   {
      
      private var m_id:int;
      
      private var m_rewardId:int;
      
      private var m_rewardCount:int;
      
      private var m_quality:Number;
      
      private var m_describe:String;
      
      public function OneRewardInfo(param1:Object)
      {
         super();
         m_id = param1.id;
         var _loc2_:Array = String(param1.reward).split(",");
         m_rewardId = int(_loc2_[0]);
         m_rewardCount = int(_loc2_[1]);
         m_quality = Number(_loc2_[2]);
         m_describe = String(param1.Desc);
      }
      
      public function get rewardId() : int
      {
         return m_rewardId;
      }
      
      public function get rewardCount() : int
      {
         return m_rewardCount;
      }
      
      public function get quality() : Number
      {
         return m_quality;
      }
      
      public function get describe() : String
      {
         return m_describe;
      }
   }
}

