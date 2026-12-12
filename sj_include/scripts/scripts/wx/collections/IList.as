package wx.collections
{
   import flash.events.IEventDispatcher;
   
   public interface IList extends IEventDispatcher
   {
      
      function get length() : uint;
      
      function addAll(param1:IList) : void;
      
      function addAllAt(param1:IList, param2:int) : void;
      
      function addItem(param1:Object) : void;
      
      function addItemAt(param1:Object, param2:uint) : void;
      
      function removeItem(param1:Object) : Object;
      
      function removeItemAt(param1:uint) : Object;
      
      function removeAllItem() : void;
      
      function getItemAt(param1:uint) : Object;
      
      function getItemIndex(param1:Object) : int;
      
      function setItemAt(param1:Object, param2:int) : Object;
   }
}

