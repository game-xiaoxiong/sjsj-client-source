package wx.component
{
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import wx.layout.LayoutBase;
   
   public class SkinnableContainer extends SkinnableComponent
   {
      
      protected var contentBox:Group;
      
      private var _scrollH:int;
      
      private var _scrollV:Number;
      
      public function SkinnableContainer()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.contentBox = new Group();
         addChild(this.contentBox);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Rectangle = null;
         super.updateDisplayList(param1,param2);
         this.contentBox.setActualSize(layoutRec.width,layoutRec.height);
         this.contentBox.move(layoutRec.left,layoutRec.top);
         _loc3_ = new Rectangle(0,0,this.contentBox.width,this.contentBox.height);
         layoutRec.x = 0;
         layoutRec.y = 0;
         this.contentBox.scrollRect = _loc3_;
      }
      
      public function invalidateList() : void
      {
         this.contentBox.invalidateList();
         invalidateDisplayList();
      }
      
      override public function addElement(param1:DisplayObject) : DisplayObject
      {
         return this.contentBox.addElement(param1);
      }
      
      override public function addElementAt(param1:DisplayObject, param2:int) : DisplayObject
      {
         return this.contentBox.addElementAt(param1,param2);
      }
      
      override public function removeAllElements() : void
      {
         this.contentBox.removeAllElements();
      }
      
      override public function removeElement(param1:DisplayObject) : DisplayObject
      {
         return this.contentBox.removeElement(param1);
      }
      
      override public function removeElementAt(param1:int) : DisplayObject
      {
         return this.contentBox.removeElementAt(param1);
      }
      
      override public function setElementIndex(param1:DisplayObject, param2:int) : void
      {
         this.contentBox.setElementIndex(param1,param2);
         this.contentBox.invalidateList();
      }
      
      override public function swapElements(param1:DisplayObject, param2:DisplayObject) : void
      {
         this.contentBox.swapElements(param1,param2);
         this.contentBox.invalidateList();
      }
      
      override public function swapElementsAt(param1:int, param2:int) : void
      {
         this.contentBox.swapElementsAt(param1,param2);
         this.contentBox.invalidateList();
      }
      
      override public function get numElements() : int
      {
         return this.contentBox.numChildren;
      }
      
      override public function getElementAt(param1:int) : DisplayObject
      {
         return this.contentBox.getChildAt(param1);
      }
      
      public function get layout() : LayoutBase
      {
         return Boolean(this.contentBox) ? this.contentBox.layout : null;
      }
      
      public function set layout(param1:LayoutBase) : void
      {
         if(Boolean(this.contentBox))
         {
            this.contentBox.layout = param1;
         }
      }
      
      public function get contentHeight() : Number
      {
         if(Boolean(this.contentBox))
         {
            return this.contentBox.contentHeight;
         }
         return 0;
      }
      
      public function get contentWidth() : Number
      {
         if(Boolean(this.contentBox))
         {
            return this.contentBox.contentWidth;
         }
         return 0;
      }
      
      public function get scrollH() : int
      {
         return this._scrollH;
      }
      
      public function set scrollH(param1:int) : void
      {
         var _loc2_:Rectangle = null;
         if(param1 < this.contentBox.contentWidth - this.contentBox.width)
         {
            this._scrollH = param1;
            _loc2_ = this.contentBox.scrollRect;
            _loc2_.x = param1;
            this.contentBox.scrollRect = _loc2_;
         }
      }
      
      public function get scrollV() : Number
      {
         return this._scrollV;
      }
      
      public function set scrollV(param1:Number) : void
      {
         var _loc2_:Rectangle = null;
         if(this.contentBox.contentHeight - this.contentBox.height > 0)
         {
            this._scrollV = param1;
            _loc2_ = this.contentBox.scrollRect;
            _loc2_.y = param1;
            this.contentBox.scrollRect = _loc2_;
         }
      }
   }
}

