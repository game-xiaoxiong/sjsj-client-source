package ui.social.relation
{
   public class RelationData
   {
      
      public var name:String;
      
      public var id:int;
      
      public var sex:int;
      
      public var allowFriend:int;
      
      public var allowStarnger:int;
      
      public var list:Array = [];
      
      public var priorMark:int;
      
      public function RelationData()
      {
         super();
      }
      
      public function getRelationCount(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < list.length)
         {
            if(list[_loc3_][2] == param1)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

