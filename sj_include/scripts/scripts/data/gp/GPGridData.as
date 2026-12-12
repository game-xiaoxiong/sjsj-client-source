package data.gp
{
   public class GPGridData
   {
      
      private var m_describe:String;
      
      private var m_icon:String;
      
      private var m_type:int;
      
      private var m_level:int;
      
      public function GPGridData(param1:int, param2:int, param3:String, param4:String)
      {
         super();
         this.m_type = param1;
         this.m_level = param2;
         this.m_describe = param3;
         this.m_icon = param4;
      }
      
      public function get describe() : String
      {
         return this.m_describe;
      }
      
      public function get icon() : String
      {
         return this.m_icon;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
   }
}

