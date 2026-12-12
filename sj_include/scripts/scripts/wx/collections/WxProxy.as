package wx.collections
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   public dynamic class WxProxy extends Proxy implements IEventDispatcher
   {
      
      private var dispatcher:EventDispatcher;
      
      public function WxProxy()
      {
         super();
         this.dispatcher = new EventDispatcher(this);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         this.dispatcher.addEventListener(param1,param2,param3,param4);
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return this.dispatcher.dispatchEvent(param1);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return this.dispatcher.hasEventListener(param1);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         this.dispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return this.dispatcher.willTrigger(param1);
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         var index:*;
         var name:* = param1;
         var n:* = NaN;
         var message:* = null;
         if(name is QName)
         {
            name = name.localName;
         }
         index = -1;
         try
         {
            n = parseInt(String(name));
            if(!isNaN(n))
            {
               index = int(n);
            }
         }
         catch(e:Error)
         {
         }
         if(index == -1)
         {
            message = "collections" + "unknownProperty" + [name];
            throw new Error(message);
         }
         return this.getItemAt(index);
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         var index:*;
         var name:* = param1;
         var value:* = param2;
         var n:* = NaN;
         var message:* = null;
         if(name is QName)
         {
            name = name.localName;
         }
         index = -1;
         try
         {
            n = parseInt(String(name));
            if(!isNaN(n))
            {
               index = int(n);
            }
         }
         catch(e:Error)
         {
         }
         if(index == -1)
         {
            message = "collections" + "unknownProperty" + [name];
            throw new Error(message);
         }
         this.setItemAt(value,index);
      }
      
      override flash_proxy function hasProperty(param1:*) : Boolean
      {
         var index:*;
         var name:* = param1;
         var n:* = NaN;
         if(name is QName)
         {
            name = name.localName;
         }
         index = -1;
         try
         {
            n = parseInt(String(name));
            if(!isNaN(n))
            {
               index = int(n);
            }
         }
         catch(e:Error)
         {
         }
         if(index == -1)
         {
            return false;
         }
         return index >= 0 && index < this.length;
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         return param1 < this.length ? int(param1 + 1) : 0;
      }
      
      override flash_proxy function nextName(param1:int) : String
      {
         return (param1 - 1).toString();
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         return this.getItemAt(param1 - 1);
      }
      
      override flash_proxy function callProperty(param1:*, ... rest) : *
      {
         return null;
      }
   }
}

