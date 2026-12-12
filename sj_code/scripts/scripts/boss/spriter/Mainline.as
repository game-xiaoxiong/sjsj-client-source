package boss.spriter
{
   public class Mainline
   {
      
      public var keys:Vector.<MainlineKey>;
      
      public function Mainline(param1:Vector.<MainlineKey>)
      {
         super();
         this.keys = param1;
      }
      
      public function get xmlString() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "            <mainline>\r\n";
         _loc2_ = 0;
         while(_loc2_ < this.keys.length)
         {
            _loc1_ += this.keys[_loc2_].xmlString;
            _loc2_++;
         }
         return _loc1_ + "            </mainline>\r\n";
      }
   }
}

