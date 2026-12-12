package func.yecha.data
{
   public class CommonExchangeData
   {
      
      private static var g_instance:CommonExchangeData;
      
      protected var m_exchangeRewardArr:Array;
      
      public function CommonExchangeData()
      {
         super();
      }
      
      public function get exchangeRewardArr() : Array
      {
         if(m_exchangeRewardArr == null)
         {
            m_exchangeRewardArr = [];
         }
         return m_exchangeRewardArr;
      }
      
      public function set exchangeRewardArr(param1:Array) : void
      {
         m_exchangeRewardArr = param1;
      }
      
      public function abs_checkCanExchanged(param1:int) : int
      {
         return 0;
      }
   }
}

