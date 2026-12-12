package utils
{
   import render.IRenderItem;
   
   public class RoleViewList
   {
      
      private const PACKAGE_STR:String = "role.RoleViewList";
      
      private var m_map:HashMap = new HashMap();
      
      public function RoleViewList()
      {
         super();
      }
      
      public function removeRole(param1:int) : IRenderItem
      {
         return this.m_map.remove(param1);
      }
      
      public function addRole(param1:int, param2:IRenderItem) : void
      {
         this.m_map.put(param1,param2);
      }
      
      public function getRole(param1:int) : IRenderItem
      {
         return this.m_map.getValue(param1);
      }
      
      public function clearRole() : void
      {
         this.m_map.eachValue(this.destroyRole);
         this.m_map.clear();
      }
      
      private function destroyRole(param1:IRenderItem) : void
      {
         if(param1)
         {
            param1.destroy();
         }
      }
      
      public function hasRole(param1:int) : Boolean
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

