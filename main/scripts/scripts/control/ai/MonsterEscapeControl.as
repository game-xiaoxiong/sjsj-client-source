package control.ai
{
   import control.map.MapGridControl;
   import control.map.astar.FindPathControl;
   import control.map.astar.Node;
   import control.player.RoleMonsterControl;
   import data.MonsterData;
   import render.role.Monster;
   
   public class MonsterEscapeControl
   {
      
      public static const NORMAL_JUMP_HEIGHT:int = -150;
      
      public static const NORMAL_JUMP_TIME:int = 320;
      
      private static var g_instance:MonsterEscapeControl;
      
      public function MonsterEscapeControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : MonsterEscapeControl
      {
         if(g_instance == null)
         {
            g_instance = new MonsterEscapeControl();
         }
         return g_instance;
      }
      
      public function doEscape(param1:MonsterData) : void
      {
         var _loc2_:Array = FindPathControl.getInstance().mapGrid.getEscapePointList();
         var _loc3_:int = Math.random() * _loc2_.length;
         var _loc6_:Node = _loc2_[_loc3_];
         trace(" _node.x = " + _loc6_.x * MapGridControl.getInstance().mapGridW);
         trace(" _node.y = " + _loc6_.y * MapGridControl.getInstance().mapGridH);
         var _loc5_:Number = _loc6_.x * MapGridControl.getInstance().mapGridW;
         var _loc4_:Number = _loc6_.y * MapGridControl.getInstance().mapGridH;
         var _loc7_:Monster = RoleMonsterControl.getInstance().getMonster(param1.id) as Monster;
         if(_loc7_)
         {
            _loc7_.movePoint(_loc5_,_loc4_);
         }
      }
   }
}

