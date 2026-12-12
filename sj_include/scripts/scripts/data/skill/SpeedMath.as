package data.skill
{
   import cfg.constCFG;
   import data.RoleData;
   import data.ShootData;
   
   public class SpeedMath
   {
      
      public static const SpringModel:int = 1;
      
      public static const AxeModel:int = 2;
      
      public static const ParabolaModel:int = 3;
      
      public static const FollowModel:int = 4;
      
      public static const HungModel:int = 5;
      
      public static const CircleModel:int = 6;
      
      public static const StopBack:int = 7;
      
      public static const PositionModel:int = 8;
      
      public static const CachePosition:int = 9;
      
      public static const BackSender:int = 10;
      
      public static const FLYPOINT:int = 11;
      
      public static const NearObj:int = 12;
      
      public var physicalModel:int;
      
      public var kpm:Number;
      
      public var speedX:Number;
      
      public var speedY:Number;
      
      public var speed:Number;
      
      public var aX:Number;
      
      public var aY:Number;
      
      public var vH:Number;
      
      public var duration:Array;
      
      public var curTime:int;
      
      public var isGoBack:Boolean;
      
      private var m_dir:int = 1;
      
      private var m_deltaX:Number;
      
      private var m_deltaY:Number;
      
      public var m_toY:Number;
      
      public function SpeedMath()
      {
         super();
      }
      
      public static function getData(param1:ShootData, param2:RoleData) : SpeedMath
      {
         var _loc3_:SpeedMath = new SpeedMath();
         var _loc4_:Array = param1.duration;
         _loc3_.physicalModel = param1.trajectory;
         _loc3_.duration = _loc4_;
         _loc3_.speedX = param1.speedX;
         _loc3_.speedY = param1.speedY;
         _loc3_.m_toY = param2.y - param1.y;
         switch(_loc3_.physicalModel)
         {
            case SpringModel:
               _loc3_.kpm = 100000 / (_loc4_[0] / 3.14 * (_loc4_[0] / 3.14));
               break;
            case AxeModel:
               _loc3_.aX = _loc3_.speedX / _loc4_[0];
               _loc3_.aY = -_loc3_.speedY * 2 / _loc4_[0];
               if(_loc4_[1] == 0)
               {
                  _loc4_[1] = _loc4_[0] * 0.5;
               }
               break;
            case ParabolaModel:
               _loc3_.vH = _loc4_[0] / 10000 * constCFG.GRAVITY;
               break;
            case FollowModel:
            case NearObj:
               _loc3_.speed = Math.sqrt(Math.pow(_loc3_.speedX,2) + Math.pow(_loc3_.speedY,2));
               break;
            case HungModel:
               param1.speedX = 0;
               param1.speedY = 0;
               param1.speedZ = 0;
               break;
            case CircleModel:
               _loc3_.speed = Math.sqrt(Math.pow(_loc3_.speedX,2) + Math.pow(_loc3_.speedY,2));
               break;
            case StopBack:
               if(Number(_loc4_[0]) != 0)
               {
                  _loc3_.aX = _loc3_.speedX / _loc4_[0];
                  _loc3_.aY = _loc3_.speedY / _loc4_[0];
               }
               if(Number(_loc4_[2]) != 0)
               {
                  _loc3_.kpm = 100000 / (_loc4_[2] * 2 / 3.14 * (_loc4_[2] * 2 / 3.14));
               }
         }
         return _loc3_;
      }
      
      public function updateSpeed(param1:int, param2:ShootData, param3:RoleData) : void
      {
         switch(this.physicalModel)
         {
            case SpringModel:
               this.updateSpeedAsSpringModel(param1,param2,param3);
               break;
            case AxeModel:
               this.updateSpeedAsAxe(param1,param2,param3);
               break;
            case ParabolaModel:
               this.updateSpeedAsParabola(param1,param2,param3);
               break;
            case FollowModel:
            case NearObj:
               this.updateSpeedAsFollower(param1,param2,param3);
               break;
            case HungModel:
               this.updateSpeedAsHung(param1,param2,param3);
               break;
            case CircleModel:
               this.updateSpeedAsCircle(param1,param2,param3);
               break;
            case StopBack:
               this.updateSpeedAsStopBack(param1,param2,param3);
         }
      }
      
      public function updateSpeedAsSpringModel(param1:int, param2:ShootData, param3:RoleData) : void
      {
         if(!param3 || !param2)
         {
            return;
         }
         this.aX = (param3.x - param2.x) * this.kpm / 100000 * param2.dir;
         this.aY = (param3.y - param2.y) * this.kpm / 100000;
         param2.speedX += this.aX * param1;
         param2.speedY += this.aY * param1;
      }
      
      public function updateSpeedAsAxe(param1:int, param2:ShootData, param3:RoleData) : void
      {
         this.curTime += param1;
         this.speedX += this.aX * param1 * this.m_dir;
         this.speedY += this.aY * param1 * this.m_dir;
         if(this.curTime < this.duration[0])
         {
            this.m_dir = 1;
            param2.speedX = this.speedX;
            param2.speedY = this.speedY;
         }
         else if(this.curTime < this.duration[0] + this.duration[1])
         {
            this.m_dir = -1;
            param2.speedX = -this.speedX;
            param2.speedY = this.speedY;
         }
         else
         {
            this.isGoBack = true;
            this.m_dir = 0;
            this.m_deltaX = param3.x + param2.placeX - param2.x;
            this.m_deltaY = param3.y + param2.placeY - param2.y - this.m_toY;
            this.speed = Math.sqrt(this.speedX * this.speedX + this.speedY * this.speedY);
            param2.speedX = this.speed * this.m_deltaX / (Math.abs(this.m_deltaX) + Math.abs(this.m_deltaY)) * param2.dir;
            param2.speedY = this.speed * this.m_deltaY / (Math.abs(this.m_deltaX) + Math.abs(this.m_deltaY));
         }
      }
      
      public function updateSpeedAsParabola(param1:int, param2:ShootData, param3:RoleData) : void
      {
         param2.speedZ = this.vH - constCFG.GRAVITY * this.curTime / 10000;
         this.curTime += param1;
      }
      
      public function updateSpeedAsFollower(param1:int, param2:ShootData, param3:RoleData) : void
      {
         if(Boolean(param3.buffContainer) && Boolean(param3.buffContainer.hasHideBuff))
         {
            return;
         }
         if(param2.rangeX / 2 + param2.dir * (param3.x - param2.x) < 0)
         {
            param2.x += param2.dir * param2.rangeX;
            param2.dir = -param2.dir;
         }
         this.m_deltaX = param3.x - param2.rangeX / 2 * param2.dir - param2.x;
         this.m_deltaY = param3.y + param2.rangeY / 2 - param2.y;
         var _loc4_:Number = Math.sqrt(this.m_deltaX * this.m_deltaX + this.m_deltaY * this.m_deltaY);
         var _loc5_:int = this.m_deltaY > 0 ? 1 : -1;
         if(_loc4_ > this.speed * param1)
         {
            param2.speedX = this.speed * this.m_deltaX / _loc4_ * param2.dir;
            param2.speedY = this.speed * this.m_deltaY / _loc4_;
         }
         else
         {
            param2.speedX = 0;
            param2.speedY = 0;
         }
      }
      
      public function updateSpeedAsHung(param1:int, param2:ShootData, param3:RoleData) : void
      {
         this.curTime += param1;
         param2.dir = param3.panelDir;
         param2.x = param3.x + this.duration[1] * Math.sin(Math.PI * 2 * (this.curTime / this.duration[0] + this.duration[4])) - param2.rangeX / 2 * param2.dir;
         param2.y = param3.y - this.duration[2] * Math.sin(Math.PI * 2 * (this.curTime / this.duration[0] + this.duration[5])) + param2.rangeY / 2;
         if(this.duration[7] == 1)
         {
            param2.h = param3.h + this.duration[3] * Math.sin(Math.PI * 2 * (this.curTime / this.duration[0] + this.duration[6]));
         }
      }
      
      public function updateSpeedAsCircle(param1:int, param2:ShootData, param3:RoleData) : void
      {
      }
      
      public function updateSpeedAsStopBack(param1:int, param2:ShootData, param3:RoleData) : void
      {
         this.curTime += param1;
         if(this.curTime <= this.duration[0])
         {
            this.m_dir = 1;
            this.speedX -= this.aX * param1 * this.m_dir;
            this.speedY -= this.aY * param1 * this.m_dir;
            param2.speedX = this.speedX;
            param2.speedY = this.speedY;
         }
         else if(this.curTime <= this.duration[0] + this.duration[1])
         {
            this.m_dir = 1;
            this.speedX = 0;
            this.speedY = 0;
            param2.speedX = this.speedX;
            param2.speedY = this.speedY;
         }
         else if(this.curTime <= this.duration[0] + this.duration[1] + this.duration[2])
         {
            if(!param3 || !param2)
            {
               return;
            }
            this.aX = (param3.x - param2.x) * this.kpm / 100000 * param2.dir;
            this.aY = (param3.y - param2.y) * this.kpm / 100000;
            param2.speedX += this.aX * param1;
            param2.speedY += this.aY * param1;
         }
         else
         {
            param2.speedX = 0;
            param2.speedY = 0;
            param2.x = param3.x;
            param2.y = param3.y;
         }
      }
      
      public function updateSpeedNearObj(param1:int, param2:ShootData, param3:RoleData) : void
      {
         if(Boolean(param3.buffContainer) && Boolean(param3.buffContainer.hasHideBuff))
         {
            return;
         }
         if(param2.rangeX / 2 + param2.dir * (param3.x - param2.x) < 0)
         {
            param2.x += param2.dir * param2.rangeX;
            param2.dir = -param2.dir;
         }
         this.m_deltaX = param3.x - param2.rangeX / 2 * param2.dir - param2.x;
         this.m_deltaY = param3.y + param2.rangeY / 2 - param2.y;
         var _loc4_:Number = Math.sqrt(this.m_deltaX * this.m_deltaX + this.m_deltaY * this.m_deltaY);
         var _loc5_:int = this.m_deltaY > 0 ? 1 : -1;
         if(_loc4_ > this.speed * param1)
         {
            param2.speedX = this.speed * this.m_deltaX / _loc4_ * param2.dir;
            param2.speedY = this.speed * this.m_deltaY / _loc4_;
         }
         else
         {
            param2.speedX = 0;
            param2.speedY = 0;
         }
      }
   }
}

