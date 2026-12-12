package data.skill
{
   import utils.HashMap;
   
   public dynamic class SkillList
   {
      
      private const PACKAGE_STR:String = "game.data.SkillList";
      
      private var m_map:HashMap = new HashMap();
      
      public function SkillList()
      {
         super();
      }
      
      public function deleteSkill(param1:int) : void
      {
         this.m_map.remove(param1);
      }
      
      public function addSkill(param1:int, param2:SkillData) : void
      {
         this.m_map.put(param1,param2);
      }
      
      public function contains(param1:int) : Boolean
      {
         return this.m_map.containsKey(param1);
      }
      
      public function getSkill(param1:int) : SkillData
      {
         return this.m_map.getValue(param1);
      }
      
      public function clearSkill() : void
      {
         this.m_map.clear();
      }
      
      public function getValues() : Array
      {
         return this.m_map.values();
      }
   }
}

