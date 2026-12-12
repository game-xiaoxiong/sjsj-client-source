package func.kingdom.data
{
   public class FoodBuildingData extends AbsBuildingData
   {
      
      public function FoodBuildingData()
      {
         super();
         this.m_buildingId = 3;
         this.m_plantContainer = new PlantContainer(m_buildingId,this);
      }
   }
}

