package func.barracks.data
{
   public class GodCampConfigDataItem
   {
      
      private var m_level:int;
      
      private var m_commander:int;
      
      private var m_viceCommander:int;
      
      private var m_captian:int;
      
      private var m_member:int;
      
      private var m_total:int;
      
      public function GodCampConfigDataItem(param1:*)
      {
         super();
         m_level = param1["Id"];
         m_commander = param1["Commander"];
         m_viceCommander = param1["ViceCommander"];
         m_captian = param1["Captain"];
         m_member = param1["Member"];
         m_total = param1["Total"];
      }
      
      public function get total() : int
      {
         return m_total;
      }
      
      public function get member() : int
      {
         return m_member;
      }
      
      public function get captian() : int
      {
         return m_captian;
      }
      
      public function get viceCommander() : int
      {
         return m_viceCommander;
      }
      
      public function get commander() : int
      {
         return m_commander;
      }
      
      public function get level() : int
      {
         return m_level;
      }
   }
}

