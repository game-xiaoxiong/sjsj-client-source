package boss.spriter
{
   public class MainlineKey
   {
      
      public var id:int;
      
      public var time:int;
      
      public var refs:Vector.<ChildReference>;
      
      public var bones:Vector.<ChildReference>;
      
      public var children:Vector.<MainlineChild>;
      
      public function MainlineKey()
      {
         super();
      }
      
      public function get xmlString() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "                <key id=\"" + this.id + "\"";
         if(this.time > 0)
         {
            _loc1_ += " time=\"" + this.time + "\"";
         }
         _loc1_ += ">\r\n";
         _loc2_ = 0;
         while(_loc2_ < this.bones.length)
         {
            _loc1_ += "                    <bone_ref " + this.bones[_loc2_].xmlString + "/>\r\n";
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.refs.length)
         {
            _loc1_ += "                    <object_ref " + this.refs[_loc2_].xmlString;
            if(Boolean(this.children))
            {
               _loc1_ += " " + this.children[_loc2_].xmlString;
            }
            _loc1_ += "/>\r\n";
            _loc2_++;
         }
         return _loc1_ + "                </key>\r\n";
      }
   }
}

