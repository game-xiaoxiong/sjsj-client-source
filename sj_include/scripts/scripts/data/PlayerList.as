package data
{
   import utils.HashMap;
   
   public class PlayerList
   {
      
      private const PACKAGE_STR:String = "game.data.characterList";
      
      private var m_map:HashMap = new HashMap();
      
      public function PlayerList()
      {
         super();
      }
      
      public function removePlayer(param1:int) : IroleData
      {
         return this.m_map.remove(param1);
      }
      
      public function addPlayer(param1:int, param2:PlayerData) : void
      {
         this.m_map.put(param1,param2);
      }
      
      public function getPlayer(param1:int) : PlayerData
      {
         return this.m_map.getValue(param1);
      }
      
      public function clearPlayer() : void
      {
         this.m_map.clear();
      }
      
      public function hasPlayer(param1:int) : Boolean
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
      
      public function get values() : Array
      {
         return this.m_map.values();
      }
   }
}

