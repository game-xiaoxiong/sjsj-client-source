package func.specialReward
{
   import utils.DateManage;
   
   public class SpecialRewardData
   {
      
      private var m_id:int;
      
      private var m_rewardArr:Array;
      
      private var m_startTime:int;
      
      private var m_endTime:int;
      
      public function SpecialRewardData(param1:Object)
      {
         var _loc4_:Array = null;
         super();
         m_id = param1["RewardId"];
         var _loc3_:Array = String(param1["TstampRange"]).split(",");
         m_startTime = int(_loc3_[0]);
         m_endTime = int(_loc3_[1]);
         var _loc5_:Array = String(param1["RewardList"]).split(";");
         m_rewardArr = [];
         for each(var _loc2_:String in _loc5_)
         {
            _loc4_ = _loc2_.split(",");
            m_rewardArr.push([int(_loc4_[0]),int(_loc4_[1])]);
         }
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get rewardArr() : Array
      {
         return m_rewardArr;
      }
      
      public function get isEnabled() : Boolean
      {
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc1_ > this.m_startTime && _loc1_ < this.m_endTime)
         {
            return true;
         }
         return false;
      }
   }
}

