package boss.spriter
{
   public class Animation
   {
      
      public var name:String;
      
      public var id:int;
      
      public var length:int;
      
      public var timelineList:Vector.<Timeline>;
      
      public var mainline:Mainline;
      
      public function Animation()
      {
         super();
         this.timelineList = new Vector.<Timeline>(0);
      }
      
      public function get xmlString() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "        <animation id=\"" + this.id + "\" name=\"" + this.name + "\" length=\"" + this.length + "\">\r\n";
         _loc1_ += this.mainline.xmlString;
         _loc2_ = 0;
         while(_loc2_ < this.timelineList.length)
         {
            _loc1_ += this.timelineList[_loc2_].xmlString;
            _loc2_++;
         }
         return _loc1_ + "        </animation>\r\n";
      }
   }
}

