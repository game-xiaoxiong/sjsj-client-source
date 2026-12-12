package control.map.astar
{
   import control.map.MapGridControl;
   import data.GameData;
   import flash.geom.Point;
   
   public class MapGrid
   {
      
      private var _startNode:Node;
      
      private var _endNode:Node;
      
      private var _nodes:Array;
      
      private var _numCols:int;
      
      private var _numRows:int;
      
      public function MapGrid()
      {
         super();
      }
      
      public function init(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _numCols = param1;
         _numRows = param2;
         _nodes = [];
         _loc3_ = 0;
         while(_loc3_ < _numCols)
         {
            _nodes[_loc3_] = [];
            _loc4_ = 0;
            while(_loc4_ < _numRows)
            {
               _nodes[_loc3_][_loc4_] = new Node(_loc3_,_loc4_);
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      public function getEscapePointList() : Array
      {
         var _loc8_:Node = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Point = null;
         var _loc4_:int = 0;
         var _loc5_:int = 400;
         var _loc1_:Array = [];
         var _loc2_:Point = new Point(GameData.me.x,GameData.me.y);
         _loc6_ = 0;
         while(_loc6_ < _numCols)
         {
            _loc7_ = 0;
            while(_loc7_ < _numRows)
            {
               _loc8_ = _nodes[_loc6_][_loc7_];
               if(_loc8_.walkable)
               {
                  _loc3_ = new Point(_loc8_.x * MapGridControl.getInstance().mapGridW,_loc8_.y * MapGridControl.getInstance().mapGridH);
                  _loc4_ = Point.distance(_loc2_,_loc3_);
                  if(_loc4_ >= _loc5_)
                  {
                     _loc8_.toString();
                     _loc1_.push(_loc8_);
                  }
               }
               _loc7_++;
            }
            _loc6_++;
         }
         return _loc1_;
      }
      
      public function getNode(param1:int, param2:int) : Node
      {
         return _nodes[param1][param2] as Node;
      }
      
      public function setEndNode(param1:int, param2:int) : void
      {
         _endNode = _nodes[param1][param2] as Node;
      }
      
      public function setStartNode(param1:int, param2:int) : void
      {
         _startNode = _nodes[param1][param2] as Node;
      }
      
      public function setWalkable(param1:int, param2:int, param3:Boolean) : void
      {
         _nodes[param1][param2].walkable = param3;
      }
      
      public function get endNode() : Node
      {
         return _endNode;
      }
      
      public function get numCols() : int
      {
         return _numCols;
      }
      
      public function get numRows() : int
      {
         return _numRows;
      }
      
      public function get startNode() : Node
      {
         return _startNode;
      }
   }
}

