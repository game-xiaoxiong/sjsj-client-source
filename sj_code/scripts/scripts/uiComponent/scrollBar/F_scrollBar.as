package uiComponent.scrollBar
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Stage;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import wx.component.Slider;
   import wx.events.ScrollEvent;
   
   public class F_scrollBar extends F_displayPlugin
   {
      
      private var m_btnUpArrow:F_button;
      
      private var m_btnDownArrow:F_button;
      
      private var m_slider:F_slider;
      
      private var m_direction:String;
      
      private var m_scrollSize:Number = 20;
      
      private var m_app:Stage;
      
      private var m_hide:Boolean;
      
      public function F_scrollBar(param1:MovieClip, param2:String, param3:Stage)
      {
         this.m_direction = param2;
         this.m_app = param3;
         super(param1);
         if(param2 != Slider.HORIZONTAL && param2 != Slider.VERTICAL)
         {
            throw new Error("滑动条的方向不正确：" + param2);
         }
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.m_btnUpArrow = new F_button(this.m_displayObject["fla_btnUpArrow"] as SimpleButton);
         this.m_btnDownArrow = new F_button(this.m_displayObject["fla_btnDownArrow"] as SimpleButton);
         this.m_slider = new F_slider(this.m_displayObject["fla_mcSlider"] as MovieClip,this.m_direction,this.m_app);
         this.m_btnUpArrow.addEventListener(MouseEvent.CLICK,this.onUp);
         this.m_btnDownArrow.addEventListener(MouseEvent.CLICK,this.onDown);
         this.m_slider.addEventListener(ScrollEvent.SCROLL,this.onchange);
      }
      
      public function get value() : Number
      {
         return this.m_slider.value;
      }
      
      public function set value(param1:Number) : void
      {
         this.m_slider.value = param1;
      }
      
      public function get minimum() : Number
      {
         return this.m_slider.minimum;
      }
      
      public function set minimum(param1:Number) : void
      {
         this.m_slider.minimum = param1;
      }
      
      public function get maximum() : Number
      {
         return this.m_slider.maximum;
      }
      
      public function set maximum(param1:Number) : void
      {
         this.m_slider.maximum = param1;
      }
      
      public function get pageSize() : Number
      {
         return this.m_slider.pageSize;
      }
      
      public function set pageSize(param1:Number) : void
      {
         this.m_slider.pageSize = param1;
      }
      
      public function get scrollSize() : Number
      {
         return this.m_scrollSize;
      }
      
      public function set scrollSize(param1:Number) : void
      {
         this.m_scrollSize = param1;
      }
      
      public function get direction() : String
      {
         return this.m_direction;
      }
      
      public function get full() : Boolean
      {
         return this.m_slider.full;
      }
      
      private function onchange(param1:ScrollEvent) : void
      {
         dispatchEvent(param1.clone());
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         this.value -= this.m_scrollSize;
         this.dispatchScrollEvent();
      }
      
      private function onDown(param1:MouseEvent) : void
      {
         this.value += this.m_scrollSize;
         this.dispatchScrollEvent();
      }
      
      private function dispatchScrollEvent() : void
      {
         var _loc1_:ScrollEvent = null;
         if(isNaN(this.value) == false)
         {
            _loc1_ = new ScrollEvent(ScrollEvent.SCROLL);
            _loc1_.direction = this.m_direction;
            _loc1_.position = this.value;
            dispatchEvent(_loc1_);
         }
      }
   }
}

