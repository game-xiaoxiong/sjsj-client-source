package debuge
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.display.Shape;
   
   public class DebugSkillAttactArea extends Shape
   {
      
      private static var g_instance:DebugSkillAttactArea;
      
      public function DebugSkillAttactArea()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : DebugSkillAttactArea
      {
         if(g_instance == null)
         {
            g_instance = new DebugSkillAttactArea();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         Global.g_SceneManager.addChildToScene(this,3);
      }
      
      public function drawBulletHitTest(param1:ShootData) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(staticCFG.isShowAttackArea == 0)
         {
            return;
         }
         if(staticCFG.isShowAttackArea == 1)
         {
            this.graphics.clear();
            return;
         }
         var _loc6_:int = int(param1.x);
         if(param1.hasHeight)
         {
            _loc5_ = int(param1.h);
         }
         else
         {
            _loc5_ = 0;
         }
         var _loc3_:int = _loc6_ + param1.rangeX * param1.dir;
         if(param1.rangeY > 0)
         {
            _loc4_ = int(param1.y);
            _loc2_ = _loc4_ - param1.rangeY;
         }
         else
         {
            _loc4_ = param1.y - param1.rangeY;
            _loc2_ = int(param1.y);
         }
         var _loc7_:int = _loc5_ - param1.rangeZ;
         graphics.lineStyle(1,16777215,0.5);
         graphics.beginFill(0);
         graphics.drawCircle(param1.x,param1.y,5);
         graphics.endFill();
         graphics.moveTo(_loc6_,_loc2_ + _loc5_);
         graphics.beginFill(65280,0.3);
         graphics.drawRect(_loc6_,_loc2_ + _loc5_,_loc3_ - _loc6_,_loc4_ - _loc2_);
         graphics.endFill();
         graphics.moveTo(_loc6_,_loc2_ + _loc7_);
         graphics.beginFill(16776960,0.5);
         graphics.drawRect(_loc6_,_loc2_ + _loc7_,_loc3_ - _loc6_,_loc4_ - _loc2_);
         graphics.endFill();
      }
      
      public function drawSkillHitTest(param1:SkillData, param2:IroleData) : void
      {
         var _loc6_:int = 0;
         if(staticCFG.isShowAttackArea == 0)
         {
            return;
         }
         if(staticCFG.isShowAttackArea == 1)
         {
            this.graphics.clear();
            return;
         }
         var _loc7_:int = param2.x + param1.x * param2.panelDir;
         var _loc5_:int = param2.y - param1.y;
         if(param2.h > 0)
         {
            _loc6_ = 0;
         }
         else
         {
            _loc6_ = param2.h - param1.z;
            if(_loc6_ > 0)
            {
               _loc6_ = 0;
            }
         }
         var _loc4_:int = _loc7_ + param1.rangeX * param2.panelDir;
         var _loc3_:int = _loc5_ - param1.rangeY;
         var _loc8_:int = _loc6_ - param1.rangeZ;
         if(param2.panelDir >= 0)
         {
         }
         graphics.clear();
         graphics.lineStyle(1,16777215,0.5);
         graphics.beginFill(0);
         graphics.drawCircle(param2.x,param2.y,5);
         graphics.endFill();
         graphics.moveTo(_loc7_,_loc5_);
         graphics.beginFill(16711680,0.3);
         graphics.drawRect(_loc7_,_loc5_ + _loc6_,_loc4_ - _loc7_,_loc3_ - _loc5_);
         graphics.endFill();
         graphics.moveTo(_loc7_,_loc5_ + _loc6_);
         graphics.beginFill(16776960,0.5);
         graphics.drawRect(_loc7_,_loc5_ + _loc8_,_loc4_ - _loc7_,_loc3_ - _loc5_);
         graphics.endFill();
      }
   }
}

