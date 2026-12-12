package newFunc.skinActivity
{
   public class SkinActivityData
   {
      
      private var m_id:int;
      
      private var m_mallId:int;
      
      private var m_mallIdActivity:int;
      
      private var m_soulId:int;
      
      private var m_skillId:int;
      
      private var m_tag:int;
      
      private var m_suitId:int;
      
      private var m_type:int;
      
      public function SkinActivityData(param1:Object = null)
      {
         super();
         if(param1)
         {
            m_id = param1["Id"];
            m_mallId = param1["MallId"];
            m_mallIdActivity = param1["MallIdActivity"];
            m_soulId = param1["Soul"];
            m_skillId = param1["SkillId"];
            m_tag = param1["Tag"];
            m_suitId = param1["SuitId"];
            m_type = param1["Type"];
         }
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get mallID() : int
      {
         return m_mallId;
      }
      
      public function get mallIdActivity() : int
      {
         return m_mallIdActivity;
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function get skillId() : int
      {
         return m_skillId;
      }
      
      public function get tag() : int
      {
         return m_tag;
      }
      
      public function get suitId() : int
      {
         return m_suitId;
      }
      
      public function get type() : int
      {
         return m_type;
      }
   }
}

