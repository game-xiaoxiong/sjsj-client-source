package boss.spriter
{
   public class Timeline
   {
      
      public var id:String;
      
      public var name:String;
      
      public var isBone:Boolean;
      
      public var keys:Vector.<TimelineKey>;
      
      public function Timeline(param1:String, param2:String, param3:Vector.<TimelineKey>, param4:Boolean)
      {
         super();
         this.id = param1;
         this.name = param2;
         this.keys = param3;
         this.isBone = param4;
      }
      
      public function get xmlString() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "            <timeline id=\"" + this.id + "\" name=\"" + this.name + "\"";
         if(this.isBone)
         {
            _loc1_ += " object_type=\"bone\"";
         }
         _loc1_ += ">\r\n";
         _loc2_ = 0;
         while(_loc2_ < this.keys.length)
         {
            _loc1_ += this.keys[_loc2_].xmlString;
            _loc2_++;
         }
         return _loc1_ + "            </timeline>\r\n";
      }
   }
}

