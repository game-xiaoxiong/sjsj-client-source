package data
{
   public class AbsIconData
   {
      
      public var id:int;
      
      public var name:String;
      
      private var m_icon:String;
      
      public var colorType:int = 0;
      
      public var father:int = 0;
      
      public var move:Boolean = true;
      
      public var quality:uint = 0;
      
      public var actId:int;
      
      public function AbsIconData()
      {
         super();
      }
      
      public function get icon() : String
      {
         return this.m_icon;
      }
      
      public function set icon(param1:String) : void
      {
         this.m_icon = param1;
      }
   }
}

