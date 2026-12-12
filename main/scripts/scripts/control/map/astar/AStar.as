package control.map.astar
{
   import flash.display.Sprite;
   
   public class AStar extends Sprite
   {
      
      private var _open:Array;
      
      private var _closed:Array;
      
      private var _grid:MapGrid;
      
      private var _endNode:Node;
      
      private var _startNode:Node;
      
      private var _path:Array;
      
      private var _heuristic:Function;
      
      private var _straightCost:Number = 1;
      
      private var _diagCost:Number = 1.4142135623730951;
      
      public function AStar()
      {
         _heuristic = diagonal;
         super();
      }
      
      private function isOpen(param1:Node) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _open.length)
         {
            if(_open[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function isClosed(param1:Node) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _closed.length)
         {
            if(_closed[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function findPath(param1:MapGrid) : Boolean
      {
         _grid = param1;
         _open = [];
         _closed = [];
         _startNode = _grid.startNode;
         _endNode = _grid.endNode;
         _startNode.g = 0;
         _startNode.h = _heuristic(_startNode);
         _startNode.f = _startNode.g + _startNode.h;
         return search();
      }
      
      public function search() : Boolean
      {
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Node = null;
         var _loc1_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc11_:uint = 1;
         var _loc8_:Node = _startNode;
         while(_loc8_ != _endNode)
         {
            _loc13_ = Math.max(0,_loc8_.x - 1);
            _loc10_ = Math.min(_grid.numCols - 1,_loc8_.x + 1);
            _loc12_ = Math.max(0,_loc8_.y - 1);
            _loc9_ = Math.min(_grid.numRows - 1,_loc8_.y + 1);
            _loc6_ = _loc13_;
            while(_loc6_ <= _loc10_)
            {
               _loc7_ = _loc12_;
               while(_loc7_ <= _loc9_)
               {
                  _loc2_ = _grid.getNode(_loc6_,_loc7_);
                  if(!(_loc2_ == _loc8_ || !_loc2_.walkable))
                  {
                     _loc1_ = _straightCost;
                     if(!(_loc8_.x == _loc2_.x || _loc8_.y == _loc2_.y))
                     {
                        _loc1_ = _diagCost;
                     }
                     _loc4_ = _loc8_.g + _loc1_ * _loc2_.costMultiplier;
                     _loc5_ = _heuristic(_loc2_);
                     _loc3_ = _loc4_ + _loc5_;
                     if(isOpen(_loc2_) || isClosed(_loc2_))
                     {
                        if(_loc3_ < _loc2_.f)
                        {
                           trace("\n第",_loc11_,"轮，有节点重新指向，x=",_loc6_,"，y=",_loc7_,"，g=",_loc4_,"，h=",_loc5_,"，f=",_loc3_,"，test=",_loc2_.toString());
                           _loc2_.f = _loc3_;
                           _loc2_.g = _loc4_;
                           _loc2_.h = _loc5_;
                           _loc2_.parent = _loc8_;
                        }
                     }
                     else
                     {
                        _loc2_.f = _loc3_;
                        _loc2_.g = _loc4_;
                        _loc2_.h = _loc5_;
                        _loc2_.parent = _loc8_;
                        _open.push(_loc2_);
                     }
                  }
                  _loc7_++;
               }
               _loc6_++;
            }
            _closed.push(_loc8_);
            _loc6_ = 0;
            while(_loc6_ < _open.length)
            {
               trace(_open[_loc6_].toString());
               _loc6_++;
            }
            if(_open.length == 0)
            {
               trace("没找到最佳节点，无路可走!");
               return false;
            }
            _open.sortOn("f",16);
            _loc8_ = _open.shift() as Node;
            trace("第",_loc11_,"轮取出的最佳节点为：",_loc8_.toString());
            _loc11_++;
         }
         buildPath();
         return true;
      }
      
      private function buildPath() : void
      {
         _path = [];
         var _loc1_:Node = _endNode;
         _path.push(_loc1_);
         while(_loc1_ != _startNode)
         {
            _loc1_ = _loc1_.parent;
            _path.unshift(_loc1_);
         }
      }
      
      private function manhattan(param1:Node) : Number
      {
         return Math.abs(param1.x - _endNode.x) * _straightCost + Math.abs(param1.y - _endNode.y) * _straightCost;
      }
      
      private function euclidian(param1:Node) : Number
      {
         var _loc2_:Number = param1.x - _endNode.x;
         var _loc3_:Number = param1.y - _endNode.y;
         return Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_) * _straightCost;
      }
      
      private function diagonal(param1:Node) : Number
      {
         var _loc3_:Number = Math.abs(param1.x - _endNode.x);
         var _loc5_:Number = Math.abs(param1.y - _endNode.y);
         var _loc4_:Number = Math.min(_loc3_,_loc5_);
         var _loc2_:Number = _loc3_ + _loc5_;
         return _diagCost * _loc4_ + _straightCost * (_loc2_ - 2 * _loc4_);
      }
      
      public function get visited() : Array
      {
         return _closed.concat(_open);
      }
      
      public function get openArray() : Array
      {
         return this._open;
      }
      
      public function get closedArray() : Array
      {
         return this._closed;
      }
      
      public function get path() : Array
      {
         return _path;
      }
   }
}

