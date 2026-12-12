package wx.layout
{
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import wx.component.supportClasses.GroupBase;
   import wx.core.UIComponent;
   
   public class TileLayout extends LayoutBase
   {
      
      private var _horizontalGap:Number;
      
      private var _verticalGap:Number;
      
      private var _rowCount:int;
      
      private var _rowHeight:Number;
      
      private var _columnCount:int;
      
      private var _columnWidth:Number;
      
      public function TileLayout()
      {
         super();
      }
      
      public function get horizontalGap() : Number
      {
         return this._horizontalGap;
      }
      
      public function set horizontalGap(param1:Number) : void
      {
         this._horizontalGap = param1;
      }
      
      public function get verticalGap() : Number
      {
         return this._verticalGap;
      }
      
      public function set verticalGap(param1:Number) : void
      {
         this._verticalGap = param1;
      }
      
      public function get rowCount() : int
      {
         return this._rowCount;
      }
      
      public function get rowHeight() : Number
      {
         return this._rowHeight;
      }
      
      public function set rowHeight(param1:Number) : void
      {
         this._rowHeight = param1;
      }
      
      public function get columnCount() : int
      {
         return this._columnCount;
      }
      
      public function set columnCount(param1:int) : void
      {
         this._columnCount = param1;
      }
      
      public function get columnWidth() : Number
      {
         return this._columnWidth;
      }
      
      public function set columnWidth(param1:Number) : void
      {
         this._columnWidth = param1;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:GroupBase) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = param3.numChildren;
         if(!param3 || _loc5_ == 0)
         {
            return;
         }
         this._rowCount = Math.ceil(_loc5_ / this._columnCount);
         while(_loc8_ < _loc5_)
         {
            _loc4_ = param3.getChildAt(_loc8_);
            if(_loc4_ is UIComponent)
            {
               UIComponent(_loc4_).move(_loc6_,_loc7_);
            }
            else
            {
               _loc4_.x = _loc6_;
               _loc4_.y = _loc7_;
            }
            if(_loc8_ + 1 < this._columnCount)
            {
               _loc6_ += this._columnWidth + this._horizontalGap;
            }
            else if((_loc8_ + 1) % this._columnCount == 0)
            {
               _loc6_ = 0;
               _loc7_ += this._rowHeight + this._verticalGap;
            }
            else
            {
               _loc6_ += this._columnWidth + this._horizontalGap;
            }
            _loc8_++;
         }
         param3.scrollRect = new Rectangle(0,0,param1,param2);
         param3.setContentSize(this._columnCount * (this._columnWidth + this._horizontalGap) - this._horizontalGap,this._rowCount * (this._rowHeight + this._verticalGap) - this._verticalGap);
      }
   }
}

