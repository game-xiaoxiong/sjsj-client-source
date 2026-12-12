package control.map.search
{
   public class Node
   {
      
      public var parent:Node;
      
      public var x:int;
      
      public var y:int;
      
      public var g:int;
      
      public var l:int;
      
      public var f:int;
      
      public var mapX:int = -1;
      
      public var mapY:int = -1;
      
      public var isInOpenNode:Boolean;
      
      public var isClosed:Boolean;
      
      public function Node()
      {
         super();
      }
   }
}

