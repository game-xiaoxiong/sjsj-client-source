package func.kingdom.data
{
   public class KingdomOpenLimitCfgDataItem
   {
      
      private var m_buildingId:int;
      
      private var m_needHomeLevel:int;
      
      public function KingdomOpenLimitCfgDataItem(param1:Object)
      {
         super();
         m_buildingId = int(param1["Building"]);
         m_needHomeLevel = int(param1["MainLevel"]);
      }
      
      public function get needHomeLevel() : int
      {
         return m_needHomeLevel;
      }
      
      public function set needHomeLevel(param1:int) : void
      {
         m_needHomeLevel = param1;
      }
      
      public function get buildingId() : int
      {
         return m_buildingId;
      }
      
      public function set buildingId(param1:int) : void
      {
         m_buildingId = param1;
      }
   }
}

