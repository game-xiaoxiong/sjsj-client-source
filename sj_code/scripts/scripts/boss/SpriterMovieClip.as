package boss
{
   import animation.ITween;
   import boss.animation.SpriterBitmap;
   import boss.animation.SpriterBone;
   import boss.spriter.Animation;
   import boss.spriter.Child;
   import boss.spriter.ChildReference;
   import boss.spriter.MainlineKey;
   import boss.spriter.TimelineKey;
   import control.TweenControl;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Matrix;
   import utils.ColorMatrix;
   import utils.ConnectLog;
   
   public class SpriterMovieClip extends Sprite implements ITween
   {
      
      private var m_drawMatrix:Matrix;
      
      private var m_bitmapArr:Array;
      
      private var m_boneArr:Array;
      
      private var m_animationList:Array;
      
      private var m_curAnimation:Animation;
      
      private var m_curMainlineKey:int;
      
      private var m_curTime:int;
      
      private var m_timeCount:Number;
      
      private var m_showSpeed:Number;
      
      private var m_defaultAnimation:int;
      
      private var m_showFilter:int;
      
      private const FILTER_TIME:int = 200;
      
      private var m_filterBitmapArr:Array = [];
      
      public function SpriterMovieClip()
      {
         super();
         this.m_drawMatrix = new Matrix();
      }
      
      public function reset(param1:SpriterSet, param2:int, param3:Array) : void
      {
         this.m_animationList = param1.entityList[param2];
         this.m_filterBitmapArr = param3;
         this.init();
         ConnectLog.getInstance().writeLog("大boss初始化成功");
      }
      
      private function init() : void
      {
         var _loc1_:String = null;
         var _loc2_:Animation = null;
         if(this.m_animationList == null)
         {
            return;
         }
         this.m_showSpeed = 1;
         this.m_bitmapArr = [];
         this.m_boneArr = [];
         for(_loc1_ in this.m_animationList)
         {
            _loc2_ = this.m_animationList[_loc1_];
            if(_loc2_.name == "idle")
            {
               this.m_defaultAnimation = int(_loc1_);
            }
         }
         this.changeAction(this.m_defaultAnimation);
      }
      
      public function play() : void
      {
         if(Boolean(this.m_curAnimation))
         {
            TweenControl.getInstance().addTween(this);
         }
      }
      
      public function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function changeAction(param1:int) : void
      {
         if(!this.m_animationList)
         {
            return;
         }
         if(this.m_animationList[param1] == null)
         {
            return;
         }
         this.m_curMainlineKey = 0;
         if(this.m_animationList[param1] == this.m_curAnimation)
         {
            this.refresh(0);
            return;
         }
         this.m_curAnimation = this.m_animationList[param1];
         this.m_timeCount = 0;
         this.refresh(0);
      }
      
      private function animationEndHandler() : void
      {
         this.m_curMainlineKey = 0;
         this.m_timeCount = 0;
         this.dispatchEvent(new Event("AnimationEnd"));
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:MainlineKey = null;
         if(this.m_curAnimation == null)
         {
            ConnectLog.getInstance().writeLog("m_curAnimation为空");
         }
         this.m_timeCount += param1 * this.m_showSpeed;
         this.m_curTime = int(this.m_timeCount);
         while(this.m_curMainlineKey + 1 < this.m_curAnimation.mainline.keys.length)
         {
            _loc2_ = this.m_curAnimation.mainline.keys[this.m_curMainlineKey + 1];
            if(_loc2_ == null)
            {
               ConnectLog.getInstance().writeLog("_nextManiline为空， index" + this.m_curMainlineKey);
            }
            if(this.m_curTime < _loc2_.time)
            {
               break;
            }
            ++this.m_curMainlineKey;
            if(false)
            {
               break;
            }
         }
         var _loc3_:MainlineKey = this.m_curAnimation.mainline.keys[this.m_curMainlineKey];
         if(this.m_curTime >= this.m_curAnimation.length)
         {
            this.m_curTime = this.m_curAnimation.length;
            this.calculatePositionAll(_loc3_);
            this.animationEndHandler();
         }
         else
         {
            this.calculatePositionAll(_loc3_);
         }
         this.refreshFilter(param1);
      }
      
      public function refreshFilter(param1:int) : void
      {
         var _loc2_:ColorMatrix = null;
         var _loc3_:Array = null;
         var _loc4_:SpriterBitmap = null;
         if(this.m_showFilter > 0)
         {
            _loc2_ = new ColorMatrix();
            _loc2_.adjustBrightness(100 * (this.m_showFilter / this.FILTER_TIME * 2 - 1) + 50);
            _loc3_ = [new ColorMatrixFilter(_loc2_)];
            if(this.m_filterBitmapArr.length > 0)
            {
               for each(_loc4_ in this.m_bitmapArr)
               {
                  if(this.m_filterBitmapArr.indexOf(_loc4_.resName) >= 0)
                  {
                     _loc4_.filters = _loc3_;
                  }
               }
            }
            else
            {
               this.filters = _loc3_;
            }
         }
         else if(this.m_filterBitmapArr.length > 0)
         {
            for each(_loc4_ in this.m_bitmapArr)
            {
               _loc4_.filters = [];
            }
         }
         else
         {
            this.filters = [];
         }
         this.m_showFilter -= param1;
      }
      
      public function showAttacked() : void
      {
         this.m_showFilter = this.FILTER_TIME;
      }
      
      private function calculatePositionAll(param1:MainlineKey) : void
      {
         this.calculatePosition(param1.bones,2);
         this.calculatePosition(param1.refs,1);
      }
      
      private function calculatePosition(param1:Vector.<ChildReference>, param2:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc5_:Function = null;
         var _loc7_:ChildReference = null;
         var _loc8_:TimelineKey = null;
         var _loc9_:TimelineKey = null;
         var _loc10_:Child = null;
         var _loc11_:Child = null;
         var _loc12_:Child = null;
         var _loc13_:DisplayObject = null;
         var _loc4_:int = int(param1.length);
         switch(param2)
         {
            case 2:
               _loc5_ = this.setBone;
               break;
            default:
               _loc5_ = this.setBitmap;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = param1[_loc6_];
            _loc8_ = this.getKey(_loc7_);
            _loc9_ = this.getNextKey(_loc7_);
            if(_loc9_.time == 0)
            {
               _loc3_ = this.calculatePercent(_loc8_.time,this.m_curTime,this.m_curAnimation.length);
            }
            else
            {
               _loc3_ = this.calculatePercent(_loc8_.time,this.m_curTime,_loc9_.time);
            }
            _loc10_ = _loc8_.child;
            _loc11_ = _loc9_.child;
            _loc12_ = new Child();
            _loc12_.alpha = this.getValueByPercent(_loc10_.alpha,_loc11_.alpha,_loc3_);
            _loc12_.radian = this.getValueByPercent(_loc10_.radian,_loc11_.radian,_loc3_);
            _loc12_.pixelPivotX = this.getValueByPercent(_loc10_.pixelPivotX,_loc11_.pixelPivotX,_loc3_);
            _loc12_.pixelPivotY = this.getValueByPercent(_loc10_.pixelPivotY,_loc11_.pixelPivotY,_loc3_);
            _loc12_.x = this.getValueByPercent(_loc10_.x,_loc11_.x,_loc3_);
            _loc12_.y = this.getValueByPercent(_loc10_.y,_loc11_.y,_loc3_);
            _loc12_.scaleX = this.getValueByPercent(_loc10_.scaleX,_loc11_.scaleX,_loc3_);
            _loc12_.scaleY = this.getValueByPercent(_loc10_.scaleY,_loc11_.scaleY,_loc3_);
            _loc12_.piece = _loc10_.piece;
            _loc13_ = _loc5_(_loc7_.id,_loc12_,_loc7_.parent);
            _loc6_++;
         }
      }
      
      private function setBitmap(param1:int, param2:Child, param3:int) : SpriterBitmap
      {
         var _loc4_:SpriterBitmap = null;
         var _loc6_:SpriterBone = null;
         if(Boolean(this.m_bitmapArr[param1]))
         {
            _loc4_ = this.m_bitmapArr[param1];
         }
         else
         {
            _loc4_ = new SpriterBitmap();
            this.m_bitmapArr[param1] = _loc4_;
         }
         _loc4_.alpha = param2.alpha;
         _loc4_.getBitmapData(param2.piece.name);
         if(param3 < 0)
         {
            this.addChild(_loc4_);
         }
         else
         {
            _loc6_ = this.m_boneArr[param3];
            if(Boolean(_loc6_))
            {
               this.addChild(_loc4_);
               param2 = this.calculateChildPosition(param2,_loc6_.child);
            }
         }
         var _loc5_:Matrix = this.getRotateMatrix(param2.radian,param2.pixelPivotX,param2.pixelPivotY,param2.scaleX,param2.scaleY,param2.x,param2.y);
         _loc4_.transform.matrix = _loc5_;
         return _loc4_;
      }
      
      private function setBone(param1:int, param2:Child, param3:int) : SpriterBone
      {
         var _loc4_:SpriterBone = null;
         var _loc6_:SpriterBone = null;
         if(Boolean(this.m_boneArr[param1]))
         {
            _loc4_ = this.m_boneArr[param1];
         }
         else
         {
            _loc4_ = new SpriterBone();
            this.m_boneArr[param1] = _loc4_;
         }
         var _loc5_:Matrix = this.getRotateMatrix(param2.radian,param2.pixelPivotX,param2.pixelPivotY,1,1,param2.x,param2.y);
         if(param3 < 0)
         {
            this.addChild(_loc4_);
            _loc4_.child = param2;
         }
         else
         {
            _loc6_ = this.m_boneArr[param3];
            this.addChild(_loc4_);
            _loc4_.child = this.calculateChildPosition(param2,_loc6_.child);
         }
         return _loc4_;
      }
      
      private function calculateChildPosition(param1:Child, param2:Child) : Child
      {
         var _loc3_:Child = new Child();
         _loc3_.alpha = param1.alpha * param2.alpha;
         _loc3_.radian = param1.radian + param2.radian;
         var _loc4_:Number = Math.cos(param2.radian);
         var _loc5_:Number = Math.sin(param2.radian);
         _loc3_.pixelPivotX = param1.pixelPivotX;
         _loc3_.pixelPivotY = param1.pixelPivotY;
         _loc3_.x = param2.x + param1.x * param2.scaleX * _loc4_ - param1.y * param2.scaleY * _loc5_;
         _loc3_.y = param2.y + param1.x * param2.scaleX * _loc5_ + param1.y * param2.scaleY * _loc4_;
         _loc3_.scaleX = param1.scaleX * param2.scaleX;
         _loc3_.scaleY = param1.scaleY * param2.scaleY;
         _loc3_.piece = param1.piece;
         return _loc3_;
      }
      
      private function traceChild(param1:Child) : void
      {
      }
      
      private function calculatePercent(param1:Number, param2:Number, param3:Number) : Number
      {
         if(param1 == param3)
         {
            return 1;
         }
         return (param3 - param2) / (param3 - param1);
      }
      
      private function getValueByPercent(param1:Number, param2:Number, param3:Number) : Number
      {
         return param1 * param3 + param2 * (1 - param3);
      }
      
      private function getRotateMatrix(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number) : Matrix
      {
         this.m_drawMatrix.identity();
         this.m_drawMatrix.translate(-param2,-param3);
         this.m_drawMatrix.scale(param4,param5);
         this.m_drawMatrix.rotate(-param1);
         this.m_drawMatrix.translate(param6,-param7);
         return this.m_drawMatrix;
      }
      
      private function getChildMatrix(param1:Child) : Matrix
      {
         this.m_drawMatrix.identity();
         this.m_drawMatrix.translate(-param1.pixelPivotX,-param1.pixelPivotY);
         this.m_drawMatrix.rotate(param1.radian);
         this.m_drawMatrix.scale(param1.scaleX,param1.scaleY);
         this.m_drawMatrix.translate(param1.x,param1.y);
         return this.m_drawMatrix;
      }
      
      private function getKey(param1:ChildReference) : TimelineKey
      {
         return this.m_curAnimation.timelineList[param1.timeline].keys[param1.key];
      }
      
      private function getNextKey(param1:ChildReference) : TimelineKey
      {
         var _loc2_:Vector.<TimelineKey> = this.m_curAnimation.timelineList[param1.timeline].keys;
         if(param1.key + 1 < _loc2_.length)
         {
            return _loc2_[param1.key + 1];
         }
         return _loc2_[0];
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function startShowPeriod(param1:int, param2:Number, param3:Number) : void
      {
         this.changeAction(param1);
         this.m_timeCount = param2;
         this.m_showSpeed = param3;
      }
      
      public function regetBitmapData() : void
      {
         var _loc1_:SpriterBitmap = null;
         for each(_loc1_ in this.m_bitmapArr)
         {
            _loc1_.regetBitmapData();
         }
      }
   }
}

