package func.kingdom.data
{
   public class MoonCakeBuildingData extends AbsBuildingData
   {
      
      public function MoonCakeBuildingData()
      {
         super();
         this.m_buildingId = 101;
         this.m_plantContainer = new PlantContainer(m_buildingId,this);
      }
   }
}

