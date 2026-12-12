package wx.component
{
   import flash.display.*;
   import flash.events.*;
   import wx.*;
   import wx.collections.*;
   import wx.component.supportClasses.*;
   import wx.core.*;
   import wx.events.*;
   
   public class DataGroup extends GroupBase
   {
      
      private var indexToRenderer:Array = [];
      
      private var _dataProvider:ArrayCollection;
      
      private var dataProviderChanged:Boolean = false;
      
      private var _itemRenderer:IFactory;
      
      private var selectedItemRenderer:ISelectable;
      
      private var renderersBeingUpdated:Boolean = false;
      
      private var _selectedIndex:int;
      
      private var _selectedItem:Object;
      
      public function DataGroup()
      {
         super();
      }
      
      public function get dataProvider() : ArrayCollection
      {
         return this._dataProvider;
      }
      
      public function set dataProvider(param1:ArrayCollection) : void
      {
         this.removeDataProviderListener();
         this.dataProviderChanged = true;
         this._dataProvider = param1;
         this.addDataProviderListener();
         invalidateProperties();
      }
      
      public function get itemRenderer() : IFactory
      {
         return this._itemRenderer;
      }
      
      public function set itemRenderer(param1:IFactory) : void
      {
         this._itemRenderer = param1;
      }
      
      public function lyoutDisplayList() : void
      {
         invalidateDisplayList();
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.dataProviderChanged)
         {
            this.dataProviderChanged = false;
            this.createItemRenderers();
            invalidateDisplayList();
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         if(param1 > 0 && param1 <= this.indexToRenderer.length)
         {
            this._selectedIndex = param1;
            this._selectedItem = this._dataProvider.getItemAt(param1 - 1);
            if(this.indexToRenderer[param1 - 1] is ISelectable)
            {
               ISelectable(this.indexToRenderer[param1 - 1]).selected = true;
            }
         }
      }
      
      public function get selectedItem() : Object
      {
         return this._selectedItem;
      }
      
      public function set selectedItem(param1:Object) : void
      {
         this._selectedItem = param1;
         var _loc2_:int = Boolean(this._dataProvider) ? int(this._dataProvider.getItemIndex(param1)) : -1;
         if(_loc2_ != -1)
         {
            this.selectedIndex = _loc2_;
         }
      }
      
      private function createItemRenderers() : void
      {
         var _loc2_:int = 0;
         this.removeAllItemRenderers();
         if(!this._dataProvider || this.dataProvider.length == 0)
         {
            return;
         }
         if(this.itemRenderer == null)
         {
            return;
         }
         var _loc1_:int = int(this._dataProvider.length);
         while(_loc2_ < _loc1_)
         {
            this.itemAdded(this._dataProvider.getItemAt(_loc2_),_loc2_);
            _loc2_++;
         }
      }
      
      private function removeAllItemRenderers() : void
      {
         if(this.indexToRenderer.length == 0)
         {
            return;
         }
         removeAllElements();
         this.indexToRenderer.length = 0;
      }
      
      private function dataProvider_collectionChangeHandler(param1:CollectionEvent) : void
      {
         switch(param1.kind)
         {
            case CollectionEventKind.ADD:
               this.adjustAfterAdd(param1.items,param1.location);
               break;
            case CollectionEventKind.REMOVE:
               this.adjustAfterRemove(param1.items,param1.location);
               break;
            case CollectionEventKind.UPDATE:
               this.updateItem(param1);
               break;
            case CollectionEventKind.RESET:
               this.dataProvider = ArrayCollection(param1.target);
               break;
            case CollectionEventKind.REPLACE:
               this.adjustAfterReplace(param1.items,param1.location);
         }
      }
      
      override public function getElementAt(param1:int) : DisplayObject
      {
         if(param1 < 0 || this.dataProvider == null || param1 >= this.dataProvider.length)
         {
            return null;
         }
         return this.indexToRenderer[param1];
      }
      
      override public function getElementIndex(param1:DisplayObject) : int
      {
         if(this.dataProvider == null || param1 == null)
         {
            return -1;
         }
         return this.indexToRenderer.indexOf(param1);
      }
      
      private function itemClick_handler(param1:MouseEvent) : void
      {
         var _loc2_:ItemClickEvent = null;
         var _loc3_:InteractiveObject = InteractiveObject(param1.currentTarget);
         var _loc4_:int = this.indexToRenderer.indexOf(_loc3_);
         this._selectedIndex = _loc4_;
         this._selectedItem = this.dataProvider.getItemAt(_loc4_);
         if(_loc3_ is ISelectable)
         {
            if(Boolean(this.selectedItemRenderer))
            {
               this.selectedItemRenderer.selected = false;
            }
            this.selectedItemRenderer = ISelectable(_loc3_);
            this.selectedItemRenderer.selected = true;
         }
         if(hasEventListener(ItemClickEvent.ITEM_CLICK))
         {
            _loc2_ = new ItemClickEvent(ItemClickEvent.ITEM_CLICK);
            _loc2_.relatedObject = _loc3_;
            if(_loc3_ is ILabel)
            {
               _loc2_.label = (_loc3_ as ILabel).label;
            }
            else
            {
               _loc2_.label = "  ";
            }
            _loc2_.index = _loc4_ + 1;
            _loc2_.item = this._selectedItem;
            dispatchEvent(_loc2_);
         }
      }
      
      private function addItemRendererToDisplayList(param1:DisplayObject, param2:int = -1) : void
      {
         addElementAt(param1,param2);
         invalidateDisplayList();
      }
      
      private function setUpItemRenderer(param1:DisplayObject, param2:int, param3:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.renderersBeingUpdated = true;
         if(param1 is IDataRenderer)
         {
            IDataRenderer(param1).data = param3;
         }
         this.renderersBeingUpdated = false;
      }
      
      private function addDataProviderListener() : void
      {
         if(Boolean(this._dataProvider))
         {
            this._dataProvider.addEventListener(CollectionEvent.COLLECTION_CHANGE,this.dataProvider_collectionChangeHandler,false,0,true);
         }
      }
      
      private function removeDataProviderListener() : void
      {
         if(Boolean(this._dataProvider))
         {
            this._dataProvider.removeEventListener(CollectionEvent.COLLECTION_CHANGE,this.dataProvider_collectionChangeHandler);
         }
      }
      
      private function itemAdded(param1:Object, param2:int) : void
      {
         var _loc3_:UIComponent = this._itemRenderer.newInstance();
         _loc3_.owner = this;
         this.indexToRenderer.splice(param2,0,_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.itemClick_handler);
         this.setUpItemRenderer(_loc3_,param2,param1);
         this.addItemRendererToDisplayList(_loc3_,param2);
      }
      
      private function itemRemoved(param1:Object, param2:int) : void
      {
         UIComponent(this.indexToRenderer[param2]).owner = null;
         UIComponent(this.indexToRenderer[param2]).removeEventListener(MouseEvent.CLICK,this.itemClick_handler);
         if(this.indexToRenderer.length > param2)
         {
            this.indexToRenderer.splice(param2,1);
         }
         removeElementAt(param2);
         invalidateDisplayList();
      }
      
      private function adjustAfterAdd(param1:Array, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.length);
         while(_loc4_ < _loc3_)
         {
            this.itemAdded(param1[_loc4_],param2 + _loc4_);
            _loc4_++;
         }
      }
      
      private function adjustAfterRemove(param1:Array, param2:int) : void
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:int = _loc3_ - 1;
         while(_loc4_ >= 0)
         {
            this.itemRemoved(param1[_loc4_],param2 + _loc4_);
            _loc4_--;
         }
      }
      
      private function updateItem(param1:CollectionEvent) : void
      {
         var _loc2_:PropertyChangeEvent = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:UIComponent = null;
         var _loc6_:int = 0;
         if(this.renderersBeingUpdated)
         {
            return;
         }
         while(_loc6_ < param1.items.length)
         {
            _loc2_ = param1.items[_loc6_];
            _loc3_ = _loc2_.source;
            if(Boolean(_loc2_))
            {
               _loc4_ = int(this.dataProvider.getItemIndex(_loc3_));
               _loc5_ = this.indexToRenderer[_loc4_];
               if(_loc3_.hasOwnProperty(_loc2_.property))
               {
                  _loc3_[_loc2_.property] = _loc2_.newValue;
               }
               this.setUpItemRenderer(_loc5_,_loc4_,_loc2_.source);
            }
            _loc6_++;
         }
      }
      
      private function adjustAfterReplace(param1:Array, param2:int) : void
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:int = _loc3_ - 1;
         while(_loc4_ >= 0)
         {
            this.itemRemoved(param1[_loc4_].oldValue,param2 + _loc4_);
            _loc4_--;
         }
         _loc4_ = _loc3_ - 1;
         while(_loc4_ >= 0)
         {
            this.itemAdded(param1[_loc4_].newValue,param2);
            _loc4_--;
         }
      }
   }
}

