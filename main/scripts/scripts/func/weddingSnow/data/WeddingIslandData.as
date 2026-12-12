package func.weddingSnow.data
{
   import func.weddingSnow.WeddingSnowControl;
   
   public class WeddingIslandData
   {
      
      private var m_catchRedLeaveTime:int;
      
      private var m_exchangeArr:Array;
      
      public function WeddingIslandData()
      {
         super();
      }
      
      public function get exchangeArr() : Array
      {
         return m_exchangeArr;
      }
      
      public function set exchangeArr(param1:Array) : void
      {
         m_exchangeArr = param1;
      }
      
      public function get catchRedLeaveTime() : int
      {
         return m_catchRedLeaveTime;
      }
      
      public function set catchRedLeaveTime(param1:int) : void
      {
         m_catchRedLeaveTime = param1;
      }
      
      public function checkCanExchanged(param1:int) : int
      {
         var _loc2_:WeddingExchangeConfigDataItem = WeddingExchangeConfigData.getInstance().getItem(param1);
         if(_loc2_.isOnce && m_exchangeArr[param1] >= _loc2_.limitCnt)
         {
            return 1;
         }
         if(_loc2_.needNum > WeddingSnowControl.getInstance().getItemCnt(18116))
         {
            return 2;
         }
         return 0;
      }
   }
}

