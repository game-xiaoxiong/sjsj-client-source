package func.explore.data
{
   public class ClueItemData
   {
      
      public static const WANTED_STATUS:int = 0;
      
      public static const ACQUIRED_STATUS:int = 1;
      
      public static const EXPOSED_STATUS:int = 2;
      
      private var m_clueId:int;
      
      private var m_clueInfo:String;
      
      private var m_clueStatus:int = -1;
      
      public function ClueItemData(param1:int)
      {
         super();
         setClueId(param1);
      }
      
      public function get clueStatus() : int
      {
         if(m_clueStatus == -1)
         {
            return 0;
         }
         return m_clueStatus;
      }
      
      public function set clueStatus(param1:int) : void
      {
         if(param1 > m_clueStatus)
         {
            m_clueStatus = param1;
            return;
         }
      }
      
      public function openItem() : void
      {
         m_clueStatus = 2;
      }
      
      public function get clueInfo() : String
      {
         return m_clueInfo;
      }
      
      public function get clueId() : int
      {
         return m_clueId;
      }
      
      private function setClueId(param1:int) : void
      {
         m_clueId = param1;
         var _loc2_:ExploreClueConfigDataItem = ExploreClueConfigData.getInstance().clueDic[m_clueId] as ExploreClueConfigDataItem;
         m_clueInfo = _loc2_.m_clueInfo;
      }
   }
}

