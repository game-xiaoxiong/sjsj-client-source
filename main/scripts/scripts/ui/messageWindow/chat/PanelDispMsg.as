package ui.messageWindow.chat
{
   import cfg.Global;
   import data.DataChatMsg;
   import flash.display.MovieClip;
   import flash.events.TextEvent;
   import flash.geom.Rectangle;
   import ui.commonComponent.ChatMsgStyle;
   import uiComponent.F_displayPlugin;
   import uiComponent.scrollBar.F_scrollBar;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.component.ItemRenderer;
   import wx.component.Panel;
   import wx.core.IFactory;
   import wx.events.ItemClickEvent;
   import wx.events.ScrollEvent;
   import wx.layout.VerticalLayout;
   
   public class PanelDispMsg extends F_displayPlugin
   {
      
      private var m_position:int;
      
      private var m_panel:MovieClip;
      
      private var m_name1:String;
      
      private var m_containBox:MovieClip;
      
      private var m_dataGroup:DataGroup;
      
      private var m_selectedItem:ItemRenderer;
      
      private var m_selectedIndex:int;
      
      private var m_selectedLabel:String;
      
      private var m_container:Panel;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_scroll:MovieClip;
      
      private var m_msgItem:FriendMsgItem;
      
      private var m_outputWidth:int = 264;
      
      private var m_outputHeight:int = 200;
      
      private var m_textWidth:int = 170;
      
      public function PanelDispMsg(param1:MovieClip, param2:MovieClip)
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
      
      public function initParams(param1:int, param2:int, param3:int) : void
      {
         m_outputHeight = param2;
         m_outputWidth = param1;
         m_textWidth = param3;
         m_container.setActualSize(m_outputWidth,m_outputHeight);
      }
      
      protected function iniUI() : void
      {
         m_containBox = m_panel;
         m_containBox.scrollRect = new Rectangle(0,0,m_containBox.width + 0,m_containBox.height + 0);
         m_dataGroup = new DataGroup();
         m_dataGroup.layout = new VerticalLayout();
         m_containBox.addChild(m_dataGroup);
         var _loc1_:VerticalLayout = new VerticalLayout();
         _loc1_.verticalGap = 3;
         this.m_container = new Panel();
         this.m_container.layout = _loc1_;
         this.m_container.setActualSize(264,200);
         m_panel.addChild(m_container);
      }
      
      protected function update() : void
      {
         if(m_isDataChanged)
         {
            m_dataGroup.dataProvider = m_dataProvider;
         }
         m_dataGroup.setActualSize(m_containBox.width,m_containBox.height);
         m_dataGroup.invalidateList();
         m_scrollBar.pageSize = 100;
         m_scrollBar.maximum = m_dataGroup.contentHeight;
         m_scrollBar.value = 0;
      }
      
      public function pushInfo(param1:DataChatMsg, param2:ChatMsgStyle = null) : void
      {
         var _loc3_:ArrayCollection = new ArrayCollection();
         this.m_msgItem = FriendRenderControl.getInstance().friendMsgItem(m_name1,this.m_position);
         this.m_msgItem.addEventListener("link",onClickMsgItemLink);
         if(this.m_msgItem == null)
         {
            return;
         }
         if(param2)
         {
            this.m_msgItem.chatMsgStyle = param2;
         }
         this.m_msgItem.updataMsgItem(param1);
         this.m_position++;
         if(this.m_position >= 50)
         {
            this.m_position = 0;
         }
         this.m_container.addElement(this.m_msgItem);
         this.m_container.invalidateList();
         this.setScrollMaxValue();
      }
      
      private function onClickMsgItemLink(param1:TextEvent) : void
      {
         dispatchEvent(param1);
      }
      
      public function clearPanel() : void
      {
         if(this.m_container)
         {
            m_container.removeAllElements();
         }
      }
      
      private function setScrollMaxValue() : void
      {
         var _loc3_:FriendMsgItem = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_container.numElements)
         {
            _loc3_ = this.m_container.getElementAt(_loc2_) as FriendMsgItem;
            _loc1_ += _loc3_.height;
            _loc2_++;
         }
         this.m_container.scrollV = this.m_container.maxScrollV;
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         var _loc2_:Rectangle = this.m_dataGroup.scrollRect;
         _loc2_.y = this.m_scrollBar.minimum + param1.position;
         this.m_dataGroup.scrollRect = _loc2_;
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
            destroy();
         }
      }
      
      public function setName(param1:String) : void
      {
         m_name1 = param1;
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

