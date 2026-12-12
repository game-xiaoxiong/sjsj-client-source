package uiComponent.group
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import uiComponent.F_displayPlugin;
   import uiComponent.scrollBar.F_scrollBar;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.component.Slider;
   import wx.core.IFactory;
   import wx.events.ScrollEvent;
   import wx.layout.LayoutBase;
   import wx.layout.VerticalLayout;
   
   public class F_itemGroup extends F_displayPlugin
   {
      
      private var m_container:MovieClip;
      
      private var m_dataGroup:DataGroup;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_direction:String;
      
      private var m_add:Boolean;
      
      private var m_edge:Number;
      
      private var m_hideScrollBar:Boolean;
      
      public function F_itemGroup(param1:MovieClip)
      {
         super(param1);
         this.m_container = param1;
         this.iniUI();
      }
      
      private function iniUI() : void
      {
         this.m_dataGroup = new DataGroup();
         this.m_dataGroup.layout = new VerticalLayout();
         this.m_dataGroup.setActualSize(this.m_container.width,this.m_container.height);
         if(Boolean(this.m_container["fla_mcScroll"]))
         {
            this.m_scrollBar = new F_scrollBar(this.m_container["fla_mcScroll"],Slider.VERTICAL,Global.g_Stage);
            this.m_scrollBar.pageSize = this.m_container.height;
            this.m_direction = Slider.VERTICAL;
         }
         this.setEdge(0,true);
         this.initListener();
         this.m_container.addChild(this.m_dataGroup);
      }
      
      public function set dataGroupParent(param1:DisplayObjectContainer) : void
      {
         if(Boolean(this.m_dataGroup.parent))
         {
            this.m_dataGroup.parent.removeChild(this.m_dataGroup);
         }
         param1.addChild(this.m_dataGroup);
         this.m_dataGroup.setActualSize(param1.width,param1.height);
         this.m_scrollBar.pageSize = param1.height - 20;
         this.m_dataGroup.invalidateList();
         this.resetCrollBar();
      }
      
      private function initListener() : void
      {
         this.m_scrollBar.addEventListener(ScrollEvent.SCROLL,this.onScroll);
      }
      
      public function setEdge(param1:Number, param2:Boolean) : void
      {
         this.m_edge = param1;
         this.m_add = param2;
      }
      
      private function onScroll(param1:ScrollEvent) : void
      {
         var _loc2_:Rectangle = this.m_dataGroup.scrollRect;
         if(!_loc2_)
         {
            return;
         }
         if(this.m_direction == Slider.HORIZONTAL)
         {
            _loc2_.x = -(this.m_scrollBar.maximum + this.m_scrollBar.minimum - param1.position);
         }
         else
         {
            _loc2_.y = -(this.m_scrollBar.maximum + this.m_scrollBar.minimum - param1.position);
         }
         this.m_dataGroup.scrollRect = _loc2_;
      }
      
      public function set scrollIndex(param1:int) : void
      {
         var _loc2_:DisplayObject = this.m_dataGroup.getElementAt(param1);
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:int = _loc2_.x;
         var _loc4_:int = _loc2_.y;
         if(this.m_direction == Slider.HORIZONTAL)
         {
            this.m_scrollBar.value = this.m_scrollBar.minimum + _loc3_;
         }
         else
         {
            this.m_scrollBar.value = this.m_scrollBar.minimum + _loc4_;
         }
         this.resetObjPosition();
      }
      
      private function resetObjPosition() : void
      {
         var _loc1_:Rectangle = this.m_dataGroup.scrollRect;
         if(!_loc1_)
         {
            return;
         }
         if(this.m_direction == Slider.HORIZONTAL)
         {
            _loc1_.x = -(this.m_scrollBar.maximum + this.m_scrollBar.minimum - this.m_scrollBar.value);
         }
         else
         {
            _loc1_.y = -(this.m_scrollBar.maximum + this.m_scrollBar.minimum - this.m_scrollBar.value);
         }
         this.m_dataGroup.scrollRect = _loc1_;
      }
      
      public function resetCrollBar() : void
      {
         var _loc1_:Number = NaN;
         if(this.m_direction == Slider.HORIZONTAL)
         {
            _loc1_ = this.m_dataGroup.contentWidth;
         }
         else
         {
            _loc1_ = this.m_dataGroup.contentHeight;
         }
         if(this.m_add)
         {
            if(_loc1_ > this.m_scrollBar.pageSize)
            {
               this.m_scrollBar.maximum = this.m_edge;
               this.m_scrollBar.minimum = this.m_edge - _loc1_;
            }
            else
            {
               this.m_scrollBar.maximum = this.m_edge;
               this.m_scrollBar.minimum = this.m_edge;
            }
         }
         else if(_loc1_ > this.m_scrollBar.pageSize)
         {
            this.m_scrollBar.maximum = this.m_edge;
            this.m_scrollBar.minimum = this.m_edge - _loc1_;
         }
         else
         {
            this.m_scrollBar.maximum = this.m_edge - _loc1_;
            this.m_scrollBar.minimum = this.m_edge - _loc1_;
         }
         this.resetObjPosition();
      }
      
      public function clearData() : void
      {
         this.m_dataGroup.contentHeight = 0;
         this.resetCrollBar();
      }
      
      public function toEdge() : void
      {
         if(this.m_direction == Slider.HORIZONTAL)
         {
            if(this.m_add)
            {
               this.m_scrollBar.value = this.m_edge;
            }
            else
            {
               this.m_scrollBar.value = this.m_edge - this.m_dataGroup.contentWidth;
            }
         }
         else if(this.m_add)
         {
            this.m_scrollBar.value = this.m_edge;
         }
         else
         {
            this.m_scrollBar.value = this.m_edge - this.m_dataGroup.contentHeight;
         }
         this.resetObjPosition();
      }
      
      public function set layout(param1:LayoutBase) : void
      {
         this.m_dataGroup.layout = param1;
      }
      
      public function set itemRenderer(param1:IFactory) : void
      {
         this.m_dataGroup.itemRenderer = param1;
      }
      
      public function set dataProvider(param1:ArrayCollection) : void
      {
         this.m_dataGroup.dataProvider = param1;
         this.resetCrollBar();
      }
      
      public function get dataProvider() : ArrayCollection
      {
         return this.m_dataGroup.dataProvider;
      }
      
      public function get selectedIndex() : int
      {
         return this.m_dataGroup.selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         if(Boolean(this.m_dataGroup.dataProvider) && param1 >= this.m_dataGroup.dataProvider.length)
         {
            param1 = this.m_dataGroup.dataProvider.length - 1;
         }
         var _loc2_:DisplayObject = this.m_dataGroup.getElementAt(param1);
         if(!_loc2_)
         {
            return;
         }
         _loc2_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      public function get selectedItem() : Object
      {
         return this.m_dataGroup.selectedItem;
      }
      
      public function set selectedItem(param1:Object) : void
      {
         this.m_dataGroup.selectedItem = param1;
      }
      
      public function getElementAt(param1:int) : DisplayObject
      {
         return this.m_dataGroup.getElementAt(param1);
      }
      
      public function getElementIndex(param1:DisplayObject) : int
      {
         return this.m_dataGroup.getElementIndex(param1);
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         this.m_dataGroup.addEventListener(param1,param2,param3,param4,param5);
      }
      
      override public function dispatchEvent(param1:Event) : Boolean
      {
         return this.m_dataGroup.dispatchEvent(param1);
      }
   }
}

