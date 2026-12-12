package func.kingdom.data
{
   public class AbsBuildingData
   {
      
      protected var m_level:int = 1;
      
      protected var m_buildingId:int;
      
      protected var m_plantContainer:PlantContainer;
      
      protected var m_multiStatus:MultiStatusData;
      
      public function AbsBuildingData()
      {
         super();
      }
      
      public function get buildingId() : int
      {
         return m_buildingId;
      }
      
      public function set buildingId(param1:*) : void
      {
         m_buildingId = param1;
      }
      
      public function get seedHole() : int
      {
         if(this.m_plantContainer)
         {
            return m_plantContainer.seedHole;
         }
         return 0;
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
      
      public function set level(param1:int) : void
      {
         this.m_level = param1;
      }
      
      public function get iconLevel() : int
      {
         if(m_buildingId == 101)
         {
            if(m_level < 5)
            {
               return m_level + 1 >> 1;
            }
            return 3;
         }
         if(m_level < 5)
         {
            return 1;
         }
         if(m_level < 10)
         {
            return 2;
         }
         if(m_level < 15)
         {
            return 3;
         }
         if(m_level < 20)
         {
            return 4;
         }
         return 5;
      }
      
      public function get seedArr() : Array
      {
         if(m_plantContainer)
         {
            return m_plantContainer.seedArr;
         }
         return null;
      }
      
      public function checkHasCollect() : Boolean
      {
         if(this.m_plantContainer)
         {
            return this.m_plantContainer.checkHasCollect();
         }
         return false;
      }
      
      public function receiveInfo(param1:Array) : void
      {
         if(m_plantContainer)
         {
            m_plantContainer.receiveInfo(param1);
         }
      }
      
      public function getGridInfoByIndex(param1:int) : Array
      {
         if(m_plantContainer)
         {
            return m_plantContainer.getGridInfoByIndex(param1);
         }
         return null;
      }
      
      public function get currentCollect() : int
      {
         if(m_plantContainer)
         {
            return m_plantContainer.currentCollect;
         }
         return 0;
      }
      
      public function get gridInfo() : Array
      {
         if(m_plantContainer)
         {
            return m_plantContainer.gridInfo;
         }
         return null;
      }
      
      public function get status() : int
      {
         if(m_multiStatus)
         {
            return m_multiStatus.status;
         }
         return 0;
      }
      
      public function receiveStatus(param1:int) : void
      {
         if(m_multiStatus)
         {
            m_multiStatus.receiveStatus(param1);
         }
      }
   }
}

