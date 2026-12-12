package wx.layout
{
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import wx.component.supportClasses.GroupBase;
   import wx.core.UIComponent;
   
   public class GridLayout extends LayoutBase
   {
      
      private var _horizontalGap:int = 0;
      
      private var _verticalGap:int = 0;
      
      private var _row:int = 0;
      
      private var _col:int = 0;
      
      public function GridLayout()
      {
         super();
      }
      
      public function get horizontalGap() : int
      {
         return this._horizontalGap;
      }
      
      public function set horizontalGap(param1:int) : void
      {
         this._horizontalGap = param1;
      }
      
      public function get verticalGap() : int
      {
         return this._verticalGap;
      }
      
      public function set verticalGap(param1:int) : void
      {
         this._verticalGap = param1;
      }
      
      public function get rowNum() : int
      {
         return this._row;
      }
      
      public function set rowNum(param1:int) : void
      {
         this._row = param1;
      }
      
      public function get colNum() : int
      {
         return this._col;
      }
      
      public function set colNum(param1:int) : void
      {
         this._col = param1;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:GroupBase) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(!param3 || param3.numChildren == 0)
         {
            return;
         }
         while(_loc7_ < param3.numChildren)
         {
            _loc4_ = param3.getChildAt(_loc7_);
            if(_loc4_ is UIComponent)
            {
               UIComponent(_loc4_).move(_loc5_,_loc6_);
               _loc5_ = _loc5_ + UIComponent(_loc4_).getExplicitOrMeasuredWidth() + this._horizontalGap;
            }
            else
            {
               _loc4_.x = _loc5_;
               _loc4_.y = _loc6_;
               _loc5_ = _loc5_ + _loc4_.width + this._horizontalGap;
            }
            if(_loc7_ > 0 && _loc7_ - this._col + 1 == _loc8_ * this._col)
            {
               if(_loc4_ is UIComponent)
               {
                  _loc6_ = _loc6_ + UIComponent(_loc4_).getExplicitOrMeasuredHeight() + this._verticalGap;
               }
               else
               {
                  _loc6_ = _loc6_ + _loc4_.height + this._verticalGap;
               }
               _loc5_ = 0;
               _loc8_++;
            }
            _loc7_++;
         }
         param3.scrollRect = new Rectangle(0,0,param1,param2);
         param3.setContentSize(_loc5_ - this._horizontalGap,_loc6_ - this._verticalGap);
      }
   }
}

