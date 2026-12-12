package ui.godcatch
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.godcatch.GodCatchSend;
   import ui.godcatch.behavior.Circle;
   import ui.godcatch.behavior.Vector2D;
   import ui.godcatch.behavior.Vehicle;
   import ui.prompt.PromptControl;
   import uiComponent.ProgressBar.F_progressBar;
   
   public class GodItem extends Vehicle
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_iType:int;
      
      private var m_iShowTime:int;
      
      private var m_progress:F_progressBar;
      
      private var m_isShowProgress:Boolean;
      
      private var m_isAddProgress:Boolean;
      
      private var m_arrProgressSpeed:Array = [];
      
      private var m_iProgressSpeed:int;
      
      private var m_arrShowTime:int;
      
      private var m_isMouseDownOnMap:Boolean;
      
      private var _maxForce:Number = 0.5;
      
      private var _steeringForce:Vector2D = new Vector2D();
      
      private var _arrivalThreshold:Number = 100;
      
      private var _wanderAngle:Number = 0;
      
      private var _wanderDistance:Number = 10;
      
      private var _wanderRadius:Number = 5;
      
      private var _wanderRange:Number = 1;
      
      private var _pathIndex:int = 0;
      
      private var _pathThreshold:Number = 20;
      
      private var _avoidDistance:Number = 300;
      
      private var _avoidBuffer:Number = 20;
      
      private var _inSightDist:Number = 200;
      
      private var _tooCloseDist:Number = 60;
      
      public function GodItem()
      {
         super();
      }
      
      override protected function draw() : void
      {
         var _loc1_:MovieClip = null;
         if(m_mcItem == null)
         {
            m_mcItem = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Item") as MovieClip;
            this.addChild(m_mcItem);
            m_mcItem.stop();
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Progress") as MovieClip;
            m_progress = new F_progressBar(_loc1_);
            m_progress.maxValue = 1000;
            m_progress.nowValue = 0;
            m_progress.visible = false;
            _loc1_.mouseChildren = false;
            _loc1_.mouseEnabled = false;
         }
         this.addEventListener("mouseOver",onOver);
         this.addEventListener("rollOut",onOut);
         this.addEventListener("mouseUp",onUp);
         this.addEventListener("mouseDown",onDown);
         updateItem(m_iType,_maxSpeed,m_arrProgressSpeed,m_arrShowTime);
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         m_isShowProgress = false;
         isCheckCatchGod();
      }
      
      private function onDown(param1:MouseEvent) : void
      {
         m_isShowProgress = true;
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         if(m_isMouseDownOnMap)
         {
            m_isShowProgress = true;
         }
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         m_isShowProgress = false;
      }
      
      public function updateItem(param1:int, param2:int, param3:Array, param4:int) : void
      {
         m_iType = param1;
         this._maxSpeed = param2 / 2;
         m_isShowProgress = false;
         m_isAddProgress = true;
         m_arrProgressSpeed = param3;
         m_arrShowTime = param4;
         m_iProgressSpeed = int(m_arrProgressSpeed[0]);
         m_iShowTime = param4;
         this.x = 100 + 800 * Math.random();
         this.y = 50 + 400 * Math.random();
         this.position = new Vector2D(this.x,this.y);
         if(m_mcItem == null)
         {
            return;
         }
         m_mcItem.gotoAndStop(param1);
         updateProgress();
      }
      
      private function updateProgress() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:DisplayObject = null;
         if(m_progress)
         {
            _loc3_ = int(m_arrProgressSpeed[1]);
            _loc2_ = int(m_arrProgressSpeed[2]);
            _loc1_ = m_progress.getSelf();
            if(_loc1_.hasOwnProperty("fla_mcMark"))
            {
               _loc1_["fla_mcMark"].x = 13 + _loc3_ * 180 / 1000;
               _loc1_["fla_mcMark"].width = 0.167 * (_loc2_ - _loc3_);
            }
            m_progress.nowValue = 0;
         }
      }
      
      public function updatePosition(param1:int, param2:Boolean) : void
      {
         m_isMouseDownOnMap = param2;
         m_iShowTime -= param1;
         if(m_isShowProgress)
         {
            if(this.parent)
            {
               this.parent.addChildAt(this,this.parent.numChildren - 1);
            }
            isShowProgress(param1);
            return;
         }
         if(m_progress)
         {
            m_progress.visible = false;
         }
         this.wander();
         this.update();
      }
      
      private function isShowProgress(param1:int) : void
      {
         if(m_progress == null)
         {
            return;
         }
         m_progress.visible = m_isShowProgress;
         if(m_isShowProgress)
         {
            if(this.parent)
            {
               m_progress.x = this.x - m_progress.getSelf().width / 2;
               m_progress.y = this.y - 30;
               this.parent.addChild(m_progress.getSelf());
            }
            if(m_isAddProgress)
            {
               m_progress.nowValue += int(m_iProgressSpeed * param1 / 2);
            }
            else
            {
               m_progress.nowValue -= int(m_iProgressSpeed * param1 / 2);
            }
            if(m_progress.nowValue >= 1000)
            {
               m_isAddProgress = false;
            }
            else if(m_progress.nowValue <= 0)
            {
               m_isAddProgress = true;
            }
         }
         else
         {
            m_progress.nowValue = 0;
         }
      }
      
      public function isTimeOver() : Boolean
      {
         if(m_iShowTime <= 0)
         {
            return true;
         }
         return false;
      }
      
      public function removeItem() : void
      {
         if(m_progress)
         {
            if(m_progress.getSelf().parent)
            {
               m_progress.getSelf().parent.removeChild(m_progress.getSelf());
               this.dispatchEvent(new MouseEvent("mouseOut"));
            }
         }
      }
      
      private function isCheckCatchGod() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         if(m_iShowTime < 0)
         {
            return;
         }
         if(m_progress)
         {
            _loc2_ = int(m_progress.nowValue);
            _loc3_ = int(m_arrProgressSpeed[1]);
            _loc1_ = int(m_arrProgressSpeed[2]);
            PromptControl.getInstance().debugText("pro:" + _loc2_ + " _min:" + _loc3_ + " _max:" + _loc1_);
            if(_loc2_ >= _loc3_ && _loc2_ <= _loc1_)
            {
               PromptControl.getInstance().debugText("catch");
               GodCatchSend.requestCatchGod(m_iType);
               PromptControl.getInstance().autoDestroyTextAtMousePosition("+1");
               addCollectGod();
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("miss");
            }
         }
         m_iShowTime = -10;
      }
      
      public function isShowLigthning() : Boolean
      {
         return m_isShowProgress;
      }
      
      public function set maxForce(param1:Number) : void
      {
         _maxForce = param1;
      }
      
      public function get maxForce() : Number
      {
         return _maxForce;
      }
      
      public function set arriveThreshold(param1:Number) : void
      {
         _arrivalThreshold = param1;
      }
      
      public function get arriveThreshold() : Number
      {
         return _arrivalThreshold;
      }
      
      public function set wanderDistance(param1:Number) : void
      {
         _wanderDistance = param1;
      }
      
      public function get wanderDistance() : Number
      {
         return _wanderDistance;
      }
      
      public function set wanderRadius(param1:Number) : void
      {
         _wanderRadius = param1;
      }
      
      public function get wanderRadius() : Number
      {
         return _wanderRadius;
      }
      
      public function set wanderRange(param1:Number) : void
      {
         _wanderRange = param1;
      }
      
      public function get wanderRange() : Number
      {
         return _wanderRange;
      }
      
      public function set pathIndex(param1:int) : void
      {
         _pathIndex = param1;
      }
      
      public function get pathIndex() : int
      {
         return _pathIndex;
      }
      
      public function set pathThreshold(param1:Number) : void
      {
         _pathThreshold = param1;
      }
      
      public function get pathThreshold() : Number
      {
         return _pathThreshold;
      }
      
      public function set avoidDistance(param1:Number) : void
      {
         _avoidDistance = param1;
      }
      
      public function get avoidDistance() : Number
      {
         return _avoidDistance;
      }
      
      public function set avoidBuffer(param1:Number) : void
      {
         _avoidBuffer = param1;
      }
      
      public function get avoidBuffer() : Number
      {
         return _avoidBuffer;
      }
      
      public function set inSightDist(param1:Number) : void
      {
         _inSightDist = param1;
      }
      
      public function get inSightDist() : Number
      {
         return _inSightDist;
      }
      
      public function set tooCloseDist(param1:Number) : void
      {
         _tooCloseDist = param1;
      }
      
      public function get tooCloseDist() : Number
      {
         return _tooCloseDist;
      }
      
      override public function update() : void
      {
         _steeringForce.truncate(_maxForce);
         _steeringForce = _steeringForce.divide(_mass);
         _velocity = _velocity.add(_steeringForce);
         _steeringForce = new Vector2D();
         super.update();
      }
      
      public function seek(param1:Vector2D) : void
      {
         var _loc3_:Vector2D = param1.subtract(_position);
         _loc3_.normalize();
         _loc3_ = _loc3_.multiply(_maxSpeed);
         var _loc2_:Vector2D = _loc3_.subtract(_velocity);
         _steeringForce = _steeringForce.add(_loc2_);
      }
      
      public function flee(param1:Vector2D) : void
      {
         var _loc3_:Vector2D = param1.subtract(_position);
         _loc3_.normalize();
         _loc3_ = _loc3_.multiply(_maxSpeed);
         var _loc2_:Vector2D = _loc3_.subtract(_velocity);
         _steeringForce = _steeringForce.subtract(_loc2_);
      }
      
      public function arrive(param1:Vector2D) : void
      {
         var _loc4_:Vector2D = param1.subtract(_position);
         _loc4_.normalize();
         var _loc2_:Number = _position.dist(param1);
         if(_loc2_ > _arrivalThreshold)
         {
            _loc4_ = _loc4_.multiply(_maxSpeed);
         }
         else
         {
            _loc4_ = _loc4_.multiply(_maxSpeed * _loc2_ / _arrivalThreshold);
         }
         var _loc3_:Vector2D = _loc4_.subtract(_velocity);
         _steeringForce = _steeringForce.add(_loc3_);
      }
      
      public function pursue(param1:Vehicle) : void
      {
         var _loc3_:Number = position.dist(param1.position) / _maxSpeed;
         var _loc2_:Vector2D = param1.position.add(param1.velocity.multiply(_loc3_));
         seek(_loc2_);
      }
      
      public function evade(param1:Vehicle) : void
      {
         var _loc3_:Number = position.dist(param1.position) / _maxSpeed;
         var _loc2_:Vector2D = param1.position.subtract(param1.velocity.multiply(_loc3_));
         flee(_loc2_);
      }
      
      public function wander() : void
      {
         var _loc2_:Vector2D = velocity.clone().normalize().multiply(_wanderDistance);
         var _loc1_:Vector2D = new Vector2D(0);
         _loc1_.length = _wanderRadius;
         _loc1_.angle = _wanderAngle;
         _wanderAngle += Math.random() * _wanderRange - _wanderRange * 0.5;
         var _loc3_:Vector2D = _loc2_.add(_loc1_);
         _steeringForce = _steeringForce.add(_loc3_);
      }
      
      public function avoid(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc9_:Circle = null;
         var _loc3_:Vector2D = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc10_:Vector2D = null;
         var _loc8_:Vector2D = null;
         var _loc6_:Number = NaN;
         var _loc7_:Vector2D = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc9_ = param1[_loc4_] as Circle;
            _loc3_ = _velocity.clone().normalize();
            _loc5_ = _loc9_.position.subtract(_position);
            _loc2_ = _loc5_.dotProd(_loc3_);
            if(_loc2_ > 0)
            {
               _loc10_ = _loc3_.multiply(_avoidDistance);
               _loc8_ = _loc3_.multiply(_loc2_);
               _loc6_ = _loc8_.subtract(_loc5_).length;
               if(_loc6_ < _loc9_.radius + _avoidBuffer && _loc8_.length < _loc10_.length)
               {
                  _loc7_ = _loc3_.multiply(_maxSpeed);
                  _loc7_.angle = _loc7_.angle + _loc5_.sign(_velocity) * 3.141592653589793 / 2;
                  _loc7_ = _loc7_.multiply(1 - _loc8_.length / _loc10_.length);
                  _steeringForce = _steeringForce.add(_loc7_);
                  _velocity = _velocity.multiply(_loc8_.length / _loc10_.length);
               }
            }
            _loc4_++;
         }
      }
      
      public function followPath(param1:Array, param2:Boolean = false) : void
      {
         var _loc3_:Vector2D = param1[_pathIndex];
         if(_loc3_ == null)
         {
            return;
         }
         if(_position.dist(_loc3_) < _pathThreshold)
         {
            if(_pathIndex >= param1.length - 1)
            {
               if(param2)
               {
                  _pathIndex = 0;
               }
            }
            else
            {
               _pathIndex = _pathIndex + 1;
            }
         }
         if(_pathIndex >= param1.length - 1 && !param2)
         {
            arrive(_loc3_);
         }
         else
         {
            seek(_loc3_);
         }
      }
      
      public function flock(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc6_:Vehicle = null;
         var _loc3_:Vector2D = _velocity.clone();
         var _loc4_:Vector2D = new Vector2D();
         var _loc5_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc6_ = param1[_loc2_] as Vehicle;
            if(_loc6_ != this && inSight(_loc6_))
            {
               _loc3_ = _loc3_.add(_loc6_.velocity);
               _loc4_ = _loc4_.add(_loc6_.position);
               if(tooClose(_loc6_))
               {
                  flee(_loc6_.position);
               }
               _loc5_++;
            }
            _loc2_++;
         }
         if(_loc5_ > 0)
         {
            _loc3_ = _loc3_.divide(_loc5_);
            _loc4_ = _loc4_.divide(_loc5_);
            seek(_loc4_);
            _steeringForce.add(_loc3_.subtract(_velocity));
         }
      }
      
      public function inSight(param1:Vehicle) : Boolean
      {
         if(_position.dist(param1.position) > _inSightDist)
         {
            return false;
         }
         var _loc3_:Vector2D = _velocity.clone().normalize();
         var _loc4_:Vector2D = param1.position.subtract(_position);
         var _loc2_:Number = _loc4_.dotProd(_loc3_);
         if(_loc2_ < 0)
         {
            return false;
         }
         return true;
      }
      
      public function tooClose(param1:Vehicle) : Boolean
      {
         return _position.dist(param1.position) < _tooCloseDist;
      }
      
      private function addCollectGod() : void
      {
         var _loc1_:Array = GodCatchControl.instance.arrCollecteGod;
         for each(var _loc2_:Array in _loc1_)
         {
            if(_loc2_[0] == m_iType)
            {
               _loc2_[1] += 1;
            }
         }
      }
   }
}

