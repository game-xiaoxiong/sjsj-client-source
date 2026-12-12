package ui.vip
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import uiComponent.scrollBar.F_scrollBar;
   import wx.events.ScrollEvent;
   
   public class DisplayObjectWithScrollBar
   {
      
      private var m_obj:DisplayObject;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_direction:String;
      
      private var m_edge:Number;
      
      private var m_add:Boolean;
      
      private var m_hideScrollBar:Boolean;
      
      private var m_hight:Number;
      
      public function DisplayObjectWithScrollBar(param1:DisplayObject, param2:F_scrollBar)
      {
         super();
         this.m_obj = param1;
         this.m_scrollBar = param2;
         this.m_direction = this.m_scrollBar.direction;
         initListener();
         this.resetCrollBar();
         this.m_obj.addEventListener("mouseWheel",onMouseWheel);
      }
      
      public function setEdge(param1:Number, param2:Boolean) : void
      {
         this.m_edge = param1;
         this.m_add = param2;
      }
      
      public function set direction(param1:String) : void
      {
         this.m_direction = param1;
      }
      
      private function initListener() : void
      {
         this.m_scrollBar.addEventListener("scroll",onScroll);
      }
      
      private function onScroll(param1:ScrollEvent) : void
      {
         if(this.m_direction == "horizontal")
         {
            this.m_obj.x = this.m_scrollBar.maximum + this.m_scrollBar.minimum - param1.position;
         }
         else
         {
            this.m_obj.y = this.m_scrollBar.maximum + this.m_scrollBar.minimum - param1.position;
         }
      }
      
      private function resetObjPosition() : void
      {
         if(this.m_direction == "horizontal")
         {
            this.m_obj.x = this.m_scrollBar.maximum + this.m_scrollBar.minimum - this.m_scrollBar.value;
         }
         else
         {
            this.m_obj.y = this.m_scrollBar.maximum + this.m_scrollBar.minimum - this.m_scrollBar.value;
         }
      }
      
      public function set scrollHight(param1:int) : void
      {
         m_hight = param1;
         resetCrollBar();
      }
      
      public function resetCrollBar() : void
      {
         var _loc1_:Number = NaN;
         if(!m_hight)
         {
            if(this.m_direction == "horizontal")
            {
               _loc1_ = this.m_obj.width;
            }
            else
            {
               _loc1_ = this.m_obj.height;
            }
         }
         else
         {
            _loc1_ = m_hight;
         }
         if(this.m_add)
         {
            if(_loc1_ > this.m_scrollBar.pageSize)
            {
               this.m_scrollBar.maximum = this.m_edge;
               this.m_scrollBar.minimum = this.m_edge - _loc1_;
            }
            else
            {
               this.m_scrollBar.maximum = this.m_edge;
               this.m_scrollBar.minimum = this.m_edge;
            }
         }
         else if(_loc1_ > this.m_scrollBar.pageSize)
         {
            this.m_scrollBar.maximum = this.m_edge;
            this.m_scrollBar.minimum = this.m_edge - _loc1_;
         }
         else
         {
            this.m_scrollBar.maximum = this.m_edge - _loc1_;
            this.m_scrollBar.minimum = this.m_edge - _loc1_;
         }
         resetObjPosition();
      }
      
      public function toEdge() : void
      {
         if(this.m_direction == "horizontal")
         {
            if(this.m_add)
            {
               this.m_scrollBar.value = this.m_edge - this.m_obj.width;
            }
            else
            {
               this.m_scrollBar.value = this.m_edge;
            }
         }
         else if(this.m_add)
         {
            this.m_scrollBar.value = this.m_edge - this.m_obj.height;
         }
         else
         {
            this.m_scrollBar.value = this.m_edge;
         }
         resetObjPosition();
      }
      
      public function onMouseWheel(param1:MouseEvent) : void
      {
         this.m_scrollBar.value -= param1.delta * 5;
         resetObjPosition();
      }
   }
}

