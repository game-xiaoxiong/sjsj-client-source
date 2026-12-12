package boss.spriter
{
   public class Folder
   {
      
      public var id:int;
      
      public var name:String;
      
      public var pieces:Vector.<Piece>;
      
      public function Folder()
      {
         super();
      }
      
      public function get xmlString() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "    <folder id=\"" + this.id + "\" name=\"" + this.name + "\">\r\n";
         _loc2_ = 0;
         while(_loc2_ < this.pieces.length)
         {
            _loc1_ += this.pieces[_loc2_].xmlString;
            _loc2_++;
         }
         return _loc1_ + "    </folder>\r\n";
      }
   }
}

