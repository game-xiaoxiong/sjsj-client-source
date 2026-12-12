package func.kingdom.data
{
   import utils.DateManage;
   
   public class PlantContainer
   {
      
      private var m_buildingId:int;
      
      private var m_gridArr:Array = [];
      
      private var m_seedArr:Array = [];
      
      private var m_seedLevel:int = -1;
      
      private var m_preCollect:int;
      
      private var m_currentCollect:int;
      
      private var m_holeCount:int;
      
      private var m_buildingData:AbsBuildingData;
      
      public function PlantContainer(param1:int, param2:AbsBuildingData)
      {
         super();
         this.m_buildingId = param1;
         m_buildingData = param2;
         m_gridArr = [];
      }
      
      public function checkHasCollect() : Boolean
      {
         m_currentCollect = 0;
         for each(var _loc1_:Array in m_gridArr)
         {
            if(_loc1_[1] != 0 && _loc1_[1] < DateManage.getInstance().getTime().time / 1000)
            {
               m_currentCollect = m_currentCollect + 1;
            }
         }
         if(m_preCollect != m_currentCollect)
         {
            m_preCollect = m_currentCollect;
            return true;
         }
         return false;
      }
      
      public function get currentCollect() : int
      {
         return this.m_currentCollect;
      }
      
      public function get seedArr() : Array
      {
         this.recheckLevel();
         return m_seedArr;
      }
      
      public function get seedHole() : int
      {
         this.recheckLevel();
         return m_holeCount;
      }
      
      private function recheckLevel() : void
      {
         if(this.m_seedLevel != this.m_buildingData.level)
         {
            this.m_seedLevel = this.m_buildingData.level;
            m_seedArr = KingdomDataControl.getInstance().getSeedArray(this.m_buildingId);
            m_holeCount = KingdomDataControl.getInstance().getSeedCount(this.m_buildingId,this.m_seedLevel);
         }
      }
      
      public function receiveInfo(param1:Array) : void
      {
         m_gridArr = param1;
      }
      
      public function get gridInfo() : Array
      {
         return m_gridArr;
      }
      
      public function getGridInfoByIndex(param1:int) : Array
      {
         return m_gridArr[param1];
      }
   }
}

