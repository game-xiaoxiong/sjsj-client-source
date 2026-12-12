package utils
{
   import control.data.DataMonsterControl;
   import data.IDisplayData;
   import data.IroleData;
   import data.MonsterData;
   import data.ShootData;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import flash.geom.Point;
   import render.IRenderItem;
   
   public class HitTestMath
   {
      
      public static var TREAT_MODE_OPEN:Boolean;
      
      public function HitTestMath()
      {
         super();
      }
      
      public static function testBulletCube(param1:IDisplayData, param2:ShootData) : Boolean
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:MonsterInfo = null;
         if(param2.rangeX == 0 || param2.rangeY == 0)
         {
            return false;
         }
         if(param1.xRange < 0 && param1.yRange < 0)
         {
            return false;
         }
         var _loc8_:int = int(param2.x);
         if(param2.hasHeight)
         {
            _loc7_ = int(param2.h);
         }
         else
         {
            _loc7_ = 0;
         }
         var _loc4_:int = _loc8_ + param2.rangeX * param2.dir;
         var _loc9_:int = _loc7_ - param2.rangeZ;
         if(param2.rangeY > 0)
         {
            _loc3_ = param2.y - param2.rangeY;
            _loc5_ = int(param2.y);
         }
         else
         {
            _loc5_ = param2.y - param2.rangeY;
            _loc3_ = int(param2.y);
         }
         var _loc6_:int = 0;
         if(param1 && param1 is MonsterData)
         {
            _loc10_ = DataMonsterControl.getInstance().getMonInfo((param1 as MonsterData).classID);
            if(_loc10_)
            {
               _loc6_ = int(_loc10_.hitHeight);
            }
         }
         if(param2.dir >= 0)
         {
            if(param1.x + param1.xRange / 2 >= _loc8_ && param1.x - param1.xRange / 2 < _loc4_ && param1.y - param1.yRange / 2 <= _loc5_ && param1.y + param1.yRange / 2 > _loc3_ && param1.h + _loc6_ <= _loc7_ && param1.h + _loc6_ > _loc9_)
            {
               return true;
            }
         }
         else if(param1.x - param1.xRange / 2 <= _loc8_ && param1.x + param1.xRange / 2 > _loc4_ && param1.y - param1.yRange / 2 <= _loc5_ && param1.y + param1.yRange / 2 > _loc3_ && param1.h + _loc6_ <= _loc7_ && param1.h + _loc6_ > _loc9_)
         {
            return true;
         }
         return false;
      }
      
      public static function checkAIBulletCube(param1:IDisplayData, param2:ShootData) : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(param2.rangeX == 0 || param2.rangeY == 0)
         {
            return false;
         }
         if(param1.xRange < 0 && param1.yRange < 0)
         {
            return false;
         }
         var _loc7_:int = int(param2.x);
         if(param2.hasHeight)
         {
            _loc6_ = int(param2.h);
         }
         else
         {
            _loc6_ = 0;
         }
         var _loc4_:int = _loc7_ + param2.rangeX * param2.dir + param2.speedX * param2.lifecycle * param2.dir;
         var _loc8_:int = _loc6_ - param2.rangeZ;
         if(param2.rangeY > 0)
         {
            _loc3_ = param2.y - param2.rangeY;
            _loc5_ = int(param2.y);
         }
         else
         {
            _loc5_ = param2.y - param2.rangeY;
            _loc3_ = int(param2.y);
         }
         _loc3_ += param2.speedY * param2.lifecycle;
         if(param2.dir >= 0)
         {
            if(param1.x + param1.xRange / 2 >= _loc7_ && param1.x - param1.xRange / 2 < _loc4_ && param1.y - param1.yRange / 2 <= _loc5_ && param1.y + param1.yRange / 2 > _loc3_ && param1.h <= _loc6_ && param1.h > _loc8_)
            {
               return true;
            }
         }
         else if(param1.x - param1.xRange / 2 <= _loc7_ && param1.x + param1.xRange / 2 > _loc4_ && param1.y - param1.yRange / 2 <= _loc5_ && param1.y + param1.yRange / 2 > _loc3_ && param1.h <= _loc6_ && param1.h > _loc8_)
         {
            return true;
         }
         return false;
      }
      
      public static function testBulletCubeHit(param1:IRenderItem, param2:ShootData) : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(param2.rangeX == 0 || param2.rangeY == 0)
         {
            return false;
         }
         var _loc7_:int = int(param2.x);
         if(param2.hasHeight)
         {
            _loc6_ = int(param2.h);
         }
         else
         {
            _loc6_ = 0;
         }
         var _loc4_:int = _loc7_ + (param2.rangeX + 300) * param2.dir;
         var _loc8_:int = _loc6_ - param2.rangeZ;
         if(param2.rangeY > 0)
         {
            _loc3_ = param2.y - param2.rangeY;
            _loc5_ = int(param2.y);
         }
         else
         {
            _loc5_ = param2.y - param2.rangeY;
            _loc3_ = int(param2.y);
         }
         if(param2.dir >= 0)
         {
            if(param1.x >= _loc7_ && param1.x < _loc4_ || param1.y <= _loc5_ && param1.y > _loc3_)
            {
               return true;
            }
         }
         else if(param1.x <= _loc7_ && param1.x > _loc4_ || param1.y <= _loc5_ && param1.y > _loc3_)
         {
            return true;
         }
         return false;
      }
      
      public static function testBulletCubeHit2(param1:ShootData, param2:ShootData) : Boolean
      {
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = int(param1.x);
         var _loc7_:int = _loc4_ + param1.rangeX * param1.dir;
         if(param1.rangeY > 0)
         {
            _loc9_ = param1.y - param1.rangeY;
            _loc3_ = int(param1.y);
         }
         else
         {
            _loc3_ = param1.y - param1.rangeY;
            _loc9_ = int(param1.y);
         }
         var _loc6_:int = int(param2.x);
         var _loc10_:int = _loc6_ + param2.rangeX * param2.dir;
         if(param2.rangeY > 0)
         {
            _loc8_ = param2.y - param2.rangeY;
            _loc5_ = int(param2.y);
         }
         else
         {
            _loc5_ = param2.y - param2.rangeY;
            _loc8_ = int(param2.y);
         }
         var _loc12_:Boolean = false;
         var _loc11_:Boolean = false;
         if(param1.dir > 0 && param2.dir > 0)
         {
            if(_loc4_ < _loc6_)
            {
               _loc12_ = _loc7_ >= _loc6_;
            }
            else
            {
               _loc12_ = _loc10_ >= _loc4_;
            }
         }
         else if(param1.dir > 0 && param2.dir < 0)
         {
            if(_loc4_ < _loc6_)
            {
               _loc12_ = _loc4_ >= _loc10_;
            }
         }
         else if(param1.dir < 0 && param2.dir > 0)
         {
            if(_loc4_ >= _loc6_)
            {
               _loc12_ = _loc7_ <= _loc10_;
            }
         }
         else if(_loc4_ < _loc6_)
         {
            _loc12_ = _loc10_ <= _loc4_;
         }
         else
         {
            _loc12_ = _loc4_ >= _loc7_;
         }
         if(_loc3_ < _loc5_)
         {
            _loc11_ = _loc8_ <= _loc3_;
         }
         else
         {
            _loc11_ = _loc9_ <= _loc5_;
         }
         return _loc12_ && _loc11_;
      }
      
      public static function testSkillCircle(param1:IroleData, param2:IDisplayData, param3:SkillData) : Boolean
      {
         var _loc4_:int = (param1.x - param2.x + param3.rangeX) * (param1.x - param2.x + param3.rangeX);
         var _loc5_:int = (param1.y - param2.y + param3.rangeY) * (param1.y - param2.y + param3.rangeY);
         return _loc4_ + _loc5_ <= param3.rangeR * param3.rangeR;
      }
      
      public static function testSkillCube(param1:IroleData, param2:IDisplayData, param3:SkillData) : Boolean
      {
         var _loc8_:int = 0;
         var _loc11_:MonsterInfo = null;
         if(param2.xRange < 0 && param2.yRange < 0)
         {
            return false;
         }
         var _loc9_:int = param1.x + param3.x * param1.panelDir;
         var _loc6_:int = param1.y - param3.y;
         if(param1.h > 0)
         {
            _loc8_ = 0;
         }
         else
         {
            _loc8_ = param1.h - param3.z;
            if(_loc8_ > 0)
            {
               _loc8_ = 0;
            }
         }
         var _loc5_:int = _loc9_ + param3.rangeX * param1.panelDir;
         var _loc4_:int = _loc6_ - param3.rangeY;
         var _loc10_:int = _loc8_ - param3.rangeZ;
         if(param2.xRange < 0 || param2.yRange < 0)
         {
            return false;
         }
         var _loc7_:int = 0;
         if(param2 && param2 is MonsterData)
         {
            _loc11_ = DataMonsterControl.getInstance().getMonInfo((param2 as MonsterData).classID);
            if(_loc11_)
            {
               _loc7_ = int(_loc11_.hitHeight);
            }
         }
         if(param1.panelDir >= 0)
         {
            if(param2.x + param2.xRange / 2 >= _loc9_ && param2.x - param2.xRange / 2 < _loc5_ && param2.y - param2.yRange / 2 <= _loc6_ && param2.y + param2.yRange / 2 > _loc4_ && param2.h + _loc7_ <= _loc8_ && param2.h + _loc7_ > _loc10_)
            {
               return true;
            }
         }
         else if(param2.x - param2.xRange / 2 <= _loc9_ && param2.x + param2.xRange / 2 > _loc5_ && param2.y - param2.yRange / 2 <= _loc6_ && param2.y + param2.yRange / 2 > _loc4_ && param2.h + _loc7_ <= _loc8_ && param2.h + _loc7_ > _loc10_)
         {
            return true;
         }
         return false;
      }
      
      public static function getMoveSkillPoint(param1:SkillData) : Point
      {
         return new Point(500,250);
      }
   }
}

