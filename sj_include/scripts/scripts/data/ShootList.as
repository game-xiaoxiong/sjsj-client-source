package data
{
   import utils.HashMap;
   
   public class ShootList
   {
      
      private const PACKAGE_STR:String = "data.ShootList";
      
      private var m_map:HashMap = new HashMap();
      
      public function ShootList()
      {
         super();
      }
      
      public function deleteShoot(param1:int) : void
      {
         this.m_map.remove(param1);
      }
      
      public function addShoot(param1:int, param2:ShootData) : void
      {
         this.m_map.put(param1,param2);
      }
      
      public function getShoot(param1:int) : ShootData
      {
         return this.m_map.getValue(param1);
      }
      
      public function clearShoot() : void
      {
         this.m_map.clear();
      }
      
      public function getValues() : Array
      {
         return this.m_map.values();
      }
   }
}

