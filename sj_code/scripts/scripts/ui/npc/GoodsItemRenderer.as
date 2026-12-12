package ui.npc
{
   import control.mouse.grid.AbsGrid;
   import data.AbsIconData;
   import data.propData.PropBaseData;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class GoodsItemRenderer extends ItemRenderer implements ISelectable
   {
      
      private var goods:AbsGrid;
      
      private var _iconData:PropBaseData;
      
      private var iconDataChanged:Boolean = false;
      
      private var _selected:Boolean = false;
      
      public function GoodsItemRenderer()
      {
         super();
         mouseChildren = true;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.iconDataChanged)
         {
            this.iconDataChanged = false;
            this.goods = new AbsGrid(1);
            this.goods.addOrUpdateIcon(this._iconData);
            addElementAt(this.goods,0);
            invalidateSize();
            invalidateDisplayList();
         }
      }
      
      override protected function measure() : void
      {
         measuredHeight = 36;
         measuredWidth = 36;
      }
      
      override public function get data() : Object
      {
         return this._iconData;
      }
      
      override public function set data(param1:Object) : void
      {
         this._iconData = PropBaseData(param1);
         this.iconDataChanged = true;
         invalidateProperties();
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         if(param1)
         {
            if(GoodsDataGroup(owner).autoSelected)
            {
               this.goods.setSelectEffect();
            }
         }
         else
         {
            this.goods.setUnSelectEffect();
         }
      }
      
      public function get gridData() : AbsIconData
      {
         if(this.goods.isOccupied())
         {
            return this.goods.getGridIcon().absIconData;
         }
         return null;
      }
   }
}

