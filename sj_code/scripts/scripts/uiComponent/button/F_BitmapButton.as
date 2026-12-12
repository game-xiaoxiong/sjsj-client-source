package uiComponent.button
{
   import control.load.ResetBitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import utils.ColorTool;
   
   public class F_BitmapButton extends Sprite
   {
      
      private var m_bitmap:ResetBitmap;
      
      private var m_clickCallback:Function;
      
      private var m_defaultFilters:Array = [ColorTool.YELLOW_GLOWFILTER];
      
      private var m_registerPoint:Point;
      
      public function F_BitmapButton()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.m_bitmap = new ResetBitmap();
         this.m_bitmap.addEventListener("IconComplete",this.onComplete);
         this.addChild(this.m_bitmap);
         this.buttonMode = true;
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.mouseEnabled = false;
      }
      
      private function onComplete(param1:Event) : void
      {
         this.initRegisterPos();
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.filters = this.m_defaultFilters;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.filters = [];
         ColorTool.changeBrightness(this,0);
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         ColorTool.changeBrightness(this,-0.3);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         ColorTool.changeBrightness(this,0);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(this.m_clickCallback != null)
         {
            this.m_clickCallback();
         }
      }
      
      public function getBitmapData(param1:String) : void
      {
         if(Boolean(param1) && param1.length > 0)
         {
            this.m_bitmap.getBitmapDataByStr(param1);
         }
         else
         {
            this.m_bitmap.bitmapData = null;
         }
      }
      
      public function set clickCallback(param1:Function) : void
      {
         this.m_clickCallback = param1;
         if(this.m_clickCallback != null)
         {
            this.mouseEnabled = true;
         }
         else
         {
            this.mouseEnabled = false;
         }
      }
      
      public function set mouseOnFilters(param1:Array) : void
      {
         this.m_defaultFilters = param1;
      }
      
      public function setRegisterPosition(param1:Number = 0, param2:Number = 0) : void
      {
         this.m_registerPoint = new Point(param1,param2);
         this.initRegisterPos();
      }
      
      private function initRegisterPos() : void
      {
         if(Boolean(this.m_registerPoint) && Boolean(this.m_bitmap.bitmapData))
         {
            this.m_bitmap.x = -this.m_bitmap.bitmapData.width * this.m_registerPoint.x;
            this.m_bitmap.y = -this.m_bitmap.bitmapData.height * this.m_registerPoint.y;
         }
      }
      
      public function get bitmap() : ResetBitmap
      {
         return this.m_bitmap;
      }
   }
}

