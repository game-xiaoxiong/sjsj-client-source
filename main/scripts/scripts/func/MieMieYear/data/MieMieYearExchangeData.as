package func.MieMieYear.data
{
   import func.MieMieYear.MieMieYearControl;
   import func.yecha.data.CommonExchangeData;
   import func.yecha.data.YechaExchangeConfigData;
   import func.yecha.data.YechaExchangeConfigDataItem;
   
   public class MieMieYearExchangeData extends CommonExchangeData
   {
      
      public function MieMieYearExchangeData()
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
         if(_loc2_.costVec[0].curHeapNum > MieMieYearControl.getInstance().getItemNum(22056))
         {
            return 2;
         }
         return 0;
      }
   }
}

