package ui.npc
{
   import wx.component.DataGroup;
   
   public class GoodsDataGroup extends DataGroup
   {
      
      public var autoSelected:Boolean = true;
      
      public function GoodsDataGroup()
      {
         super();
         itemRenderer = new GoodsItemRenderer();
      }
      
      override public function setContentSize(param1:Number, param2:Number) : void
      {
         super.setContentSize(param1,param2);
         invalidateSize();
         invalidateDisplayList();
      }
      
      override protected function measure() : void
      {
         measuredHeight = contentHeight;
         measuredWidth = contentWidth;
      }
   }
}

