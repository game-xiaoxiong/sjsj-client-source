package func.kingdom.runItem.tween
{
   import animation.ITween;
   import cfg.staticCFG;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import func.kingdom.runItem.ui.RunItemUI;
   
   public class RunItemTween extends EventDispatcher implements ITween
   {
      
      public static const BEHAVIOR_RUN:int = 1;
      
      public static const BEHAVIOR_STAND:int = 2;
      
      public static const BEHAVIOR_NULL:int = -1;
      
      private const RAM_COUNT:int = 2;
      
      private const pointArr:Array = [[new Point(414,328),new Point(124,344),new Point(81,313)],[new Point(137,371),new Point(395,271),new Point(390,327)],[new Point(780,400),new Point(706,343),new Point(716,253),new Point(799,299)],[new Point(830,103),new Point(700,150),new Point(733,196),new Point(863,210)]];
      
      private const totalArea:int = 4;
      
      private const stopTime:int = 100;
      
      private const areaLeast:int = 3;
      
      private const areaMost:int = 8;
      
      private const speed:Number = 0.1;
      
      private var m_currentArea:int;
      
      private var m_currentPosition:int;
      
      private var m_content:MovieClip;
      
      private var m_isAppear:Boolean;
      
      private var m_stopTime:int;
      
      private var m_moveCount:int;
      
      private var m_mcBubble:MovieClip;
      
      private var m_mcItemStand:MovieClip;
      
      private var m_mcItemRun:MovieClip;
      
      private var m_showTalkTime:int;
      
      private var m_behavior:int = -1;
      
      public function RunItemTween(param1:RunItemUI)
      {
         super();
         this.m_content = param1.m_content;
         m_mcBubble = this.m_content["fla_bubble_mc"] as MovieClip;
         m_mcItemRun = this.m_content["fla_villagerRun_mc"] as MovieClip;
         m_mcItemStand = this.m_content["fla_villagerStand_mc"] as MovieClip;
         this.m_content.buttonMode = true;
         this.m_content.mouseChildren = false;
         this.m_content.addEventListener("mouseOver",onMouseOver);
         this.m_content.addEventListener("mouseOut",onMouseOut);
         m_mcBubble.visible = false;
         m_content.visible = false;
         m_mcItemRun.stop();
      }
      
      public function get behavior() : int
      {
         return m_behavior;
      }
      
      public function get currentArea() : int
      {
         return m_currentArea;
      }
      
      public function set currentArea(param1:int) : void
      {
         m_currentArea = param1;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_behavior == 2)
         {
            this.showTalk();
            return;
         }
         this.m_mcItemRun.filters = [new GlowFilter(16776960)];
         var _loc2_:int = Math.random() * 2;
         switch(_loc2_)
         {
            case 0:
               this.m_mcBubble.gotoAndPlay(1);
               break;
            case 1:
               this.m_mcBubble.gotoAndPlay(20);
               break;
            case 2:
               this.m_mcBubble.gotoAndPlay(40);
         }
         this.showTalk();
         this.stop();
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(m_behavior == 2)
         {
            return;
         }
         this.m_mcItemRun.filters = null;
         var _loc2_:int = Math.random() * 2;
         switch(_loc2_)
         {
            case 0:
               this.m_mcBubble.gotoAndPlay(1);
               break;
            case 1:
               this.m_mcBubble.gotoAndPlay(20);
               break;
            case 2:
               this.m_mcBubble.gotoAndPlay(40);
         }
         this.hideTalk();
         this.start();
      }
      
      private function start() : void
      {
         TweenControl.getInstance().addTween(this);
      }
      
      private function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function showTalk() : void
      {
         this.m_mcBubble.visible = true;
      }
      
      private function hideTalk() : void
      {
         this.m_mcBubble.visible = false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(staticCFG.currentFightArea != 0)
         {
            return;
         }
         if(m_showTalkTime >= 0)
         {
            m_showTalkTime -= param1;
            if(m_showTalkTime < 0)
            {
               _loc2_ = Math.random() * 2;
               switch(_loc2_)
               {
                  case 0:
                     this.m_mcBubble.gotoAndPlay(1);
                     break;
                  case 1:
                     this.m_mcBubble.gotoAndPlay(20);
                     break;
                  case 2:
                     this.m_mcBubble.gotoAndPlay(40);
               }
               this.showTalk();
               m_showTalkTime = -3000;
            }
         }
         else
         {
            m_showTalkTime += param1;
            if(m_showTalkTime >= 0)
            {
               this.hideTalk();
               m_showTalkTime = 5000;
            }
         }
         if(this.m_stopTime > 0)
         {
            if(this.m_stopTime > param1)
            {
               this.m_stopTime -= param1;
               param1 = 0;
               return;
            }
            m_mcItemRun.play();
            param1 -= this.m_stopTime;
            this.m_stopTime = 0;
            _loc3_ = this.m_currentPosition;
            this.m_currentPosition = Math.round(Math.random() * 2);
            if(_loc3_ == this.m_currentPosition)
            {
               this.m_currentPosition = (this.m_currentPosition + 1) % 3;
            }
         }
         if(param1 > 0)
         {
            this.moveToPosition(param1);
         }
      }
      
      private function moveToPosition(param1:int) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = this.pointArr[this.m_currentArea][this.m_currentPosition] as Point;
         var _loc5_:Point = new Point(this.m_content.x,this.m_content.y);
         var _loc7_:Point = _loc3_.subtract(_loc5_);
         if(_loc7_.x > 0)
         {
            this.m_mcItemRun.scaleX = 1;
         }
         else if(_loc7_.x < 0)
         {
            this.m_mcItemRun.scaleX = -1;
         }
         var _loc4_:Number = _loc7_.length;
         var _loc6_:Number = 0.1 * param1;
         if(_loc4_ > _loc6_)
         {
            _loc7_.normalize(_loc6_);
            _loc2_ = _loc5_.add(_loc7_);
            this.m_content.x = _loc3_.x;
            this.m_content.y = _loc3_.y;
         }
         else
         {
            _loc2_ = _loc3_;
            this.reachNewPoint();
            this.m_mcItemRun.stop();
         }
         this.m_content.x = _loc2_.x;
         this.m_content.y = _loc2_.y;
      }
      
      private function reachNewPoint() : void
      {
         this.m_moveCount -= 1;
         this.m_stopTime = 200 + Math.random() * 100;
         if(this.m_moveCount == 0)
         {
            this.m_moveCount = 3 + (8 - 3) * Math.random();
         }
      }
      
      public function destroy() : void
      {
         this.hide();
      }
      
      public function hide() : void
      {
         m_mcItemRun.stop();
         m_behavior = -1;
         this.m_content.visible = false;
         this.resetPosition();
         this.stop();
      }
      
      private function resetPosition() : void
      {
         this.m_stopTime = 200 + Math.random() * 100;
         this.m_moveCount = 3 + (8 - 3) * Math.random();
         this.m_currentPosition = Math.round(Math.random() * 2);
         var _loc1_:Point = this.pointArr[this.m_currentArea][this.m_currentPosition] as Point;
         this.m_content.x = _loc1_.x;
         this.m_content.y = _loc1_.y;
         if(m_behavior == 2)
         {
            this.m_content.x = 485;
            this.m_content.y = 242;
         }
      }
      
      public function appearRun() : void
      {
         if(m_behavior != 1)
         {
            this.m_content.visible = true;
            m_mcItemRun.visible = true;
            m_mcItemStand.visible = false;
            m_mcItemRun.play();
            this.resetPosition();
            this.start();
            m_behavior = 1;
         }
      }
      
      public function appearStand() : void
      {
         if(m_behavior != 2)
         {
            m_behavior = 2;
            this.m_content.visible = true;
            m_mcItemStand.visible = true;
            m_mcBubble.visible = true;
            m_mcBubble.gotoAndPlay(40);
            m_mcItemRun.stop();
            m_mcItemRun.visible = false;
            this.resetPosition();
            this.stop();
         }
      }
   }
}

