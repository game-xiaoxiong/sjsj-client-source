package utils
{
   import cfg.*;
   import control.*;
   import control.map.*;
   import data.*;
   import flash.geom.*;
   
   public class MoveUtils
   {
      
      public function MoveUtils()
      {
         super();
      }
      
      public static function getPlayerMoveActionId(param1:IroleData) : int
      {
         var _loc2_:int = -1;
         if((param1.h == 0 || Boolean(param1.isRiding) || Boolean(param1.isChangeHeight)) && param1.curSkillID == 0)
         {
            if(param1.actID == 8 || param1.actID == 9)
            {
               _loc2_ = -1;
            }
            else if(param1.actID == 10)
            {
               _loc2_ = 12;
            }
            else if(param1.dir == 0)
            {
               _loc2_ = 1;
            }
            else
            {
               _loc2_ = 3;
            }
            if(param1.HP == 0)
            {
               _loc2_ = 13;
            }
         }
         return _loc2_;
      }
      
      public static function getPaneldir(param1:IroleData) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1.dir != 0)
         {
            _loc2_ = param1.dir & (8 | 0x0A);
            if(_loc2_ == 8)
            {
               _loc3_ = -1;
            }
            else
            {
               if(_loc2_ != 10)
               {
                  return param1.panelDir;
               }
               _loc3_ = 1;
            }
         }
         else
         {
            _loc3_ = int(param1.panelDir);
         }
         return _loc3_;
      }
      
      public static function getDir() : int
      {
         return KeyControl.getDir();
      }
      
      public static function getMonsterNearPosition(param1:IDisplayData) : Point
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:int = MapGridControl.getInstance().mapGridW;
         var _loc10_:int = MapGridControl.getInstance().mapGridH;
         var _loc7_:int = param1.x / _loc9_;
         var _loc8_:int = param1.y / _loc10_;
         var _loc6_:int = MapGridControl.getInstance().getCellValue(_loc7_ - 1,_loc8_);
         var _loc3_:int = MapGridControl.getInstance().getCellValue(_loc7_ + 1,_loc8_);
         if(_loc6_ == 1)
         {
            if(_loc3_ == 1)
            {
               _loc2_ = int(param1.x);
               _loc4_ = int(param1.y);
            }
            else
            {
               _loc2_ = (_loc7_ + 0.5) * _loc9_;
               _loc4_ = int(param1.y);
            }
         }
         else if(GameData.me.x > param1.x)
         {
            if(_loc3_ == 1)
            {
               _loc2_ = (_loc7_ - 0.5) * _loc9_;
               _loc4_ = int(param1.y);
            }
            else
            {
               _loc2_ = (_loc7_ + 0.5) * _loc9_;
               _loc4_ = int(param1.y);
            }
         }
         else
         {
            _loc2_ = (_loc7_ - 0.5) * _loc9_;
            _loc4_ = int(param1.y);
         }
         return new Point(_loc2_,_loc4_);
      }
   }
}

