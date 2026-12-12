package wx.layout
{
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import wx.component.supportClasses.GroupBase;
   import wx.core.UIComponent;
   
   public class HorizontalLayout extends LayoutBase
   {
      
      private var m_horizontalGap:int = 0;
      
      public function HorizontalLayout()
      {
         super();
      }
      
      public function get horizontalGap() : int
      {
         return this.m_horizontalGap;
      }
      
      public function set horizontalGap(param1:int) : void
      {
         this.m_horizontalGap = param1;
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
               UIComponent(_loc4_).move(_loc5_,0);
               _loc5_ += UIComponent(_loc4_).getExplicitOrMeasuredWidth() + this.m_horizontalGap;
            }
            else
            {
               _loc4_.x = _loc5_;
               _loc4_.y = 0;
               _loc5_ += _loc4_.width + this.horizontalGap;
            }
            _loc6_++;
         }
         param3.scrollRect = new Rectangle(0,0,param1,param2);
         param3.setContentSize(_loc5_ - this.horizontalGap,_loc4_.height);
      }
   }
}

