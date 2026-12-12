package wx.component
{
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import wx.events.ScrollEvent;
   
   public class Panel extends SkinnableContainer
   {
      
      protected var vscrollBar:VScrollBar;
      
      public function Panel()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.vscrollBar = new VScrollBar();
         this.vscrollBar.visible = false;
         this.vscrollBar.viewport = contentBox;
         this.vscrollBar.addEventListener(ScrollEvent.SCROLL,this.onScrollHandler);
         addChild(this.vscrollBar);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.vscrollBar.setActualSize(11,layoutRec.height);
         if(Boolean(m_skinInstance))
         {
            this.vscrollBar.move(layoutRec.right - this.vscrollBar.width + 3,layoutRec.top);
         }
         else
         {
            this.vscrollBar.move(layoutRec.right - this.vscrollBar.width + 3,layoutRec.top);
         }
         if(contentBox.contentHeight > contentBox.height)
         {
            this.vscrollBar.visible = true;
         }
         else
         {
            this.vscrollBar.visible = false;
         }
      }
      
      public function onMouseWheel(param1:MouseEvent) : void
      {
         if(this.vscrollBar.visible == false)
         {
            return;
         }
         var _loc2_:Rectangle = this.contentBox.scrollRect;
         _loc2_.y -= 5 * param1.delta;
         if(_loc2_.y < 0)
         {
            _loc2_.y = 0;
         }
         else if(_loc2_.y + this.contentBox.height > this.contentHeight)
         {
            _loc2_.y = this.contentHeight - this.contentBox.height;
         }
         this.contentBox.scrollRect = _loc2_;
         this.vscrollBar.value = _loc2_.y + this.vscrollBar.height;
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         var _loc2_:Rectangle = null;
         if(contentBox.contentHeight - contentBox.height > 0)
         {
            _loc2_ = contentBox.scrollRect;
            _loc2_.y = Math.max(VScrollBar(param1.target).value - VScrollBar(param1.target).height,0);
            contentBox.scrollRect = _loc2_;
         }
      }
      
      public function get maxScrollV() : Number
      {
         return contentBox.contentHeight - contentBox.height;
      }
      
      override public function set scrollV(param1:Number) : void
      {
         super.scrollV = param1;
         if(param1 == 0)
         {
            this.vscrollBar.value = this.vscrollBar.minimum;
         }
         var _loc2_:int = param1 + contentBox.height;
         if(_loc2_ <= this.vscrollBar.minimum)
         {
            this.vscrollBar.value = this.vscrollBar.minimum;
         }
         else if(_loc2_ >= this.vscrollBar.maximum)
         {
            this.vscrollBar.value = this.vscrollBar.maximum;
         }
         else
         {
            this.vscrollBar.value = param1;
         }
      }
   }
}

