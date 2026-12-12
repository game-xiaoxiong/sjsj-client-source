package control.map.astar
{
   import control.map.MapGridControl;
   import data.GameData;
   
   public final class FindPathControl
   {
      
      private static var _instance:FindPathControl;
      
      public var astar:AStar;
      
      public var mapGrid:MapGrid;
      
      public function FindPathControl()
      {
         super();
         if(_instance)
         {
            throw Error("单例");
         }
         astar = new AStar();
         mapGrid = new MapGrid();
      }
      
      public static function getInstance() : FindPathControl
      {
         if(_instance == null)
         {
            _instance = new FindPathControl();
         }
         return _instance;
      }
      
      public function initMapGrid(param1:int, param2:int) : void
      {
         mapGrid.init(param1,param2);
      }
      
      public function initNodeStatus(param1:int, param2:int, param3:Boolean) : void
      {
         mapGrid.getNode(param1,param2).walkable = param3;
      }
      
      public function findPath(param1:int, param2:int) : Array
      {
         var _loc4_:int = MapGridControl.getInstance().mapGridW;
         var _loc5_:int = MapGridControl.getInstance().mapGridH;
         this.mapGrid.setStartNode(int(GameData.me.x / _loc4_),int(GameData.me.y / _loc5_));
         this.mapGrid.setEndNode(int(param1 / _loc4_),int(param2 / _loc5_));
         this.astar.findPath(this.mapGrid);
         return this.astar.path;
      }
   }
}

