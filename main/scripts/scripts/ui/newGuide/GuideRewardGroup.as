package ui.newGuide
{
   public class GuideRewardGroup
   {
      
      private var m_id:int;
      
      private var m_count:int;
      
      public function GuideRewardGroup(param1:int, param2:int)
      {
         super();
         this.m_id = param1;
         this.m_count = param2;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get count() : int
      {
         return this.m_count;
      }
   }
}

