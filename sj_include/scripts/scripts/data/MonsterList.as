package data
{
   import utils.HashMap;
   
   public class MonsterList
   {
      
      private const PACKAGE_STR:String = "data.MonsterList";
      
      private var m_map:HashMap = new HashMap();
      
      public function MonsterList()
      {
         super();
      }
      
      public function getMonsterByType(param1:int) : MonsterData
      {
         var _loc2_:MonsterData = null;
         for each(_loc2_ in this.m_map.content)
         {
            if(_loc2_.classID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function removeMonster(param1:int) : IroleData
      {
         return this.m_map.remove(param1);
      }
      
      public function addMonster(param1:MonsterData) : void
      {
         this.m_map.put(param1.id,param1);
      }
      
      public function getMonster(param1:int) : MonsterData
      {
         return this.m_map.getValue(param1);
      }
      
      public function clearMonster() : void
      {
         this.m_map.clear();
      }
      
      public function hasMonster(param1:int) : Boolean
      {
         return this.m_map.containsKey(param1);
      }
      
      public function get size() : int
      {
         return this.m_map.size();
      }
      
      public function get map() : HashMap
      {
         return this.m_map;
      }
   }
}

