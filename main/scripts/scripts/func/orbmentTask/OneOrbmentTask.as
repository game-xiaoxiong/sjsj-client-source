package func.orbmentTask
{
   public class OneOrbmentTask
   {
      
      private var m_id:int;
      
      private var m_passArr:Array;
      
      private var m_rewardList:Array;
      
      private var m_describeArr:Array;
      
      public function OneOrbmentTask(param1:Object)
      {
         var _loc4_:String = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         super();
         this.m_id = param1.ID;
         var _loc5_:Array = String(param1.Reward).split(";");
         this.m_rewardList = [];
         for each(_loc4_ in _loc5_)
         {
            _loc3_ = _loc4_.split(",");
            this.m_rewardList.push({
               "id":int(_loc3_[0]),
               "count":int(_loc3_[1])
            });
         }
         this.m_passArr = [];
         _loc3_ = String(param1.PassID).split(",");
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            this.m_passArr[_loc2_] = int(_loc3_[_loc2_]);
            _loc2_++;
         }
         this.m_describeArr = [];
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            if(param1["Describe" + (_loc2_ + 1)])
            {
               this.m_describeArr[_loc2_] = param1["Describe" + (_loc2_ + 1)];
            }
            _loc2_++;
         }
      }
      
      public function get passArr() : Array
      {
         return m_passArr;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function getPassByIndex(param1:int) : int
      {
         if(param1 > 4 || param1 < 1)
         {
            return 0;
         }
         return this.m_passArr[param1 - 1];
      }
      
      public function getDescribeByIndex(param1:int) : String
      {
         if(param1 > 5 || param1 < 1)
         {
            return "";
         }
         return this.m_describeArr[param1 - 1];
      }
      
      public function getRewardByIndex(param1:int) : Object
      {
         return this.m_rewardList[param1];
      }
   }
}

