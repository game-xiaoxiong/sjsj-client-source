package ui.soul
{
   import cfg.Global;
   import cfg.constCFG;
   import control.mouse.grid.AbsGrid;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.events.MouseEvent;
   import wx.component.ItemRenderer;
   
   public class PoolItemRenderer extends ItemRenderer
   {
      
      private var m_iconData:PropBaseData;
      
      private var grid:AbsGrid;
      
      public function PoolItemRenderer()
      {
         super();
         this.mouseChildren = true;
         this.mouseEnabled = true;
         this.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addEventListener(MouseEvent.DOUBLE_CLICK,this.onDbClick);
      }
      
      public function setSelect(param1:Boolean) : void
      {
         if(param1)
         {
            this.grid.setSelectEffect();
         }
         else
         {
            this.grid.setUnSelectEffect();
         }
      }
      
      public function get propData() : PropBaseData
      {
         return this.m_iconData;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.grid = new AbsGrid();
         this.grid.x = 2;
         this.grid.y = 2;
         this.addElement(this.grid);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      override protected function measure() : void
      {
         measuredHeight = 36;
         measuredWidth = 36;
      }
      
      override public function get data() : Object
      {
         return this.m_iconData;
      }
      
      override public function set data(param1:Object) : void
      {
         if(!(param1 is PropBaseData))
         {
            this.m_iconData = null;
            return;
         }
         this.m_iconData = PropBaseData(param1);
         this.grid.addOrUpdateIcon(this.m_iconData,6,true);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this.m_iconData == null)
         {
            return;
         }
         if(this.m_iconData.ItemKind2 == constCFG.IK2_SOUL)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.POOL_SOUL_ITEM_CLICK,this));
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.POOL_EQUIP_ITEM_CLICK,this));
         }
      }
      
      private function onDbClick(param1:MouseEvent) : void
      {
         if(this.m_iconData == null)
         {
            return;
         }
         if(this.m_iconData.ItemKind2 == constCFG.IK2_SOUL)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.POOL_SOUL_ITEM_DBCLICK,this));
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.POOL_EQUIP_ITEM_DBCLICK,this));
         }
      }
   }
}

