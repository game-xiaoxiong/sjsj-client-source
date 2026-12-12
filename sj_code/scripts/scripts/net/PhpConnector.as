package net
{
   import com.adobe.serialization.json.JSON;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   
   public class PhpConnector
   {
      
      private var m_callback:Function;
      
      public function PhpConnector(param1:String, param2:URLVariables, param3:Function)
      {
         super();
         this.m_callback = param3;
         var _loc4_:URLRequest = new URLRequest(param1);
         _loc4_.data = param2;
         _loc4_.method = URLRequestMethod.POST;
         var _loc5_:URLLoader = new URLLoader();
         _loc5_.addEventListener(Event.COMPLETE,this.onComplete);
         _loc5_.addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         _loc5_.addEventListener(IOErrorEvent.DISK_ERROR,this.onIoError);
         _loc5_.addEventListener(IOErrorEvent.NETWORK_ERROR,this.onIoError);
         _loc5_.addEventListener(IOErrorEvent.VERIFY_ERROR,this.onIoError);
         _loc5_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         _loc5_.load(_loc4_);
      }
      
      private function onComplete(param1:Event) : void
      {
         var _result:Object = null;
         var evt:Event = param1;
         var _urlLoader:URLLoader = evt.target as URLLoader;
         this.removeLoader(_urlLoader);
         try
         {
            _result = com.adobe.serialization.json.JSON.decode(_urlLoader.data,false);
            this.m_callback(_result);
         }
         catch(err:Error)
         {
         }
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         this.removeLoader(param1.target as URLLoader);
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         this.removeLoader(param1.target as URLLoader);
      }
      
      private function removeLoader(param1:URLLoader) : void
      {
         param1.removeEventListener(Event.COMPLETE,this.onComplete);
         param1.removeEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         param1.removeEventListener(IOErrorEvent.DISK_ERROR,this.onIoError);
         param1.removeEventListener(IOErrorEvent.NETWORK_ERROR,this.onIoError);
         param1.removeEventListener(IOErrorEvent.VERIFY_ERROR,this.onIoError);
         param1.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
      }
   }
}

