package utils
{
   import com.adobe.serialization.json.JSON;
   import data.GameData;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestHeader;
   import flash.net.URLVariables;
   import func.PKRace.PKMD5;
   
   public class ReportLogUtils
   {
      
      public function ReportLogUtils()
      {
         super();
      }
      
      public static function send(param1:Array, param2:String) : void
      {
         if(param1[0])
         {
            param1[0].pAcc = GameData.me.account.toString();
         }
         var _loc6_:String = com.adobe.serialization.json.JSON.encode(param1);
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.json = _loc6_;
         trace(_loc6_);
         var _loc3_:URLRequest = new URLRequest("http://log.catearsgame.com/game/bulk/" + param2);
         var _loc7_:String = PKMD5.hash(_loc6_ + "db43639a06d562bc195e923fc312d8d1");
         _loc3_.requestHeaders = new Array(new URLRequestHeader("Content-Type","application/x-ndjson"),new URLRequestHeader("gameCode","sjsj"),new URLRequestHeader("sign",_loc7_));
         _loc3_.data = _loc6_;
         _loc3_.method = "POST";
         var _loc5_:URLLoader = new URLLoader();
         _loc5_.addEventListener("complete",onURLLoaderCompleteEvent);
         _loc5_.addEventListener("ioError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("diskError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("networkError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("verifyError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("securityError",onURLLoaderErrorEvent);
         _loc5_.load(_loc3_);
      }
      
      public static function sendWar(param1:Array, param2:String) : void
      {
         var _loc4_:String = com.adobe.serialization.json.JSON.encode(param1);
         var _loc3_:URLVariables = new URLVariables();
         _loc3_.json = _loc4_;
         trace(_loc4_);
      }
      
      private static function onURLLoaderCompleteEvent(param1:Event) : void
      {
         var _loc2_:XML = new XML(param1.target.data);
         trace(_loc2_);
      }
      
      private static function onURLLoaderErrorEvent(param1:Event) : void
      {
         trace("onURLLoaderErrorEvent");
      }
   }
}

