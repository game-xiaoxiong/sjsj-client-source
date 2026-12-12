package func.kingdom.data
{
   public class StorageBuildingData extends AbsBuildingData
   {
      
      public function StorageBuildingData()
      {
         super();
         this.m_buildingId = 4;
      }
      
      public function get currentStorage() : int
      {
         return KingdomDataControl.getInstance().getStorageByLevel(this.m_level);
      }
   }
}

