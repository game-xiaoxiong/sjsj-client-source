package boss.spriter
{
   public class TimelineKey
   {
      
      public var id:int;
      
      public var time:int;
      
      public var spin:int;
      
      public var child:Child;
      
      public function TimelineKey()
      {
         super();
      }
      
      public function get xmlString() : String
      {
         var _loc1_:String = "                <key id=\"" + this.id + "\"";
         if(this.time > 0)
         {
            _loc1_ += " time=\"" + this.time + "\"";
         }
         if(this.spin >= 0)
         {
            _loc1_ += " spin=\"" + this.spin + "\"";
         }
         _loc1_ += ">\r\n";
         _loc1_ += this.child.xmlString;
         return _loc1_ + "                </key>\r\n";
      }
   }
}

