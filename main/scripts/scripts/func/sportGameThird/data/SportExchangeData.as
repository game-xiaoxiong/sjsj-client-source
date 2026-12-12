package func.sportGameThird.data
{
   import func.sportGameThird.SportGameThirdControl;
   import func.yecha.data.CommonExchangeData;
   import func.yecha.data.YechaExchangeConfigData;
   import func.yecha.data.YechaExchangeConfigDataItem;
   
   public class SportExchangeData extends CommonExchangeData
   {
      
      public function SportExchangeData()
      {
         super();
      }
      
      override public function abs_checkCanExchanged(param1:int) : int
      {
         var _loc2_:YechaExchangeConfigDataItem = YechaExchangeConfigData.getInstance().getItem(param1);
         if(_loc2_.isOnce > 0 && m_exchangeRewardArr[param1] >= _loc2_.isOnce)
         {
            return 1;
         }
         if(_loc2_.costVec[0].curHeapNum > SportGameThirdControl.getInstance().m_wubiNum)
         {
            return 2;
         }
         return 0;
      }
   }
}

