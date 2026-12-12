package boss.spriter
{
   public class ChildReference
   {
      
      public var id:int;
      
      public var timeline:int;
      
      public var key:int;
      
      public var parent:int;
      
      public var zIndex:int;
      
      public function ChildReference()
      {
         super();
      }
      
      public function get xmlString() : String
      {
         var _loc1_:String = "id=\"" + this.id + "\"";
         if(this.parent >= 0)
         {
            _loc1_ += " parent=\"" + this.parent + "\"";
         }
         _loc1_ += " timeline=\"" + this.timeline + "\"";
         return _loc1_ + (" key=\"" + this.key + "\"");
      }
   }
}

