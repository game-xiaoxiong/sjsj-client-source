package wx.component
{
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import signal.SignalManager;
   import signal.SignalMsg;
   import ui.skin.scrollBar.SlideBlackButtonSkin;
   import ui.skin.scrollBar.SliderSkin;
   import wx.core.UIComponent;
   import wx.events.ScrollEvent;
   
   public class Slider extends UIComponent
   {
      
      public static const HORIZONTAL:String = "horizontal";
      
      public static const VERTICAL:String = "vertical";
      
      protected var scrollSlide:GraphicButton;
      
      protected var slideBlackBtn:GraphicButton;
      
      private var scrollArea:Rectangle = new Rectangle();
      
      private var isDrag:Boolean = false;
      
      private var blockWidth:int = 11;
      
      private var blockHeight:int = 30;
      
      public var pageSize:int = 20;
      
      private var _minimum:Number = 0;
      
      private var _maximum:Number = 100;
      
      private var _direction:String = "horizontal";
      
      private var _value:Number;
      
      public function Slider()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.scrollSlide = new GraphicButton();
         this.scrollSlide.skin = SliderSkin;
         this.scrollSlide.addEventListener(MouseEvent.CLICK,this.slider_clickHandler);
         addChild(this.scrollSlide);
         this.slideBlackBtn = new GraphicButton();
         this.slideBlackBtn.skin = SlideBlackButtonSkin;
         this.slideBlackBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.mouse_downHandler);
         this.slideBlackBtn.setActualSize(10,10);
         addChild(this.slideBlackBtn);
      }
      
      override protected function measure() : void
      {
         measuredHeight = this.scrollSlide.height;
         measuredWidth = this.scrollSlide.width;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.scrollSlide.setActualSize(param1,param2);
         if(this.direction == HORIZONTAL)
         {
            this.scrollArea.setEmpty();
            this.scrollArea.x = 0;
            this.scrollArea.y = 0;
            this.scrollArea.width = param1 - this.slideBlackBtn.width;
            this.scrollArea.height = 0;
            this.slideBlackBtn.x = (this.value - this.minimum) * (width - this.blockWidth) / (this.maximum - this.minimum);
         }
         else
         {
            this.slideBlackBtn.move(0,0);
            this.slideBlackBtn.setActualSize(this.slideBlackBtn.width,this.blockHeight);
            this.scrollArea.setEmpty();
            this.scrollArea.x = 0;
            this.scrollArea.y = 0;
            this.scrollArea.width = 0;
            this.scrollArea.height = param2 - this.slideBlackBtn.height;
            this.slideBlackBtn.y = (this.value - this.minimum) * (height - this.blockHeight) / (this.maximum - this.minimum);
         }
      }
      
      public function get minimum() : Number
      {
         return this._minimum;
      }
      
      public function set minimum(param1:Number) : void
      {
         this._minimum = param1;
      }
      
      public function get maximum() : Number
      {
         return this._maximum;
      }
      
      public function set maximum(param1:Number) : void
      {
         this._maximum = param1;
      }
      
      public function get direction() : String
      {
         return this._direction;
      }
      
      public function set direction(param1:String) : void
      {
         this._direction = param1;
      }
      
      public function get value() : Number
      {
         return this._value;
      }
      
      public function set value(param1:Number) : void
      {
         if(param1 < this.minimum)
         {
            this._value = this.minimum;
         }
         else if(param1 > this.maximum)
         {
            this._value = this.maximum;
         }
         else
         {
            this._value = param1;
         }
         invalidateDisplayList();
      }
      
      public function setBlockWidthOrHeight(param1:Number) : void
      {
         if(this.direction == HORIZONTAL)
         {
            this.blockWidth = param1;
         }
         else
         {
            this.blockHeight = param1;
         }
         invalidateDisplayList();
      }
      
      private function mouse_upHandler(param1:MouseEvent) : void
      {
         this.isDrag = false;
         this.slideBlackBtn.stopDrag();
         app.removeEventListener(MouseEvent.MOUSE_UP,this.mouse_upHandler);
         app.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouse_moveHandler);
         SignalManager.getLoaclSignal(SignalMsg.backToNormalDrag).dispatch();
      }
      
      private function slider_clickHandler(param1:MouseEvent) : void
      {
         if(this.direction == HORIZONTAL)
         {
            if(this.slideBlackBtn.x < param1.localX)
            {
               this.value += this.pageSize;
            }
            else
            {
               this.value -= this.pageSize;
            }
            this.dispatchScrollEvent();
         }
         else
         {
            if(this.slideBlackBtn.y < param1.localY)
            {
               this.value += this.pageSize;
            }
            else
            {
               this.value -= this.pageSize;
            }
            this.dispatchScrollEvent();
         }
      }
      
      private function mouse_downHandler(param1:MouseEvent) : void
      {
         this.isDrag = true;
         app.addEventListener(MouseEvent.MOUSE_UP,this.mouse_upHandler);
         app.addEventListener(MouseEvent.MOUSE_MOVE,this.mouse_moveHandler);
         this.slideBlackBtn.startDrag(false,this.scrollArea);
      }
      
      private function mouse_moveHandler(param1:MouseEvent) : void
      {
         var _loc2_:ScrollEvent = null;
         param1.stopPropagation();
         if(this.isDrag)
         {
            _loc2_ = new ScrollEvent(ScrollEvent.SCROLL);
            if(this.direction == HORIZONTAL)
            {
               _loc2_.direction = HORIZONTAL;
               _loc2_.position = this.slideBlackBtn.x;
               this._value = this.slideBlackBtn.x * (this.maximum - this.minimum) / (width - this.blockWidth) + this.minimum;
            }
            else
            {
               _loc2_.direction = VERTICAL;
               _loc2_.position = this.slideBlackBtn.y;
               this._value = this.slideBlackBtn.y * (this.maximum - this.minimum) / (height - this.blockHeight) + this.minimum;
            }
            if(isNaN(this._value) == false)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function dispatchScrollEvent() : void
      {
         var _loc1_:ScrollEvent = null;
         if(isNaN(this.value) == false)
         {
            _loc1_ = new ScrollEvent(ScrollEvent.SCROLL);
            _loc1_.direction = Slider.VERTICAL;
            dispatchEvent(_loc1_);
         }
      }
      
      public function getBlockSkinWidth() : Number
      {
         return this.slideBlackBtn.minHeight;
      }
   }
}

