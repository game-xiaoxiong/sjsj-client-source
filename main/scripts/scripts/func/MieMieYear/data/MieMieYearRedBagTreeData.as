package func.MieMieYear.data
{
   import data.PlayerData;
   
   public class MieMieYearRedBagTreeData
   {
      
      private var m_iSelfBagCnt:int;
      
      private var m_iSelfBagToday:int;
      
      private var m_vecHang:Vector.<PlayerData>;
      
      public function MieMieYearRedBagTreeData()
      {
         super();
         m_vecHang = new Vector.<PlayerData>();
      }
      
      public function set selfBagCnt(param1:int) : void
      {
         m_iSelfBagCnt = param1;
      }
      
      public function get selfBagCnt() : int
      {
         return m_iSelfBagCnt;
      }
      
      public function set selfBagToday(param1:int) : void
      {
         m_iSelfBagToday = param1;
      }
      
      public function get selfBagToday() : int
      {
         return m_iSelfBagToday;
      }
      
      public function get vecHang() : Vector.<PlayerData>
      {
         return m_vecHang;
      }
   }
}

