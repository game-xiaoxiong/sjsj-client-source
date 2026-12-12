package func.catchAGhost.data
{
   import utils.StringUtil;
   
   public class GhostMapConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_areaId:int;
      
      private var m_mapArr:Array;
      
      public function GhostMapConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["ID"]);
         m_areaId = int(param1["AreaID"]);
         m_mapArr = StringUtil.extractStringToIntArray(param1["Map"]);
      }
      
      public function get mapArr() : Array
      {
         return m_mapArr;
      }
      
      public function get areaId() : int
      {
         return m_areaId;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

