package wx.component
{
   import flash.events.*;
   import ui.skin.*;
   import wx.core.*;
   import wx.events.*;
   
   public class TabBar extends UIComponent
   {
      
      protected var buttons:Array;
      
      private var hGap:int = 2;
      
      private var _dataProvider:Array;
      
      private var dataProviderChanged:Boolean = false;
      
      private var _selectedItem:Button;
      
      private var selectedItemChange:Boolean = false;
      
      private var _selectedIndex:int;
      
      private var selectedIndexChange:Boolean = false;
      
      private var _defaultSelectedIndex:int;
      
      private var defaultSelectedIndexChange:Boolean = false;
      
      private var buttonClass:Class;
      
      private var labelFunction:Function;
      
      private var labelField:String = "label";
      
      public var textColor:uint = 16777215;
      
      public var textRollOverColor:uint = 16777215;
      
      public var textSelectedColor:uint = 16776960;
      
      public var overTab:Boolean = false;
      
      public var overWidth:int = 3;
      
      public function TabBar()
      {
         super();
         this.buttonClass = Button;
         this.dataProvider = [];
         this.buttons = [];
      }
      
      public function get dataProvider() : Array
      {
         return this._dataProvider;
      }
      
      public function set dataProvider(param1:Array) : void
      {
         this._dataProvider = param1;
         this.dataProviderChanged = true;
         invalidateProperties();
      }
      
      public function get selectedItem() : Button
      {
         return this._selectedItem;
      }
      
      public function set selectedItem(param1:Button) : void
      {
         this.setNewSelectItem(this._selectedItem,param1);
         this.selectedItemChange = true;
         invalidateProperties();
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         this._selectedIndex = param1;
         this.selectedIndexChange = true;
         invalidateProperties();
      }
      
      public function get defaultSelectedIndex() : int
      {
         return this._defaultSelectedIndex;
      }
      
      public function set defaultSelectedIndex(param1:int) : void
      {
         this._defaultSelectedIndex = param1;
         this._selectedIndex = param1;
         this.defaultSelectedIndexChange = true;
         invalidateProperties();
      }
      
      public function setBtnSkin(param1:Function) : void
      {
         var _loc2_:Button = null;
         var _loc3_:int = 0;
         if(!this.buttons)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < this.buttons.length)
         {
            _loc2_ = this.buttons[_loc3_] as Button;
            _loc2_.skin = null;
            _loc2_.skin = param1();
            _loc3_++;
         }
         invalidateSize();
         invalidateDisplayList();
      }
      
      public function setButtonType(param1:Class) : void
      {
         this.buttonClass = param1;
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Button = null;
         var _loc3_:Button = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super.commitProperties();
         if(this.dataProviderChanged)
         {
            this.dataProviderChanged = false;
            while(Boolean(this.buttons) && this.buttons.length > 0)
            {
               _loc2_ = this.buttons.pop();
               removeChild(_loc2_);
            }
            _loc1_ = 0;
            while(_loc1_ < this._dataProvider.length)
            {
               _loc3_ = new this.buttonClass();
               _loc3_.skin = TabButtonSkin;
               _loc3_.textColor = this.textColor;
               _loc3_.textRollOverColor = this.textRollOverColor;
               _loc3_.textSelectedColor = this.textSelectedColor;
               _loc3_.labelText = this.itemToLabel(this._dataProvider[_loc1_]);
               _loc3_.addEventListener(MouseEvent.CLICK,this.btn_clickHandler);
               this.buttons.push(_loc3_);
               addChild(_loc3_);
               _loc1_++;
            }
            if(this.overTab)
            {
               _loc4_ = getChildIndex(this.buttons[0]);
               _loc4_ = _loc4_ + this._dataProvider.length - 1;
               setChildIndex(this.buttons[0],_loc4_);
               _loc5_ = 1;
               while(_loc5_ < this._dataProvider.length)
               {
                  setChildIndex(this.buttons[_loc5_],--_loc4_);
                  _loc5_++;
               }
               this._selectedItem = this.buttons[0];
            }
            invalidateSize();
            invalidateDisplayList();
         }
         if(this.selectedItemChange)
         {
            this.selectedItemChange = false;
            this._selectedItem = this._selectedItem;
            this._selectedIndex = this.buttons.indexOf(this._selectedItem) + 1;
            this.resetSelected();
         }
         if(this.selectedIndexChange && this._selectedIndex <= this.buttons.length && this._selectedIndex > 0)
         {
            this.selectedIndexChange = false;
            this._selectedIndex = this._selectedIndex;
            this.setNewSelectItem(this._selectedItem,this.buttons[this._selectedIndex - 1]);
            this.resetSelected();
            this.dispatchItemEvent();
         }
         if(this.defaultSelectedIndexChange && this._defaultSelectedIndex <= this.buttons.length && this._defaultSelectedIndex > 0)
         {
            this.defaultSelectedIndexChange = false;
            this._selectedIndex = this._defaultSelectedIndex;
            this.setNewSelectItem(this._selectedItem,this.buttons[this._selectedIndex - 1]);
            this.resetSelected();
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(Boolean(this.buttons) && this.buttons.length > 0)
         {
            measuredWidth = Button(this.buttons[0]).width * this.buttons.length;
            measuredHeight = Button(this.buttons[0]).height;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Button = null;
         var _loc4_:int = 0;
         super.updateDisplayList(param1,param2);
         if(!this.buttons)
         {
            return;
         }
         var _loc5_:int = 0;
         while(_loc5_ < this.buttons.length)
         {
            _loc3_ = this.buttons[_loc5_] as Button;
            _loc3_.x = _loc4_;
            if(this.overTab)
            {
               _loc4_ = _loc4_ + _loc3_.width - this.overWidth;
            }
            else
            {
               _loc4_ = _loc4_ + _loc3_.width + 2;
            }
            _loc5_++;
         }
      }
      
      public function setButtonSize(param1:int, param2:int) : void
      {
         var _loc3_:Button = null;
         for each(_loc3_ in this.buttons)
         {
            _loc3_.setActualSize(param1,param2);
         }
         invalidateSize();
         invalidateDisplayList();
      }
      
      private function itemToLabel(param1:Object) : String
      {
         var _arg1:Object = param1;
         var data:* = _arg1;
         if(data == null)
         {
            return " ";
         }
         if(this.labelFunction != null)
         {
            return this.labelFunction(data);
         }
         if(data is XML)
         {
            try
            {
               if(data[this.labelField].length() != 0)
               {
                  data = data[this.labelField];
               }
            }
            catch(e:Error)
            {
            }
         }
         else if(data is Object)
         {
            try
            {
               if(data[this.labelField] != null)
               {
                  data = data[this.labelField];
               }
            }
            catch(e:Error)
            {
            }
         }
         if(data is String)
         {
            return String(data);
         }
         try
         {
            return data.toString();
         }
         catch(e:Error)
         {
         }
         return " ";
      }
      
      private function setNewSelectItem(param1:Button, param2:Button) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this.overTab && Boolean(param2))
         {
            _loc3_ = 0;
            while(_loc3_ < this._dataProvider.length)
            {
               setChildIndex(this.buttons[_loc3_],this._dataProvider.length - _loc3_ - 1);
               _loc3_++;
            }
            _loc4_ = this.buttons.indexOf(param2);
            if(_loc4_ > 0)
            {
               swapChildrenAt(this._dataProvider.length - _loc4_ - 1,this._dataProvider.length - _loc4_);
            }
         }
         this._selectedItem = param2;
      }
      
      private function btn_clickHandler(param1:MouseEvent) : void
      {
         if(this._selectedItem == Button(param1.currentTarget))
         {
            return;
         }
         this.setNewSelectItem(this._selectedItem,param1.currentTarget as Button);
         this._selectedIndex = this.buttons.indexOf(this._selectedItem) + 1;
         this.resetSelected();
         this.dispatchItemEvent();
      }
      
      private function resetSelected() : void
      {
         var _loc1_:Button = null;
         for each(_loc1_ in this.buttons)
         {
            _loc1_.selected = _loc1_ == this._selectedItem ? true : false;
         }
      }
      
      private function dispatchItemEvent() : void
      {
         var _loc1_:ItemClickEvent = new ItemClickEvent(ItemClickEvent.ITEM_CLICK);
         _loc1_.index = this._selectedIndex;
         _loc1_.label = this._selectedItem.labelText;
         _loc1_.relatedObject = this._selectedItem;
         _loc1_.item = this._dataProvider[this._selectedIndex - 1];
         dispatchEvent(_loc1_);
      }
   }
}

