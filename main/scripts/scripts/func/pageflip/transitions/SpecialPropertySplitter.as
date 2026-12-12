package func.pageflip.transitions
{
   public class SpecialPropertySplitter
   {
      
      public var splitValues:Function;
      
      public function SpecialPropertySplitter(param1:Function)
      {
         super();
         splitValues = param1;
      }
      
      public function toString() : String
      {
         var _loc1_:String = "";
         _loc1_ += "[SpecialPropertySplitter ";
         _loc1_ += "splitValues:" + String(splitValues);
         return _loc1_ + "]";
      }
   }
}

