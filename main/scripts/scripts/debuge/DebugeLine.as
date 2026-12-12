package debuge
{
   import cfg.*;
   import control.*;
   import data.baseData.*;
   import flash.display.*;
   import utils.*;
   
   public class DebugeLine
   {
      
      public static var s_DebugeLineShow:Boolean = true;
      
      private static var s_lineList:HashMap = new HashMap();
      
      private static var s_lineColor:HashMap = new HashMap();
      
      private static var s_lineIndex:HashMap = new HashMap();
      
      public function DebugeLine()
      {
         super();
      }
      
      public static function drawLine(param1:int, param2:RolePosData, param3:RolePosData) : void
      {
         var _loc6_:Shape = null;
         var _loc4_:uint = 0;
         if(!s_DebugeLineShow)
         {
            return;
         }
         if(!s_lineList.containsKey(param1))
         {
            _loc6_ = new Shape();
            s_lineList.put(param1,_loc6_);
            _loc4_ = uint(Math.random() * 4294967295 >> 0);
            s_lineColor.put(param1,_loc4_);
            Global.g_SceneManager.addChildToScene(_loc6_,2);
         }
         else
         {
            _loc6_ = s_lineList.getValue(param1);
         }
         var _loc5_:Number = 3;
         _loc6_.graphics.beginFill(65280,1);
         _loc6_.graphics.drawCircle(param2.x,param2.y,_loc5_);
         _loc6_.graphics.beginFill(16711680,1);
         _loc6_.graphics.drawCircle(param3.x,param3.y,_loc5_);
         _loc6_.graphics.lineStyle(1,s_lineColor.getValue(param1),1);
         _loc6_.graphics.moveTo(param2.x,param2.y);
         _loc6_.graphics.lineTo(param3.x,param3.y);
         _loc6_.graphics.endFill();
      }
      
      public static function clearLine() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < s_lineList.values().length)
         {
            Shape(s_lineList.values()[_loc1_]).graphics.clear();
            Global.g_SceneManager.removeChildFromScene(s_lineList.values()[_loc1_],2);
            _loc1_++;
         }
         s_lineList.clear();
         s_lineColor.clear();
      }
   }
}

