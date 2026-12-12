package ui.profile
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.CheckHallControl;
   import control.KeyControl;
   import control.ui.ChatControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TouchEvent;
   import flash.geom.Point;
   import flash.ui.Multitouch;
   import ui.story.StoryKeyButton;
   
   public class RockingBar extends Sprite
   {
      
      public var screenW:Number = 400;
      
      private var screenH:Number = 300;
      
      private var radius:Number = 0;
      
      private var angle:Number = 0;
      
      private var rad:Number = 0;
      
      private var bigCircle:Sprite = new Sprite();
      
      private var smallCircle:Sprite = new Sprite();
      
      public var sprite:Sprite = new Sprite();
      
      private var bigCircleX:Number = 0;
      
      private var bigCircleY:Number = 0;
      
      private var smallCircleX:Number = 0;
      
      private var smallCircleY:Number = 0;
      
      private var bigCircleR:Number = 0;
      
      private var smallCircleR:Number = 0;
      
      private var mColor:int = 0;
      
      private var mAlpha:Number = 0;
      
      private var mLineStyle:Number = 0;
      
      private var touchSupport:Boolean;
      
      private var keyCodeList:Array;
      
      private var m_content:MovieClip;
      
      private var m_mcCircle:MovieClip;
      
      private var m_btnMove:MovieClip;
      
      private var m_btn_Enter:SimpleButton;
      
      private var moveX:int;
      
      private var moveY:int;
      
      private var num:int = 0;
      
      private var m_pageKeyBtn:StoryKeyButton;
      
      private var m_actionKeyBtn:StoryKeyButton;
      
      private var isDrag:Boolean = false;
      
      public function RockingBar()
      {
         super();
         init();
         m_pageKeyBtn = new StoryKeyButton("J");
         m_pageKeyBtn.y = -35;
         m_actionKeyBtn = new StoryKeyButton("5");
         m_actionKeyBtn.y = -35;
         m_actionKeyBtn.x = 40;
         this.addChild(m_pageKeyBtn);
         this.addChild(m_actionKeyBtn);
         m_pageKeyBtn.mouseChildren = true;
         m_pageKeyBtn.mouseEnabled = true;
         m_actionKeyBtn.mouseChildren = true;
         m_actionKeyBtn.mouseEnabled = true;
         m_pageKeyBtn.addEventListener("click",pageKeyBtnClick);
         m_actionKeyBtn.addEventListener("click",actionKeyBtnClick);
      }
      
      private function pageKeyBtnClick(param1:MouseEvent) : void
      {
         KeyControl.doKeyDown(74);
      }
      
      private function actionKeyBtnClick(param1:MouseEvent) : void
      {
         KeyControl.doKeyDown(53);
      }
      
      public function showChatBtn(param1:Boolean = false) : void
      {
         if(this.m_btn_Enter)
         {
            this.m_btn_Enter.visible = param1;
         }
      }
      
      public function showBtn() : void
      {
         if(!GameData.g_isClassicMode)
         {
            m_pageKeyBtn.visible = staticCFG.isHideScene();
            m_actionKeyBtn.visible = GameData.me.personalityAction > 0;
            if(!staticCFG.isHideScene() && !staticCFG.isCommonArea())
            {
               m_actionKeyBtn.x = 5;
               m_actionKeyBtn.y = -106;
            }
            else
            {
               m_actionKeyBtn.y = -35;
               m_actionKeyBtn.x = 40;
            }
         }
         else
         {
            m_pageKeyBtn.visible = false;
            m_actionKeyBtn.visible = !staticCFG.isHideScene() && GameData.me.personalityAction > 0;
         }
      }
      
      public function setSmallCircleXY(param1:Number, param2:Number, param3:Number, param4:Number, param5:Boolean) : void
      {
         trace(param1);
         trace(param2);
         if(param5)
         {
            m_btnMove.x = smallCircleX = param3 * Math.cos(param4) + param1;
            m_btnMove.y = smallCircleY = param3 * Math.sin(param4) + param2;
         }
         else
         {
            m_btnMove.x = param1;
            m_btnMove.y = param2;
         }
         trace(m_btnMove.x);
         trace(m_btnMove.y);
      }
      
      public function getRad(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc8_:Number = param3 - param1;
         var _loc9_:Number = param4 - param2;
         var _loc7_:Number = Math.sqrt(Math.pow(_loc8_,2) + Math.pow(_loc9_,2));
         var _loc5_:Number = _loc8_ / _loc7_;
         var _loc6_:Number = Math.acos(_loc5_);
         if(param4 < param2)
         {
            _loc6_ = -_loc6_;
         }
         return _loc6_;
      }
      
      public function drawCircle(param1:Sprite, param2:Number, param3:Number, param4:Number, param5:int, param6:Number, param7:Number) : void
      {
         param1.graphics.lineStyle(param5,param6,param7);
         param1.graphics.beginFill(param5,param6);
         param1.graphics.drawCircle(param2,param3,param4);
         param1.graphics.endFill();
         this.addChild(param1);
         trace(param1.x,param1.y);
      }
      
      public function init() : void
      {
         Multitouch.inputMode = "touchPoint";
         keyCodeList = [KeyControl.gMoveUpCode,KeyControl.gMoveDownCode,KeyControl.gMoveLeftCode,KeyControl.gMoveRightCode];
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_RockingBar_MC") as MovieClip;
         this.addChild(m_content);
         m_mcCircle = m_content["fla_mcRock"];
         m_mcCircle.gotoAndStop(1);
         m_btnMove = m_content["fla_btnMove"];
         m_btnMove.gotoAndStop(1);
         bigCircleR = m_mcCircle.width / 2;
         smallCircleR = m_btnMove.width / 2;
         bigCircleX = m_mcCircle.width / 6.5;
         bigCircleY = m_mcCircle.height / 6.5;
         smallCircleX = m_mcCircle.width / 8;
         smallCircleY = m_mcCircle.height / 8;
         moveX = (m_mcCircle.width - m_btnMove.width) / 2;
         moveY = (m_mcCircle.height - m_btnMove.height) / 2;
         m_btn_Enter = m_content["fla_btnEnterKey"] as SimpleButton;
         m_btn_Enter.x = -50;
         m_btn_Enter.addEventListener("click",onEnterClick);
         m_btnMove.addEventListener("mouseOver",onMouseOverHandler);
         m_btnMove.addEventListener("mouseOut",onMouseOutHandler);
         m_btnMove.addEventListener("mouseDown",onMouseDownHandler);
         m_btnMove.addEventListener("mouseUp",onMouseUpHandler);
         Global.g_Stage.addEventListener("mouseUp",onMouseUpStageHandler);
         m_btnMove.addEventListener("enterFrame",onLoop);
      }
      
      private function onEnterClick(param1:MouseEvent) : void
      {
         ChatControl.getInstance().mobileEnter = true;
         ChatControl.getInstance().setInputFocus();
      }
      
      private function onMouseOverHandler(param1:MouseEvent) : void
      {
         this.m_btnMove.gotoAndStop(2);
      }
      
      private function onMouseOutHandler(param1:MouseEvent) : void
      {
         this.m_btnMove.gotoAndStop(1);
         if(isDrag)
         {
            smallCircle.stopDrag();
            m_btnMove.x = moveX;
            m_btnMove.y = moveY;
            this.isDrag = false;
            clearKeyState();
         }
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
      }
      
      private function onMouseDownHandler(param1:MouseEvent) : void
      {
         isDrag = true;
         this.m_btnMove.gotoAndStop(2);
         param1.currentTarget.startDrag(false);
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.currentTarget.stopDrag();
         this.m_btnMove.gotoAndStop(1);
         m_btnMove.x = moveX;
         m_btnMove.y = moveY;
         isDrag = false;
         clearKeyState();
      }
      
      private function onKeyDown(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            this.checkKeyUp(param1);
            KeyControl.doKeyDown(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      private function checkKeyUp(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < keyCodeList.length)
         {
            _loc2_ = true;
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               if(keyCodeList[_loc3_] == param1[_loc4_])
               {
                  _loc2_ = false;
               }
               _loc4_++;
            }
            if(_loc2_)
            {
               this.onKeyUp(keyCodeList[_loc3_]);
            }
            _loc3_++;
         }
      }
      
      private function onKeyUp(param1:int) : void
      {
         if(KeyControl.state[param1])
         {
            KeyControl.doKeyUp(param1);
         }
      }
      
      private function clearKeyState() : void
      {
         this.onKeyUp(KeyControl.gMoveLeftCode);
         this.onKeyUp(KeyControl.gMoveDownCode);
         this.onKeyUp(KeyControl.gMoveUpCode);
         this.onKeyUp(KeyControl.gMoveRightCode);
      }
      
      private function onMouseUpStageHandler(param1:MouseEvent) : void
      {
         if(isDrag)
         {
            this.m_btnMove.gotoAndStop(1);
            smallCircle.stopDrag();
            m_btnMove.x = moveX;
            m_btnMove.y = moveY;
            this.isDrag = false;
            clearKeyState();
         }
      }
      
      public function onLoop(param1:Event) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Boolean = false;
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc5_:int = 0;
         if(isDrag)
         {
            _loc4_ = m_btnMove.x;
            _loc6_ = m_btnMove.y;
            _loc7_ = false;
            if(Math.sqrt(Math.pow(bigCircleX - _loc4_,2) + Math.pow(bigCircleY - _loc6_,2)) <= bigCircleR)
            {
               _loc7_ = false;
               setSmallCircleXY(_loc4_,_loc6_,smallCircleR,getRad(bigCircleX,bigCircleY,_loc4_,_loc6_),_loc7_);
            }
            else
            {
               _loc7_ = true;
               setSmallCircleXY(bigCircleX,bigCircleY,bigCircleR,getRad(bigCircleX,bigCircleY,_loc4_,_loc6_),_loc7_);
            }
            _loc2_ = new Point(moveX,moveY);
            _loc3_ = new Point(m_btnMove.x,m_btnMove.y);
            _loc8_ = Math.atan2(_loc3_.y - _loc2_.y,_loc3_.x - _loc2_.x);
            _loc9_ = _loc8_ * (180 / 3.141592653589793);
            _loc5_ = Point.distance(_loc2_,_loc3_);
            trace("theta = " + _loc9_);
            if(_loc5_ >= 5)
            {
               if(_loc9_ >= -15 && _loc9_ <= 15)
               {
                  trace("右");
                  this.onKeyDown([KeyControl.gMoveRightCode]);
               }
               else if(_loc9_ > 15 && _loc9_ < 75)
               {
                  trace("右下");
                  this.onKeyDown([KeyControl.gMoveDownCode,KeyControl.gMoveRightCode]);
               }
               else if(_loc9_ >= 75 && _loc9_ < 105)
               {
                  trace("下");
                  this.onKeyDown([KeyControl.gMoveDownCode]);
               }
               else if(_loc9_ >= 105 && _loc9_ < 165)
               {
                  trace("左下");
                  this.onKeyDown([KeyControl.gMoveDownCode,KeyControl.gMoveLeftCode]);
               }
               else if(_loc9_ >= 165 && _loc9_ <= 180 || _loc9_ < -165)
               {
                  trace("左边");
                  this.onKeyDown([KeyControl.gMoveLeftCode]);
               }
               else if(_loc9_ > -75 && _loc9_ < -15)
               {
                  trace("右上");
                  this.onKeyDown([KeyControl.gMoveRightCode,KeyControl.gMoveUpCode]);
               }
               else if(_loc9_ > -105 && _loc9_ <= -75)
               {
                  this.onKeyDown([KeyControl.gMoveUpCode]);
               }
               else if(_loc9_ > -165 && _loc9_ <= -105)
               {
                  trace("左上");
                  this.onKeyDown([KeyControl.gMoveLeftCode,KeyControl.gMoveUpCode]);
               }
               CheckHallControl.getInstance().updateLastTime();
            }
            else
            {
               clearKeyState();
            }
         }
      }
   }
}

