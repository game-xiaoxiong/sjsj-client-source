package func.nation.hall
{
   import data.newTask.NewTaskOneReward;
   
   public class UnitedNationsRankRewardInfo
   {
      
      private var m_lowLimit:int;
      
      private var m_rewardVec:Vector.<NewTaskOneReward>;
      
      private var m_desc:String;
      
      public function UnitedNationsRankRewardInfo(param1:Object)
      {
         var _loc3_:String = null;
         super();
         var _loc4_:Array = String(param1.Range).split(",");
         m_lowLimit = int(_loc4_[0]);
         m_desc = param1.Desc;
         var _loc2_:Array = String(param1.ItemList).split(";");
         m_rewardVec = new Vector.<NewTaskOneReward>();
         for each(_loc3_ in _loc2_)
         {
            m_rewardVec.push(new NewTaskOneReward(_loc3_.split(",")));
         }
      }
      
      public function get lowLimit() : int
      {
         return this.m_lowLimit;
      }
      
      public function getRewardByIndex(param1:int) : NewTaskOneReward
      {
         if(!this.m_rewardVec || this.m_rewardVec.length < param1)
         {
            return null;
         }
         return this.m_rewardVec[param1 - 1];
      }
      
      public function get describe() : String
      {
         return this.m_desc;
      }
   }
}

