package uiComponent.group
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import wx.core.IDataRenderer;
   import wx.core.ISelectable;
   import wx.events.ItemClickEvent;
   
   public class F_pageList extends F_displayPlugin
   {
      
      private var m_pageList:MovieClip;
      
      private var m_preBtn:DisplayObject;
      
      private var m_nextBtn:DisplayObject;
      
      private var m_pageNum:F_label;
      
      private var m_currPage:int;
      
      private var m_maxPage:int;
      
      private var m_pageSize:int;
      
      private var m_dataList:Array;
      
      private var m_itemList:Vector.<IDataRenderer>;
      
      private var m_currentItem:IDataRenderer;
      
      private var m_currentData:Object;
      
      private var m_selectedIndex:int;
      
      public function F_pageList(param1:MovieClip)
      {
         super(param1);
         this.m_pageList = param1;
         this.initUI();
      }
      
      public function set itemList(param1:Vector.<IDataRenderer>) : void
      {
         this.removeItemEvent();
         this.m_itemList = param1;
         this.addItemEvent();
         this.resetData();
      }
      
      private function removeItemEvent() : void
      {
         var _loc1_:IDataRenderer = null;
         var _loc2_:IEventDispatcher = null;
         if(!this.m_itemList)
         {
            return;
         }
         for each(_loc1_ in this.m_itemList)
         {
            if(_loc1_ is IEventDispatcher)
            {
               _loc2_ = _loc1_ as IEventDispatcher;
               _loc2_.removeEventListener(MouseEvent.CLICK,this.onItemClick);
            }
         }
      }
      
      private function addItemEvent() : void
      {
         var _loc1_:IDataRenderer = null;
         var _loc2_:IEventDispatcher = null;
         if(!this.m_itemList)
         {
            return;
         }
         for each(_loc1_ in this.m_itemList)
         {
            if(_loc1_ is IEventDispatcher)
            {
               _loc2_ = _loc1_ as IEventDispatcher;
               _loc2_.addEventListener(MouseEvent.CLICK,this.onItemClick);
            }
         }
      }
      
      private function onItemClick(param1:MouseEvent) : void
      {
         if(Boolean(this.m_currentItem) && this.m_currentItem is ISelectable)
         {
            (this.m_currentItem as ISelectable).selected = false;
         }
         this.m_currentItem = param1.target as IDataRenderer;
         this.m_currentData = this.m_currentItem.data;
         if(this.m_currentItem is ISelectable)
         {
            (this.m_currentItem as ISelectable).selected = true;
         }
         this.m_selectedIndex = this.m_dataList.indexOf(this.m_currentData);
         var _loc2_:ItemClickEvent = new ItemClickEvent(ItemClickEvent.ITEM_CLICK);
         _loc2_.index = this.m_selectedIndex;
         _loc2_.item = this.m_currentData;
         dispatchEvent(_loc2_);
      }
      
      public function get selectedIndex() : int
      {
         return this.m_selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         if(!this.m_dataList)
         {
            return;
         }
         if(!this.m_itemList)
         {
            return;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 >= this.m_dataList.length)
         {
            param1 = this.m_dataList.length - 1;
         }
         this.m_selectedIndex = param1;
         this.m_currPage = param1 / this.m_pageSize;
         this.upateCurrPage();
         param1 %= this.m_pageSize;
         var _loc2_:IDataRenderer = this.m_itemList[param1];
         if(_loc2_ is IEventDispatcher)
         {
            (_loc2_ as IEventDispatcher).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      public function set dataList(param1:Array) : void
      {
         this.m_dataList = param1;
         this.resetData();
      }
      
      public function get dataList() : Array
      {
         return this.m_dataList;
      }
      
      private function resetData() : void
      {
         if(Boolean(this.m_itemList))
         {
            this.m_pageSize = this.m_itemList.length;
         }
         if(this.m_pageSize <= 0)
         {
            this.m_pageSize = 1;
         }
         if(Boolean(this.m_dataList))
         {
            this.m_maxPage = Math.ceil(this.m_dataList.length / this.m_pageSize);
         }
         if(this.m_maxPage <= 0)
         {
            this.m_maxPage = 1;
         }
         if(this.m_currPage > this.m_maxPage)
         {
            this.m_currPage = this.m_maxPage;
         }
         this.upateCurrPage();
      }
      
      private function upateCurrPage() : void
      {
         var _loc3_:int = 0;
         var _loc4_:IDataRenderer = null;
         var _loc5_:Object = null;
         if(!this.m_itemList)
         {
            return;
         }
         if(!this.m_dataList)
         {
            return;
         }
         if(this.m_currPage > this.m_maxPage)
         {
            this.m_currPage = this.m_maxPage;
         }
         if(this.m_currPage < 1)
         {
            this.m_currPage = 1;
         }
         var _loc1_:int = (this.m_currPage - 1) * this.m_pageSize;
         var _loc2_:int = this.m_currPage * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = this.m_itemList[_loc3_];
            _loc5_ = this.m_dataList[_loc1_ + _loc3_];
            _loc4_.data = this.m_dataList[_loc1_ + _loc3_];
            _loc3_++;
         }
         if(Boolean(this.m_pageNum))
         {
            this.m_pageNum.text = this.m_currPage + "/" + this.m_maxPage;
         }
      }
      
      private function initUI() : void
      {
         this.preBtn = this.m_pageList["fla_btnPrePage"];
         this.nextBtn = this.m_pageList["fla_btnNextPage"];
         this.pageLabel = this.m_pageList["fla_txtPageNum"];
      }
      
      public function set pageLabel(param1:TextField) : void
      {
         if(!param1)
         {
            return;
         }
         this.m_pageNum = new F_label(param1);
      }
      
      public function set preBtn(param1:DisplayObject) : void
      {
         if(!param1)
         {
            return;
         }
         if(Boolean(this.m_preBtn))
         {
            this.m_preBtn.removeEventListener(MouseEvent.CLICK,this.onPreBtnClick);
         }
         this.m_preBtn = param1;
         this.m_preBtn.addEventListener(MouseEvent.CLICK,this.onPreBtnClick);
      }
      
      public function set nextBtn(param1:DisplayObject) : void
      {
         if(!param1)
         {
            return;
         }
         if(Boolean(this.m_nextBtn))
         {
            this.m_nextBtn.removeEventListener(MouseEvent.CLICK,this.onNextBtnClick);
         }
         this.m_nextBtn = param1;
         this.m_nextBtn.addEventListener(MouseEvent.CLICK,this.onNextBtnClick);
      }
      
      private function onPreBtnClick(param1:MouseEvent) : void
      {
         --this.m_currPage;
         this.upateCurrPage();
      }
      
      private function onNextBtnClick(param1:MouseEvent) : void
      {
         ++this.m_currPage;
         this.upateCurrPage();
      }
   }
}

