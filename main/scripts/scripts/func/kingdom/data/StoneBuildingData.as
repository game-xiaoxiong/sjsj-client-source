package func.kingdom.data
{
   public class StoneBuildingData extends AbsBuildingData
   {
      
      public function StoneBuildingData()
      {
         super();
         this.m_buildingId = 2;
         this.m_plantContainer = new PlantContainer(m_buildingId,this);
      }
   }
}

