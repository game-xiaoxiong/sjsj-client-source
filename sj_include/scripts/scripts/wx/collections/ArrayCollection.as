package wx.collections
{
   import flash.events.*;
   import flash.utils.getTimer;
   import wx.events.*;
   import wx.utils.*;
   
   public dynamic class ArrayCollection extends WxProxy implements IList
   {
      
      private var m_source:Array;
      
      private var m_dispatchEvents:int = 0;
      
      public function ArrayCollection(param1:Array = null)
      {
         super();
         this.disableEvents();
         this.source = param1;
         this.enableEvents();
      }
      
      public function get length() : uint
      {
         return Boolean(this.m_source) ? this.m_source.length : 0;
      }
      
      public function get source() : Array
      {
         return this.m_source;
      }
      
      public function set source(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:CollectionEvent = null;
         var _loc4_:int = getTimer();
         if(Boolean(this.m_source) && Boolean(this.m_source.length))
         {
            _loc3_ = int(this.m_source.length);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               this.stopTrackUpdates(this.m_source[_loc2_]);
               _loc2_++;
            }
         }
         _loc5_ = _loc4_;
         _loc4_ = getTimer();
         this.m_source = Boolean(param1) ? param1 : [];
         _loc3_ = int(this.m_source.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.startTrackUpdates(this.m_source[_loc2_]);
            _loc2_++;
         }
         _loc5_ = _loc4_;
         _loc4_ = getTimer();
         if(this.m_dispatchEvents == 0)
         {
            _loc6_ = new CollectionEvent(CollectionEvent.COLLECTION_CHANGE);
            _loc6_.kind = CollectionEventKind.RESET;
            dispatchEvent(_loc6_);
         }
         _loc5_ = _loc4_;
         _loc4_ = getTimer();
      }
      
      public function addItem(param1:Object) : void
      {
         this.addItemAt(param1,this.length);
      }
      
      public function addItemAt(param1:Object, param2:uint) : void
      {
         if(param2 > this.length)
         {
            throw new RangeError("下标越界");
         }
         this.m_source.splice(param2,0,param1);
         this.startTrackUpdates(param1);
         this.internalDispatchEvent(CollectionEventKind.ADD,param1,param2);
      }
      
      public function addAll(param1:IList) : void
      {
         this.addAllAt(param1,this.length);
      }
      
      public function addAllAt(param1:IList, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.length);
         while(_loc4_ < _loc3_)
         {
            this.addItemAt(param1.getItemAt(_loc4_),_loc4_ + param2);
            _loc4_++;
         }
      }
      
      public function removeItem(param1:Object) : Object
      {
         var _loc2_:int = this.getItemIndex(param1);
         var _loc3_:Boolean = _loc2_ >= 0;
         if(_loc3_)
         {
            this.removeItemAt(_loc2_);
         }
         return _loc3_;
      }
      
      public function removeItemAt(param1:uint) : Object
      {
         if(param1 < 0 || param1 >= this.length)
         {
            throw new RangeError("outOfBounds",[param1]);
         }
         var _loc2_:Object = this.source.splice(param1,1)[0];
         this.stopTrackUpdates(_loc2_);
         this.internalDispatchEvent(CollectionEventKind.REMOVE,_loc2_,param1);
         return _loc2_;
      }
      
      public function removeAllItem() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this.length > 0)
         {
            _loc1_ = int(this.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this.stopTrackUpdates(this.source[_loc2_]);
               _loc2_++;
            }
            this.source.splice(0,this.length);
            this.internalDispatchEvent(CollectionEventKind.RESET);
         }
      }
      
      public function getItemAt(param1:uint) : Object
      {
         if(param1 >= this.length)
         {
            return null;
         }
         return this.m_source[param1];
      }
      
      public function getItemIndex(param1:Object) : int
      {
         return ArrayUtil.getItemIndex(param1,this.source);
      }
      
      public function setItemAt(param1:Object, param2:int) : Object
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:PropertyChangeEvent = null;
         var _loc6_:CollectionEvent = null;
         if(param2 < 0 || param2 >= this.length)
         {
            throw new RangeError("outOfBounds",[param2]);
         }
         var _loc7_:Object = this.source[param2];
         this.source[param2] = param1;
         this.stopTrackUpdates(_loc7_);
         this.startTrackUpdates(param1);
         if(this.m_dispatchEvents == 0)
         {
            _loc3_ = hasEventListener(CollectionEvent.COLLECTION_CHANGE);
            _loc4_ = hasEventListener(PropertyChangeEvent.PROPERTY_CHANGE);
            if(_loc3_ || _loc4_)
            {
               _loc5_ = new PropertyChangeEvent(PropertyChangeEvent.PROPERTY_CHANGE);
               _loc5_.kind = PropertyChangeEventKind.UPDATE;
               _loc5_.oldValue = _loc7_;
               _loc5_.newValue = param1;
               _loc5_.property = param2;
            }
            if(_loc3_)
            {
               _loc6_ = new CollectionEvent(CollectionEvent.COLLECTION_CHANGE);
               _loc6_.kind = CollectionEventKind.REPLACE;
               _loc6_.location = param2;
               _loc6_.items.push(_loc5_);
               dispatchEvent(_loc6_);
            }
            if(_loc4_)
            {
               dispatchEvent(_loc5_);
            }
         }
         return _loc7_;
      }
      
      private function enableEvents() : void
      {
         this.m_dispatchEvents = 0;
      }
      
      private function disableEvents() : void
      {
         this.m_dispatchEvents = -1;
      }
      
      private function internalDispatchEvent(param1:String, param2:Object = null, param3:int = -1) : void
      {
         var _loc4_:CollectionEvent = null;
         var _loc5_:PropertyChangeEvent = null;
         if(this.m_dispatchEvents == 0)
         {
            if(hasEventListener(CollectionEvent.COLLECTION_CHANGE))
            {
               _loc4_ = new CollectionEvent(CollectionEvent.COLLECTION_CHANGE);
               _loc4_.kind = param1;
               _loc4_.items.push(param2);
               _loc4_.location = param3;
               dispatchEvent(_loc4_);
            }
            if(hasEventListener(PropertyChangeEvent.PROPERTY_CHANGE) && (param1 == CollectionEventKind.ADD || param1 == CollectionEventKind.REMOVE))
            {
               _loc5_ = new PropertyChangeEvent(PropertyChangeEvent.PROPERTY_CHANGE);
               _loc5_.property = param3;
               if(param1 == CollectionEventKind.ADD)
               {
                  _loc5_.newValue = param2;
               }
               else
               {
                  _loc5_.oldValue = param2;
               }
               dispatchEvent(_loc5_);
            }
         }
      }
      
      public function itemUpdated(param1:Object, param2:Object = null, param3:Object = null, param4:Object = null) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:PropertyChangeEvent = new PropertyChangeEvent(PropertyChangeEvent.PROPERTY_CHANGE);
         _loc5_.kind = PropertyChangeEventKind.UPDATE;
         _loc5_.source = param1;
         _loc5_.property = param4;
         _loc5_.oldValue = param2;
         _loc5_.newValue = param3;
         this.itemUpdateHandler(_loc5_);
      }
      
      protected function itemUpdateHandler(param1:PropertyChangeEvent) : void
      {
         var _loc2_:PropertyChangeEvent = null;
         var _loc3_:uint = 0;
         this.internalDispatchEvent(CollectionEventKind.UPDATE,param1);
         if(this.m_dispatchEvents == 0 && hasEventListener(PropertyChangeEvent.PROPERTY_CHANGE))
         {
            _loc2_ = PropertyChangeEvent(param1.clone());
            _loc3_ = uint(this.getItemIndex(param1.target));
            _loc2_.property = _loc3_.toString() + "." + param1.property;
            dispatchEvent(_loc2_);
         }
      }
      
      protected function startTrackUpdates(param1:Object) : void
      {
         if(Boolean(param1) && param1 is IEventDispatcher)
         {
            IEventDispatcher(param1).addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,this.itemUpdateHandler,false,0,true);
         }
      }
      
      protected function stopTrackUpdates(param1:Object) : void
      {
         if(Boolean(param1) && param1 is IEventDispatcher)
         {
            IEventDispatcher(param1).removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,this.itemUpdateHandler);
         }
      }
   }
}

