package utils
{
   import com.adobe.serialization.json.JSON;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestHeader;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   
   public class ReportErrorLogUtils
   {
      
      public function ReportErrorLogUtils()
      {
         super();
      }
      
      public static function send(param1:Array, param2:String) : void
      {
         var _loc3_:String = com.adobe.serialization.json.JSON.encode(param1);
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.json = _loc3_;
         var _loc5_:URLRequest = new URLRequest("http://log.catearsgame.com/game/bulk/" + param2);
         var _loc6_:String = ErrorMD5.hash(_loc3_ + "db43639a06d562bc195e923fc312d8d1");
         _loc5_.requestHeaders = new Array(new URLRequestHeader("Content-Type","application/x-ndjson"),new URLRequestHeader("gameCode","sjsj"),new URLRequestHeader("sign",_loc6_));
         _loc5_.data = _loc3_;
         _loc5_.method = URLRequestMethod.POST;
         var _loc7_:URLLoader = new URLLoader();
         _loc7_.addEventListener(Event.COMPLETE,onURLLoaderCompleteEvent);
         _loc7_.addEventListener(IOErrorEvent.IO_ERROR,onURLLoaderErrorEvent);
         _loc7_.addEventListener(IOErrorEvent.DISK_ERROR,onURLLoaderErrorEvent);
         _loc7_.addEventListener(IOErrorEvent.NETWORK_ERROR,onURLLoaderErrorEvent);
         _loc7_.addEventListener(IOErrorEvent.VERIFY_ERROR,onURLLoaderErrorEvent);
         _loc7_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,onURLLoaderErrorEvent);
         _loc7_.load(_loc5_);
      }
      
      public static function sendWar(param1:Array, param2:String) : void
      {
         var _loc3_:String = com.adobe.serialization.json.JSON.encode(param1);
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.json = _loc3_;
      }
      
      private static function onURLLoaderCompleteEvent(param1:Event) : void
      {
         var _loc2_:XML = new XML(param1.target.data);
      }
      
      private static function onURLLoaderErrorEvent(param1:Event) : void
      {
      }
   }
}

