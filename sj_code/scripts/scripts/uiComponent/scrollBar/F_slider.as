package uiComponent.scrollBar
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import module.StaticModule;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import wx.component.Slider;
   import wx.events.ScrollEvent;
   
   public class F_slider extends F_displayPlugin
   {
      
      private var m_btnBackGround:F_button;
      
      private var m_btnBlock:SimpleButton;
      
      private var m_blockSprite:Sprite;
      
      private var m_scrollArea:Rectangle;
      
      private var m_isDrag:Boolean = false;
      
      private var m_value:Number = 0;
      
      private var m_minimum:Number = 0;
      
      private var m_maximum:Number = 0;
      
      private var m_pageSize:Number = 0;
      
      private var m_app:Stage;
      
      private var m_direction:String;
      
      public function F_slider(param1:MovieClip, param2:String, param3:Stage)
      {
         this.m_direction = param2;
         this.m_app = param3;
         super(param1);
      }
      
      override protected function initialize() : void
      {
         this.m_btnBackGround = new F_button(this.m_displayObject["fla_btnBackGround"] as SimpleButton);
         this.m_btnBlock = this.m_displayObject["fla_btnBlock"] as SimpleButton;
         this.m_blockSprite = new Sprite();
         this.m_btnBackGround.button.mouseEnabled = false;
         this.m_scrollArea = new Rectangle();
         this.m_scrollArea.x = this.m_btnBlock.x;
         this.m_scrollArea.y = this.m_btnBlock.y;
         this.m_scrollArea.width = this.m_btnBlock.width;
         this.m_scrollArea.height = this.m_btnBlock.height;
         var _loc1_:DisplayObjectContainer = this.m_btnBlock.parent;
         this.m_blockSprite.x = this.m_scrollArea.x;
         this.m_blockSprite.y = this.m_scrollArea.y;
         _loc1_.addChild(this.m_blockSprite);
         _loc1_.removeChild(this.m_btnBlock);
         this.m_blockSprite.addChild(this.m_btnBlock);
         this.m_btnBlock.x = 0;
         this.m_btnBlock.y = 0;
         this.m_blockSprite.addEventListener(MouseEvent.MOUSE_DOWN,this.mouse_downHandler);
      }
      
      public function get value() : Number
      {
         return this.m_value;
      }
      
      public function set value(param1:Number) : void
      {
         this.m_value = param1;
         this.refit();
      }
      
      public function get minimum() : Number
      {
         return this.m_minimum;
      }
      
      public function set minimum(param1:Number) : void
      {
         this.m_minimum = param1;
         this.refit();
      }
      
      public function get maximum() : Number
      {
         return this.m_maximum;
      }
      
      public function set maximum(param1:Number) : void
      {
         this.m_maximum = param1;
         this.refit();
      }
      
      public function get pageSize() : Number
      {
         return this.m_pageSize;
      }
      
      public function set pageSize(param1:Number) : void
      {
         this.m_pageSize = param1;
         this.refit();
      }
      
      private function refit() : void
      {
         if(this.m_maximum < this.m_minimum)
         {
            return;
         }
         if(this.m_value > this.m_maximum)
         {
            this.m_value = this.m_maximum;
         }
         if(this.m_value < this.m_minimum)
         {
            this.m_value = this.m_minimum;
         }
         if(this.m_pageSize < this.m_maximum - this.m_minimum)
         {
            if(this.m_value + this.m_pageSize > this.m_maximum)
            {
               this.m_value = this.m_maximum - this.m_pageSize;
            }
            if(this.m_direction == Slider.HORIZONTAL)
            {
               this.m_btnBlock.width = this.m_pageSize * this.m_scrollArea.width / (this.m_maximum - this.m_minimum);
               this.m_blockSprite.x = this.m_scrollArea.x + (this.m_value - this.m_minimum) * this.m_scrollArea.width / (this.m_maximum - this.m_minimum);
            }
            else
            {
               this.m_btnBlock.height = this.m_pageSize * this.m_scrollArea.height / (this.m_maximum - this.m_minimum);
               this.m_blockSprite.y = this.m_scrollArea.y + (this.m_value - this.m_minimum) * this.m_scrollArea.height / (this.m_maximum - this.m_minimum);
            }
         }
         else
         {
            this.m_btnBlock.width = this.m_scrollArea.width;
            this.m_btnBlock.height = this.m_scrollArea.height;
            this.m_blockSprite.x = this.m_scrollArea.x;
            this.m_blockSprite.y = this.m_scrollArea.y;
            this.m_value = this.m_minimum;
         }
      }
      
      public function get full() : Boolean
      {
         return this.m_pageSize >= this.m_maximum - this.minimum;
      }
      
      private function slider_clickHandler(param1:MouseEvent) : void
      {
      }
      
      private function mouse_downHandler(param1:MouseEvent) : void
      {
         this.m_isDrag = true;
         this.m_app.addEventListener(MouseEvent.MOUSE_UP,this.mouse_upHandler);
         this.m_app.addEventListener(MouseEvent.MOUSE_MOVE,this.mouse_moveHandler);
         var _loc2_:Rectangle = new Rectangle(this.m_scrollArea.x,this.m_scrollArea.y);
         if(this.m_direction == Slider.HORIZONTAL)
         {
            _loc2_.width = this.m_scrollArea.width - this.m_btnBlock.width;
            _loc2_.height = 0;
         }
         else
         {
            _loc2_.width = 0;
            _loc2_.height = this.m_scrollArea.height - this.m_btnBlock.height;
         }
         this.m_blockSprite.startDrag(false,_loc2_);
      }
      
      private function mouse_moveHandler(param1:MouseEvent) : void
      {
         var _loc2_:ScrollEvent = null;
         var _loc3_:Number = NaN;
         param1.stopPropagation();
         if(this.m_isDrag)
         {
            _loc2_ = new ScrollEvent(ScrollEvent.SCROLL);
            if(this.m_direction == Slider.HORIZONTAL)
            {
               _loc2_.direction = Slider.HORIZONTAL;
               _loc3_ = this.m_blockSprite.x - this.m_scrollArea.x;
               this.value = this.m_minimum + _loc3_ * (this.m_maximum - this.m_minimum) / this.m_scrollArea.width;
            }
            else
            {
               _loc2_.direction = Slider.VERTICAL;
               _loc3_ = this.m_blockSprite.y - this.m_scrollArea.y;
               this.value = this.m_minimum + _loc3_ * (this.m_maximum - this.m_minimum) / this.m_scrollArea.height;
            }
            if(isNaN(this.m_value) == false)
            {
               _loc2_.position = this.m_value;
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function mouse_upHandler(param1:MouseEvent) : void
      {
         this.m_isDrag = false;
         this.m_blockSprite.stopDrag();
         this.m_app.removeEventListener(MouseEvent.MOUSE_UP,this.mouse_upHandler);
         this.m_app.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouse_moveHandler);
         StaticModule.mouseControl.namespace1::backToNormalDrag();
      }
      
      private function dispatchScrollEvent() : void
      {
         var _loc1_:ScrollEvent = null;
         if(isNaN(this.value) == false)
         {
            _loc1_ = new ScrollEvent(ScrollEvent.SCROLL);
            _loc1_.position = this.m_value;
            _loc1_.direction = this.m_direction;
            dispatchEvent(_loc1_);
         }
      }
   }
}

namespace namespace1 = "control.mouse:IMouseControl";
