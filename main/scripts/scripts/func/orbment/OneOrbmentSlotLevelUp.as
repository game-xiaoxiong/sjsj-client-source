package func.orbment
{
   public class OneOrbmentSlotLevelUp
   {
      
      private var m_linkOrder:int;
      
      private var m_lvUpCostArr:Array;
      
      private var m_limitLevelArr:Array;
      
      public function OneOrbmentSlotLevelUp(param1:Object)
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc5_:Array = null;
         super();
         this.m_linkOrder = param1.LinkOrder;
         m_limitLevelArr = [];
         this.m_lvUpCostArr = [];
         var _loc4_:String = param1.LvUpCost;
         var _loc6_:Array = _loc4_.split(";");
         for each(_loc3_ in _loc6_)
         {
            _loc5_ = _loc3_.split(",");
            if(_loc5_.length == 3)
            {
               _loc2_ = int(_loc5_[0]);
               this.m_lvUpCostArr[_loc2_] = [{
                  "id":int(_loc5_[1]),
                  "count":int(_loc5_[2])
               }];
            }
            else
            {
               (this.m_lvUpCostArr[_loc2_] as Array).push({
                  "id":int(_loc5_[0]),
                  "count":int(_loc5_[1])
               });
            }
         }
      }
      
      public function get linkOrder() : int
      {
         return this.m_linkOrder;
      }
      
      public function getCostArr(param1:int) : Array
      {
         return this.m_lvUpCostArr[param1];
      }
   }
}

