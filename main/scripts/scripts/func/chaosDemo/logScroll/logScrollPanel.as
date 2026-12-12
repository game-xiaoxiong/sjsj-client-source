package func.chaosDemo.logScroll
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import uiComponent.F_displayPlugin;
   import uiComponent.scrollBar.F_scrollBar;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.component.ItemRenderer;
   import wx.core.IFactory;
   import wx.events.ItemClickEvent;
   import wx.events.ScrollEvent;
   import wx.layout.VerticalLayout;
   
   public class logScrollPanel extends F_displayPlugin
   {
      
      private var m_panel:MovieClip;
      
      private var m_containBox:MovieClip;
      
      private var m_dataGroup:DataGroup;
      
      private var m_selectedItem:ItemRenderer;
      
      private var m_selectedIndex:int;
      
      private var m_selectedLabel:String;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_scroll:MovieClip;
      
      private var lastPosition:int = 0;
      
      public function logScrollPanel(param1:MovieClip, param2:MovieClip)
      {
         super(param1);
         m_panel = param1;
         m_scroll = param2;
         m_scrollBar = new F_scrollBar(this.m_scroll,"vertical",Global.g_Stage);
         m_scrollBar.addEventListener("scroll",onScrollHandler);
         m_scrollBar.maximum = 0 + m_panel.height;
         m_scrollBar.minimum = 0;
         iniUI();
      }
      
      protected function iniUI() : void
      {
         m_containBox = m_panel;
         m_containBox.scrollRect = new Rectangle(-50,0,m_containBox.width + 460,m_containBox.height - 60);
         m_dataGroup = new DataGroup();
         m_dataGroup.layout = new VerticalLayout();
         m_dataGroup.addEventListener("itemClick",dg_itemClickHandler);
         m_containBox.addChild(m_dataGroup);
      }
      
      protected function update() : void
      {
         if(m_isDataChanged)
         {
            m_dataGroup.dataProvider = m_dataProvider;
         }
         var _loc1_:Rectangle = this.m_dataGroup.scrollRect;
         var _loc2_:Rectangle = m_containBox.scrollRect;
         var _loc3_:Number = _loc2_ ? _loc2_.height : m_containBox.height;
         m_dataGroup.setActualSize(m_containBox.width,_loc3_);
         m_dataGroup.invalidateList();
         m_scrollBar.pageSize = _loc3_;
         m_scrollBar.maximum = Math.max(m_dataGroup.contentHeight,_loc3_);
         if(lastPosition > 0)
         {
            _loc1_.y = lastPosition;
            this.m_dataGroup.scrollRect = _loc1_;
         }
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         var _loc2_:Rectangle = this.m_dataGroup.scrollRect;
         if(_loc2_ != null)
         {
            _loc2_.y = this.m_scrollBar.minimum + param1.position;
            this.m_dataGroup.scrollRect = _loc2_;
            lastPosition = _loc2_.y;
         }
      }
      
      public function set itemRenderer(param1:IFactory) : void
      {
         m_dataGroup.itemRenderer = param1;
      }
      
      public function get dataProvider() : ArrayCollection
      {
         return m_dataProvider;
      }
      
      public function set dataProvider(param1:ArrayCollection) : void
      {
         this.m_dataProvider = param1;
         this.m_isDataChanged = true;
         update();
      }
      
      private function dg_itemClickHandler(param1:ItemClickEvent) : void
      {
         m_selectedIndex = param1.index;
         m_selectedLabel = param1.label;
         m_selectedItem = param1.relatedObject as ItemRenderer;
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
            lastPosition = 0;
            destroy();
         }
      }
      
      public function get selectedLabel() : String
      {
         return m_selectedLabel;
      }
      
      public function set selectedLabel(param1:String) : void
      {
         m_selectedLabel = param1;
      }
      
      public function get selectedIndex() : int
      {
         return m_selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         m_selectedIndex = param1;
      }
      
      public function get selectedItem() : Object
      {
         return m_selectedItem;
      }
   }
}

