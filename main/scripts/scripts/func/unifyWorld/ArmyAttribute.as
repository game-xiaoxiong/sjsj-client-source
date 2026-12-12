package func.unifyWorld
{
   public class ArmyAttribute
   {
      
      private var m_id:int;
      
      private var m_name:String;
      
      private var m_itemResource:String;
      
      private var m_hp:int;
      
      private var m_attack:int;
      
      private var m_defence:int;
      
      public function ArmyAttribute(param1:Object)
      {
         super();
         this.m_id = param1.Id;
         this.m_name = param1.Name;
         this.m_itemResource = param1.ItemResource;
         this.m_hp = param1.Hp;
         this.m_attack = param1.Attack;
         this.m_defence = param1.Defence;
      }
      
      public function get defence() : int
      {
         return m_defence;
      }
      
      public function get attack() : int
      {
         return m_attack;
      }
      
      public function get hp() : int
      {
         return m_hp;
      }
      
      public function get itemResource() : String
      {
         return m_itemResource;
      }
      
      public function get name() : String
      {
         return m_name;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

