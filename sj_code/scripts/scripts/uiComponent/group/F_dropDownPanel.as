package uiComponent.group
{
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.component.ItemRenderer;
   import wx.core.IFactory;
   import wx.events.ItemClickEvent;
   import wx.layout.VerticalLayout;
   
   public class F_dropDownPanel extends F_displayPlugin
   {
      
      private var m_panel:MovieClip;
      
      private var m_containBox:MovieClip;
      
      private var m_dataGroup:DataGroup;
      
      private var m_selectedItem:ItemRenderer;
      
      private var m_selectedIndex:int;
      
      private var m_selectedLabel:String;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      public function F_dropDownPanel(param1:MovieClip)
      {
         super(param1);
         this.m_panel = param1;
         this.iniUI();
      }
      
      protected function iniUI() : void
      {
         this.m_containBox = this.m_panel["fla_mcContainer"];
         this.m_dataGroup = new DataGroup();
         this.m_dataGroup.layout = new VerticalLayout();
         this.m_dataGroup.addEventListener(ItemClickEvent.ITEM_CLICK,this.dg_itemClickHandler);
         this.m_containBox.addChild(this.m_dataGroup);
      }
      
      protected function update() : void
      {
         if(this.m_isDataChanged)
         {
            this.m_dataGroup.dataProvider = this.m_dataProvider;
         }
         this.m_dataGroup.setActualSize(this.m_containBox.width,this.m_containBox.height);
         this.m_dataGroup.invalidateList();
      }
      
      public function get dataGroup() : DataGroup
      {
         return this.m_dataGroup;
      }
      
      public function set itemRenderer(param1:IFactory) : void
      {
         this.m_dataGroup.itemRenderer = param1;
      }
      
      public function get dataProvider() : ArrayCollection
      {
         return this.m_dataProvider;
      }
      
      public function set dataProvider(param1:ArrayCollection) : void
      {
         this.m_dataProvider = param1;
         this.m_isDataChanged = true;
         this.update();
      }
      
      private function dg_itemClickHandler(param1:ItemClickEvent) : void
      {
         this.m_selectedIndex = param1.index;
         this.m_selectedLabel = param1.label;
         this.m_selectedItem = param1.relatedObject as ItemRenderer;
         dispatchEvent(param1.clone());
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            isPopUp = true;
         }
         else
         {
            destroy();
         }
      }
      
      public function get selectedLabel() : String
      {
         return this.m_selectedLabel;
      }
      
      public function set selectedLabel(param1:String) : void
      {
         this.m_selectedLabel = param1;
      }
      
      public function get selectedIndex() : int
      {
         return this.m_selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         this.m_selectedIndex = param1;
      }
      
      public function get selectedItem() : Object
      {
         return this.m_selectedItem;
      }
   }
}

