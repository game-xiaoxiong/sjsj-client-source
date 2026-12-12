package wx.component
{
   import flash.events.MouseEvent;
   import ui.skin.scrollBar.DownButtonSkin;
   import ui.skin.scrollBar.UpButtonSkin;
   import wx.component.supportClasses.GroupBase;
   import wx.events.PropertyChangeEvent;
   import wx.events.ScrollEvent;
   
   public class VScrollBar extends SkinnableComponent
   {
      
      private var upArrow:GraphicButton;
      
      private var downArrow:GraphicButton;
      
      private var slider:VSlider;
      
      public var pageSize:int = 20;
      
      private var _viewport:GroupBase;
      
      public function VScrollBar()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.slider = new VSlider();
         this.slider.addEventListener(ScrollEvent.SCROLL,this.onchange);
         addChild(this.slider);
         this.upArrow = new GraphicButton();
         this.upArrow.skin = UpButtonSkin;
         this.upArrow.addEventListener(MouseEvent.CLICK,this.onUp);
         addChild(this.upArrow);
         this.downArrow = new GraphicButton();
         this.downArrow.skin = DownButtonSkin;
         this.downArrow.addEventListener(MouseEvent.CLICK,this.onDown);
         addChild(this.downArrow);
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.slider.width;
         measuredHeight = this.upArrow.height + this.downArrow.height + 5;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         this.upArrow.move(0,0);
         this.downArrow.move(0,param2 - this.downArrow.height);
         this.slider.setActualSize(param1,param2 - 2 * this.upArrow.height);
         this.slider.move(0,this.upArrow.height);
         this.resetBoundaryValue();
         super.updateDisplayList(param1,param2);
      }
      
      public function get minimum() : Number
      {
         return this.slider.minimum;
      }
      
      public function set minimum(param1:Number) : void
      {
         this.slider.minimum = param1;
         invalidateDisplayList();
      }
      
      public function get maximum() : Number
      {
         return this.slider.maximum;
      }
      
      public function set maximum(param1:Number) : void
      {
         this.slider.maximum = param1;
         invalidateDisplayList();
      }
      
      public function get value() : Number
      {
         return this.slider.value;
      }
      
      public function set value(param1:Number) : void
      {
         this.slider.value = param1;
         invalidateDisplayList();
      }
      
      public function get viewport() : GroupBase
      {
         return this._viewport;
      }
      
      public function set viewport(param1:GroupBase) : void
      {
         if(Boolean(this._viewport))
         {
            this._viewport.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,this.contentSizeChangeHandler);
         }
         this._viewport = param1;
         this._viewport.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,this.contentSizeChangeHandler);
         this.resetMinimumAndMaximum();
      }
      
      private function contentSizeChangeHandler(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "contentWidth" || param1.property == "contentHeight")
         {
            this.resetMinimumAndMaximum();
         }
      }
      
      private function resetMinimumAndMaximum() : void
      {
         if(this.viewport.contentHeight - this.viewport.height > 0)
         {
            this.minimum = this.viewport.height;
            this.maximum = this.viewport.contentHeight;
         }
         else
         {
            this.minimum = 0;
            this.maximum = 0;
         }
         if(this.slider.value > this.maximum)
         {
            this.slider.value = this.maximum;
         }
         else if(this.slider.value < this.minimum)
         {
            this.slider.value = this.minimum;
         }
         else
         {
            this.slider.value = 0;
         }
      }
      
      private function resetBoundaryValue() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = Math.max(this.maximum - this.minimum,0);
         if(_loc2_ == 0)
         {
            this.slider.setBlockWidthOrHeight(height - 2 * this.downArrow.height);
         }
         else
         {
            _loc1_ = this.minimum * (height - 2 * this.downArrow.height) / this.maximum;
            if(_loc1_ < this.slider.getBlockSkinWidth())
            {
               _loc1_ = this.slider.getBlockSkinWidth();
            }
            this.slider.setBlockWidthOrHeight(_loc1_);
         }
      }
      
      private function onchange(param1:ScrollEvent) : void
      {
         dispatchEvent(param1.clone());
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         this.value -= this.pageSize;
         this.dispatchScrollEvent();
      }
      
      private function onDown(param1:MouseEvent) : void
      {
         this.value += this.pageSize;
         this.dispatchScrollEvent();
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
   }
}

