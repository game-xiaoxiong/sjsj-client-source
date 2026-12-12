package data.task
{
   import data.propData.PropBaseData;
   
   public class TaskRewardData
   {
      
      public var exp:int = 0;
      
      public var money:int = 0;
      
      public var bindMoney:int = 0;
      
      public var gold:int = 0;
      
      public var bindGold:int = 0;
      
      public var goods:Array;
      
      public function TaskRewardData()
      {
         super();
      }
      
      public function addGoods(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc5_:PropBaseData = null;
         if(!param1)
         {
            return;
         }
         if(!this.goods)
         {
            this.goods = new Array();
         }
         var _loc6_:Boolean = true;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc5_ = param1[_loc2_];
            _loc6_ = true;
            _loc3_ = 0;
            while(_loc3_ < this.goods.length)
            {
               _loc4_ = this.goods[_loc3_];
               if(_loc5_.itemId == _loc4_.itemId)
               {
                  _loc4_.curHeapNum += _loc5_.curHeapNum;
                  _loc6_ = false;
                  break;
               }
               _loc3_++;
            }
            if(_loc6_)
            {
               this.goods.push(param1[_loc2_]);
            }
            _loc2_++;
         }
      }
   }
}

