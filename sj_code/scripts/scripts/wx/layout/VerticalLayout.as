package wx.layout
{
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import wx.component.supportClasses.GroupBase;
   import wx.core.UIComponent;
   
   public class VerticalLayout extends LayoutBase
   {
      
      private var _verticalGap:int = 0;
      
      public function VerticalLayout()
      {
         super();
      }
      
      public function get verticalGap() : int
      {
         return this._verticalGap;
      }
      
      public function set verticalGap(param1:int) : void
      {
         this._verticalGap = param1;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:GroupBase) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(!param3 || param3.numChildren == 0)
         {
            return;
         }
         while(_loc6_ < param3.numChildren)
         {
            _loc4_ = param3.getChildAt(_loc6_);
            if(_loc4_ is UIComponent)
            {
               UIComponent(_loc4_).move(0,_loc5_);
               _loc5_ += UIComponent(_loc4_).getExplicitOrMeasuredHeight() + this.verticalGap;
            }
            else
            {
               _loc4_.x = 0;
               _loc4_.y = _loc5_;
               _loc5_ = _loc5_ + _loc4_.height + this.verticalGap;
            }
            _loc6_++;
         }
         param3.scrollRect = new Rectangle(0,0,param1,param2);
         param3.setContentSize(_loc4_.width,_loc5_ - this.verticalGap);
      }
   }
}

