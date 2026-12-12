package func.MieMieYear.data
{
   import flash.utils.Dictionary;
   
   public class MieMieYearPinkBagData
   {
      
      private var m_iGiveBagCnt:int;
      
      private var m_iGiveBagFlag:int;
      
      private var m_dicGiveRecord:Dictionary;
      
      public function MieMieYearPinkBagData()
      {
         super();
         m_dicGiveRecord = new Dictionary();
      }
      
      public function set giveBagCnt(param1:int) : void
      {
         m_iGiveBagCnt = param1;
      }
      
      public function get giveBagCnt() : int
      {
         return m_iGiveBagCnt;
      }
      
      public function set giveBagFlag(param1:int) : void
      {
         m_iGiveBagFlag = param1;
      }
      
      public function get giveBagFlag() : int
      {
         return m_iGiveBagFlag;
      }
      
      public function addGiveRecord(param1:int) : void
      {
         m_dicGiveRecord[param1] = 1;
      }
      
      public function checkGiveRecord(param1:int) : Boolean
      {
         return m_dicGiveRecord[param1] == 1;
      }
   }
}

