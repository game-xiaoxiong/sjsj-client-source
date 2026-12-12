package func.mallActivity
{
   public class MallActivityRewardData
   {
      
      private var m_id:int;
      
      private var m_rewardList:Array;
      
      private var m_count:int;
      
      public function MallActivityRewardData(param1:Object)
      {
         var _loc2_:String = null;
         var _loc4_:Array = null;
         super();
         this.m_id = param1.Index;
         this.m_count = param1.Count;
         var _loc3_:Array = (param1.RewardList as String).split(";");
         m_rewardList = [];
         for each(_loc2_ in _loc3_)
         {
            _loc4_ = _loc2_.split(",");
            m_rewardList.push(new Array(int(_loc4_[0]),int(_loc4_[1])));
         }
      }
      
      public function get count() : int
      {
         return this.m_count;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get rewardList() : Array
      {
         return this.m_rewardList;
      }
   }
}

