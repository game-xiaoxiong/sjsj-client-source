package ui.base
{
   import event.CustomUIEvent;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import flash.display.Sprite;
   
   public class FProgressBar extends Sprite
   {
      
      protected var m_frame:DisplayObject;
      
      protected var m_bar:DisplayObject;
      
      protected var m_barMask:Shape;
      
      protected var m_barWidth:Number;
      
      protected var m_maxValue:int = 100;
      
      protected var m_minValue:int = 0;
      
      protected var m_nowValue:int = -1;
      
      protected var m_percent:Number;
      
      public function FProgressBar()
      {
         super();
      }
      
      private function initBarMask() : void
      {
         if(this.m_bar == null)
         {
            return;
         }
         this.m_barWidth = this.m_bar.width;
         var _loc1_:Number = this.m_bar.height;
         if(Boolean(this.m_barMask) && Boolean(this.m_barMask.parent))
         {
            removeChild(this.m_barMask);
         }
         this.m_barMask = new Shape();
         this.m_barMask.graphics.beginFill(16777215);
         this.m_barMask.graphics.drawRect(0,0,1,_loc1_);
         this.m_barMask.graphics.endFill();
         this.m_barMask.x = this.m_bar.x;
         this.m_barMask.y = this.m_bar.y;
         addChild(this.m_barMask);
         this.m_bar.mask = this.m_barMask;
      }
      
      public function defaultInit(param1:Number = 2, param2:uint = 0, param3:uint = 16711680, param4:Number = 150, param5:Number = 13) : void
      {
         var _loc6_:Shape = new Shape();
         var _loc7_:Shape = new Shape();
         _loc6_.graphics.lineStyle(param1,param2,1,true);
         _loc6_.graphics.beginFill(16777215,0);
         _loc6_.graphics.drawRect(0,0,param4,param5);
         _loc6_.graphics.endFill();
         _loc7_.graphics.beginFill(param3);
         _loc7_.graphics.drawRect(0,0,param4 - param1 * 2,param5 - param1 * 2);
         _loc7_.graphics.endFill();
         _loc7_.x = param1;
         _loc7_.y = param1;
         this.barFrame = _loc6_;
         this.bar = _loc7_;
      }
      
      public function set barFrame(param1:DisplayObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(Boolean(this.m_frame) && Boolean(this.m_frame.parent))
         {
            removeChild(this.m_frame);
         }
         this.m_frame = param1;
         addChild(this.m_frame);
      }
      
      public function set bar(param1:DisplayObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(Boolean(this.m_bar) && Boolean(this.m_bar.parent))
         {
            removeChild(this.m_bar);
         }
         this.m_bar = param1;
         if(Boolean(this.m_frame))
         {
            this.m_bar.x = (this.m_frame.width - this.m_bar.width) / 2;
            this.m_bar.y = (this.m_frame.height - this.m_bar.height) / 2;
         }
         addChild(this.m_bar);
         this.initBarMask();
      }
      
      public function get bar() : DisplayObject
      {
         return this.m_bar;
      }
      
      public function set barFilters(param1:Array) : void
      {
         if(Boolean(this.m_bar) && Boolean(this.m_bar.parent))
         {
            this.m_bar.filters = param1;
         }
      }
      
      public function set frameVisible(param1:Boolean) : void
      {
         if(Boolean(this.m_frame) && Boolean(this.m_frame.parent))
         {
            this.m_frame.visible = param1;
         }
      }
      
      public function set maxValue(param1:int) : void
      {
         this.m_maxValue = param1;
         this.resetPercent();
      }
      
      public function get maxValue() : int
      {
         return this.m_maxValue;
      }
      
      public function set minValue(param1:int) : void
      {
         if(param1 < 0)
         {
            return;
         }
         this.m_minValue = param1;
         this.resetPercent();
      }
      
      public function get minValue() : int
      {
         return this.m_minValue;
      }
      
      public function set nowValue(param1:int) : void
      {
         if(param1 == this.m_nowValue)
         {
            return;
         }
         if(param1 >= this.m_maxValue)
         {
            this.m_nowValue = this.m_maxValue;
            dispatchEvent(new CustomUIEvent(CustomUIEvent.PROGRESS_BAR_MAX,null,true));
         }
         else if(param1 <= this.m_minValue)
         {
            this.m_nowValue = this.m_minValue;
            dispatchEvent(new CustomUIEvent(CustomUIEvent.PROGRESS_BAR_MIN,null,true));
         }
         else
         {
            this.m_nowValue = param1;
         }
         this.resetPercent();
      }
      
      public function set nowValueReset(param1:int) : void
      {
         if(param1 >= this.m_maxValue)
         {
            this.m_nowValue = this.m_maxValue;
            dispatchEvent(new CustomUIEvent(CustomUIEvent.PROGRESS_BAR_MAX,null,true));
         }
         else if(param1 <= this.m_minValue)
         {
            this.m_nowValue = this.m_minValue;
            dispatchEvent(new CustomUIEvent(CustomUIEvent.PROGRESS_BAR_MIN,null,true));
         }
         else
         {
            this.m_nowValue = param1;
         }
         this.resetPercent();
      }
      
      private function resetPercent() : void
      {
         if(this.m_maxValue == 0)
         {
            this.m_percent = 0;
         }
         else
         {
            this.m_percent = this.m_nowValue / this.m_maxValue;
         }
         this.m_barMask.width = this.m_percent * this.m_barWidth;
      }
      
      public function get nowValue() : int
      {
         return this.m_nowValue;
      }
      
      public function get percent() : int
      {
         return int(this.m_percent * 100);
      }
   }
}

