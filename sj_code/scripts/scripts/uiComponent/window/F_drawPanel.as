package uiComponent.window
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class F_drawPanel extends Sprite
   {
      
      public static const DRAW_CIRCLE:int = 0;
      
      public static const DRAW_RECTANGLE:int = 1;
      
      private var m_showImg:Bitmap;
      
      private var m_maskImg:Bitmap;
      
      private var m_showSprite:Sprite;
      
      private var m_checkTimer:Timer;
      
      private var m_checkData:BitmapData;
      
      private var m_checkArea:Vector.<Rectangle>;
      
      private var m_drawShape:Shape;
      
      private var m_error:Number;
      
      private var m_isStart:Boolean;
      
      private var m_isMouseDown:Boolean;
      
      private var m_mouseX:int;
      
      private var m_mouseY:int;
      
      private var m_drawType:int;
      
      private var m_radius:Number;
      
      private var m_width:Number;
      
      private var m_height:Number;
      
      private var m_deltaX1:Number;
      
      private var m_deltaY1:Number;
      
      private var m_deltaX2:Number;
      
      private var m_deltaY2:Number;
      
      private var m_lineWidth:Number;
      
      public function F_drawPanel(param1:BitmapData)
      {
         super();
         this.m_showImg = new Bitmap(param1);
         this.init();
      }
      
      public function pushCheckArea(param1:Rectangle) : void
      {
         if(!this.m_checkArea)
         {
            this.m_checkArea = new Vector.<Rectangle>();
         }
         this.m_checkArea.push(param1);
      }
      
      public function set error(param1:Number) : void
      {
         this.m_error = param1;
      }
      
      public function get isStart() : Boolean
      {
         return this.m_isStart;
      }
      
      public function set drawType(param1:int) : void
      {
         this.m_drawType = param1;
      }
      
      public function set radius(param1:Number) : void
      {
         this.m_radius = param1;
         this.m_lineWidth = param1 * 2;
      }
      
      public function set drawWidth(param1:Number) : void
      {
         this.m_width = param1;
      }
      
      public function set drawHeight(param1:Number) : void
      {
         this.m_height = param1;
      }
      
      public function set radian(param1:Number) : void
      {
         var _loc2_:Number = Math.sin(-param1);
         var _loc3_:Number = Math.cos(-param1);
         this.m_deltaX1 = (this.m_width * _loc3_ + this.m_height * _loc2_) / 2;
         this.m_deltaY1 = (this.m_width * _loc2_ - this.m_height * _loc3_) / 2;
         this.m_deltaX2 = (this.m_width * _loc3_ - this.m_height * _loc2_) / 2;
         this.m_deltaY2 = (this.m_width * _loc2_ + this.m_height * _loc3_) / 2;
      }
      
      private function init() : void
      {
         this.m_maskImg = new Bitmap();
         this.m_checkData = new BitmapData(this.m_showImg.width,this.m_showImg.height,false,4278190080);
         this.m_drawShape = new Shape();
         this.m_showSprite = new Sprite();
         this.m_showSprite.addChild(this.m_showImg);
         this.m_showSprite.addChild(this.m_maskImg);
         this.m_showSprite.filters = [new GlowFilter(0,1,4,4,4)];
         this.m_showSprite.blendMode = BlendMode.LAYER;
         this.m_maskImg.blendMode = BlendMode.ERASE;
         this.addChild(this.m_showSprite);
         this.m_radius = 40;
         this.m_width = 80;
         this.m_height = 40;
         this.radian = 0;
         this.m_error = 0.0005;
      }
      
      private function addListener() : void
      {
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function removeListener() : void
      {
         this.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_isMouseDown = false;
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         if(this.m_isMouseDown)
         {
            this.drawLine(param1.localX,param1.localY);
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         this.m_isMouseDown = true;
         this.drawPoint(param1.localX,param1.localY);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         this.m_isMouseDown = false;
         this.drawPoint(param1.localX,param1.localY);
      }
      
      private function drawCircle(param1:Number, param2:Number) : void
      {
         this.m_drawShape.graphics.lineStyle(0,0,0);
         this.m_drawShape.graphics.beginFill(0);
         this.m_drawShape.graphics.drawCircle(param1,param2,this.m_radius);
         this.m_drawShape.graphics.endFill();
      }
      
      private function drawRect(param1:Number, param2:Number) : void
      {
         this.m_drawShape.graphics.lineStyle(0,0,0);
         this.m_drawShape.graphics.beginFill(0);
         this.m_drawShape.graphics.moveTo(param1 + this.m_deltaX1,param2 + this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(param1 + this.m_deltaX2,param2 + this.m_deltaY2);
         this.m_drawShape.graphics.lineTo(param1 - this.m_deltaX1,param2 - this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(param1 - this.m_deltaX2,param2 - this.m_deltaY2);
         this.m_drawShape.graphics.lineTo(param1 + this.m_deltaX1,param2 + this.m_deltaY1);
         this.m_drawShape.graphics.endFill();
      }
      
      private function drawPoint(param1:Number, param2:Number) : void
      {
         switch(this.m_drawType)
         {
            case DRAW_CIRCLE:
               this.drawCircle(param1,param2);
               break;
            case DRAW_RECTANGLE:
               this.drawRect(param1,param2);
               break;
            default:
               return;
         }
         this.m_mouseX = param1;
         this.m_mouseY = param2;
         this.getMaskShape();
      }
      
      private function drawLine(param1:Number, param2:Number) : void
      {
         switch(this.m_drawType)
         {
            case DRAW_CIRCLE:
               this.drawCircleLine(param1,param2);
               break;
            case DRAW_RECTANGLE:
               this.drawRectLine(param1,param2);
         }
         this.m_mouseX = param1;
         this.m_mouseY = param2;
         this.getMaskShape();
      }
      
      private function drawRectLine(param1:Number, param2:Number) : void
      {
         this.m_drawShape.graphics.lineStyle(0,0,0);
         this.m_drawShape.graphics.beginFill(0);
         this.m_drawShape.graphics.moveTo(this.m_mouseX + this.m_deltaX1,this.m_mouseY + this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(this.m_mouseX + this.m_deltaX2,this.m_mouseY + this.m_deltaY2);
         this.m_drawShape.graphics.lineTo(this.m_mouseX - this.m_deltaX1,this.m_mouseY - this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(param1 - this.m_deltaX1,param2 - this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(param1 - this.m_deltaX2,param2 - this.m_deltaY2);
         this.m_drawShape.graphics.lineTo(param1 + this.m_deltaX1,param2 + this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(this.m_mouseX + this.m_deltaX1,this.m_mouseY + this.m_deltaY1);
         this.m_drawShape.graphics.endFill();
         this.m_drawShape.graphics.beginFill(0);
         this.m_drawShape.graphics.moveTo(this.m_mouseX + this.m_deltaX1,this.m_mouseY + this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(this.m_mouseX - this.m_deltaX2,this.m_mouseY - this.m_deltaY2);
         this.m_drawShape.graphics.lineTo(this.m_mouseX - this.m_deltaX1,this.m_mouseY - this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(param1 - this.m_deltaX1,param2 - this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(param1 + this.m_deltaX2,param2 + this.m_deltaY2);
         this.m_drawShape.graphics.lineTo(param1 + this.m_deltaX1,param2 + this.m_deltaY1);
         this.m_drawShape.graphics.lineTo(this.m_mouseX + this.m_deltaX1,this.m_mouseY + this.m_deltaY1);
         this.m_drawShape.graphics.endFill();
      }
      
      private function drawCircleLine(param1:Number, param2:Number) : void
      {
         this.m_lineWidth = this.m_radius * 2;
         this.m_drawShape.graphics.lineStyle(this.m_lineWidth,0,1);
         this.m_drawShape.graphics.moveTo(this.m_mouseX,this.m_mouseY);
         this.m_drawShape.graphics.lineTo(param1,param2);
      }
      
      private function getMaskShape() : void
      {
         this.m_maskImg.bitmapData.draw(this.m_drawShape);
         this.m_drawShape.graphics.clear();
      }
      
      private function onTimerCheck(param1:TimerEvent) : void
      {
         var _obj:Object;
         var checkArea:Function;
         var _compareBitmapData:BitmapData = null;
         var _area:Rectangle = null;
         var evt:TimerEvent = param1;
         if(this.m_isMouseDown)
         {
            return;
         }
         _obj = this.m_checkData.compare(this.m_maskImg.bitmapData);
         if(_obj == 0)
         {
            this.drawComplete();
         }
         else if(_obj is BitmapData)
         {
            checkArea = function(param1:Rectangle):Boolean
            {
               var _loc5_:uint = 0;
               var _loc2_:int = 0;
               var _loc3_:int = m_error * param1.width * param1.height;
               var _loc4_:Vector.<uint> = _compareBitmapData.getVector(param1);
               for each(_loc5_ in _loc4_)
               {
                  if(_loc5_ != 0)
                  {
                     _loc2_++;
                     if(_loc2_ > _loc3_)
                     {
                        return false;
                     }
                  }
               }
               return true;
            };
            _compareBitmapData = _obj as BitmapData;
            if(Boolean(this.m_checkArea))
            {
               for each(_area in this.m_checkArea)
               {
                  if(!checkArea(_area))
                  {
                     return;
                  }
               }
            }
            else if(Boolean(checkArea(new Rectangle(0,0,_compareBitmapData.width,_compareBitmapData.height))))
            {
               return;
            }
            this.drawComplete();
         }
      }
      
      private function drawComplete() : void
      {
         this.m_isStart = false;
         this.m_isMouseDown = false;
         this.removeTimer();
         this.removeListener();
         this.dispatchEvent(new Event("COMPLETE"));
      }
      
      public function startTimer() : void
      {
         if(this.m_isStart && !this.m_checkTimer)
         {
            this.m_checkTimer = new Timer(500);
            this.m_checkTimer.addEventListener(TimerEvent.TIMER,this.onTimerCheck);
            this.m_checkTimer.start();
         }
      }
      
      public function removeTimer() : void
      {
         if(Boolean(this.m_checkTimer))
         {
            this.m_checkTimer.stop();
            this.m_checkTimer.removeEventListener(TimerEvent.TIMER,this.onTimerCheck);
            this.m_checkTimer = null;
         }
      }
      
      public function start() : void
      {
         if(!this.m_isStart)
         {
            this.m_maskImg.bitmapData = new BitmapData(this.m_showImg.width,this.m_showImg.height,true,16777215);
            this.m_isStart = true;
            this.addListener();
            this.startTimer();
         }
      }
   }
}

