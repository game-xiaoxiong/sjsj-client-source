package animation
{
   import cfg.staticCFG;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class RandomMovingMc extends AbsTween
   {
      
      private var pointArr:Array = [[new Point(0,0)]];
      
      private var stopTime:int = 500;
      
      private var areaLeast:int = 3;
      
      private var areaMost:int = 8;
      
      private var speed:Number = 0.1;
      
      private var m_currentArea:int;
      
      private var m_currentPosition:int;
      
      private var m_moveCount:int;
      
      private var m_isAppear:Boolean;
      
      private var m_curStopTime:int;
      
      protected var m_content:MovieClip;
      
      protected var m_mcPlayingItem:MovieClip;
      
      public function RandomMovingMc(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         this.m_mcPlayingItem = param1;
         this.init();
      }
      
      protected function init() : void
      {
         this.m_content.buttonMode = true;
         this.m_content.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.m_content.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.m_content.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function setPointArr(param1:Array) : void
      {
         this.pointArr = param1;
      }
      
      protected function setStopTime(param1:int) : void
      {
         this.stopTime = param1;
      }
      
      private function playItem() : void
      {
         if(Boolean(this.m_mcPlayingItem))
         {
            this.m_mcPlayingItem.play();
         }
      }
      
      private function stopItem() : void
      {
         if(Boolean(this.m_mcPlayingItem))
         {
            this.m_mcPlayingItem.stop();
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         this.stop();
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         this.start();
      }
      
      public function appear() : void
      {
         this.m_content.visible = true;
         this.playItem();
         this.resetPosition();
         this.start();
      }
      
      public function hide() : void
      {
         this.m_content.visible = false;
         this.stopItem();
         this.resetPosition();
         this.stop();
      }
      
      private function resetPosition() : void
      {
         this.m_curStopTime = 200 + Math.random() * this.stopTime;
         this.m_moveCount = this.areaLeast + (this.areaMost - this.areaLeast) * Math.random();
         this.m_currentArea = Math.random() * this.pointArr.length;
         this.m_currentPosition = int(Math.random() * (this.pointArr[this.m_currentArea] as Array).length);
         var _loc1_:Point = this.pointArr[this.m_currentArea][this.m_currentPosition] as Point;
         this.m_content.x = _loc1_.x;
         this.m_content.y = _loc1_.y;
      }
      
      private function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      private function start() : void
      {
         TweenControl.getInstance().addTween(this);
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(staticCFG.currentFightArea != staticCFG.NULL_MODE)
         {
            return;
         }
         if(this.m_curStopTime > 0)
         {
            if(this.m_curStopTime > param1)
            {
               this.m_curStopTime -= param1;
               param1 = 0;
               return;
            }
            this.playItem();
            param1 -= this.m_curStopTime;
            this.m_curStopTime = 0;
            _loc2_ = this.m_currentPosition;
            _loc3_ = int((this.pointArr[this.m_currentArea] as Array).length);
            this.m_currentPosition = int(Math.random() * _loc3_);
            if(_loc2_ == this.m_currentPosition)
            {
               this.m_currentPosition = (this.m_currentPosition + 1) % _loc3_;
            }
         }
         if(param1 > 0)
         {
            this.moveToPosition(param1);
         }
      }
      
      private function moveToPosition(param1:int) : void
      {
         var _loc7_:Point = null;
         var _loc2_:Point = this.pointArr[this.m_currentArea][this.m_currentPosition] as Point;
         var _loc3_:Point = new Point(this.m_content.x,this.m_content.y);
         var _loc4_:Point = _loc2_.subtract(_loc3_);
         if(_loc4_.x > 0)
         {
            if(Boolean(this.m_mcPlayingItem))
            {
               this.m_mcPlayingItem.scaleX = 1;
            }
         }
         else if(_loc4_.x < 0)
         {
            if(Boolean(this.m_mcPlayingItem))
            {
               this.m_mcPlayingItem.scaleX = -1;
            }
         }
         var _loc5_:Number = _loc4_.length;
         var _loc6_:Number = this.speed * param1;
         if(_loc5_ > _loc6_)
         {
            _loc4_.normalize(_loc6_);
            _loc7_ = _loc3_.add(_loc4_);
            this.m_content.x = _loc2_.x;
            this.m_content.y = _loc2_.y;
         }
         else
         {
            _loc7_ = _loc2_;
            this.reachNewPoint();
            this.stopItem();
         }
         this.m_content.x = _loc7_.x;
         this.m_content.y = _loc7_.y;
      }
      
      private function reachNewPoint() : void
      {
         this.m_moveCount -= 1;
         this.m_curStopTime = 200 + Math.random() * this.stopTime;
         if(this.m_moveCount == 0)
         {
            this.m_currentArea = Math.random() * this.pointArr.length;
            this.m_moveCount = this.areaLeast + (this.areaMost - this.areaLeast) * Math.random();
         }
      }
      
      override public function destroy() : void
      {
         this.hide();
      }
   }
}

