package wx.component.supportClasses
{
   import wx.core.UIComponent;
   import wx.layout.LayoutBase;
   
   public class GroupBase extends UIComponent
   {
      
      private var m_contentHeight:Number = 0;
      
      private var m_contentWidth:Number = 0;
      
      private var m_layout:LayoutBase;
      
      public function GroupBase()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         if(Boolean(this.layout))
         {
            this.layout.updateDisplayList(param1,param2,this);
         }
      }
      
      public function setContentSize(param1:Number, param2:Number) : void
      {
         if(param1 == this.m_contentWidth && param2 == this.m_contentHeight)
         {
            return;
         }
         this.setContentWidth(param1);
         this.setContentHeight(param2);
      }
      
      private function setContentWidth(param1:Number) : void
      {
         if(param1 == this.m_contentWidth)
         {
            return;
         }
         var _loc2_:Number = this.m_contentWidth;
         this.m_contentWidth = param1;
         dispatchPropertyChangeEvent("contentWidth",_loc2_,param1);
      }
      
      private function setContentHeight(param1:Number) : void
      {
         if(param1 == this.m_contentHeight)
         {
            return;
         }
         var _loc2_:Number = this.m_contentHeight;
         this.m_contentHeight = param1;
         dispatchPropertyChangeEvent("contentHeight",_loc2_,param1);
      }
      
      public function invalidateList() : void
      {
         invalidateDisplayList();
      }
      
      public function get layout() : LayoutBase
      {
         return this.m_layout;
      }
      
      public function set layout(param1:LayoutBase) : void
      {
         this.m_layout = param1;
      }
      
      public function get contentHeight() : Number
      {
         return this.m_contentHeight;
      }
      
      public function set contentHeight(param1:Number) : void
      {
         this.m_contentHeight = param1;
      }
      
      public function get contentWidth() : Number
      {
         return this.m_contentWidth;
      }
   }
}

