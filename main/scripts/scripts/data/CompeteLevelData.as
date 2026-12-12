package data
{
   public class CompeteLevelData
   {
      
      private var m_level:int;
      
      private var m_icon:String;
      
      private var m_exp:int;
      
      public function CompeteLevelData()
      {
         super();
      }
      
      public function readXml(param1:Object) : void
      {
         this.m_level = param1["Lv"];
         this.m_icon = param1["Icon"];
         this.m_exp = param1["Exp"];
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
      
      public function get icon() : String
      {
         return this.m_icon;
      }
      
      public function get exp() : int
      {
         return this.m_exp;
      }
   }
}

