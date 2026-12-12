package risk.common
{
   import com.adobe.crypto.MD5;
   import com.adobe.serialization.json.JSON;
   import com.adobe.serialization.json.JSONParseError;
   import data.ServerList;
   import flash.events.Event;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import net.protocol.logon.Send;
   import utils.DateManage;
   import utils.HashMap;
   
   public class RiskCommonRequest
   {
      
      private static var g_instance:RiskCommonRequest;
      
      public function RiskCommonRequest()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : RiskCommonRequest
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new RiskCommonRequest();
         return g_instance;
      }
      
      public function request(param1:String, param2:HashMap, param3:Function, param4:Function, param5:Boolean = false) : void
      {
         var gameCode:String;
         var now:Date;
         var timestamp:Number;
         var _data:String;
         var api2_url:String;
         var api2_secret_key:String;
         var api2_app:String;
         var content:String;
         var key:String;
         var fnComplete:Function;
         var fnError:Function;
         var loader:URLLoader;
         var url:String = param1;
         var map:HashMap = param2;
         var fnCallBack:Function = param3;
         var fnErrorCallback:Function = param4;
         var isChat:Boolean = param5;
         var request:URLRequest = new URLRequest();
         var lineId:int = int(ServerList.lineId);
         var lineStr:String = ServerList.lineStr;
         map.put("server_id",lineId + "");
         map.put("server_name",lineStr);
         gameCode = "sjsj";
         map.put("game_code",gameCode);
         now = DateManage.getInstance().getTime();
         timestamp = now.time / 1000;
         map.put("timestamp",timestamp + "");
         _data = "";
         api2_url = "https://wo.webgame138.com/test/matchService.do";
         api2_secret_key = "4fdfc02fc579bdfc446432a5fb2ac20a";
         api2_app = "sjsj";
         content = map.getValue("content");
         key = getMD5WithUTF8(api2_secret_key + content);
         url = api2_url + "?toCheck=" + encodeURIComponent(content) + "&app=" + api2_app + "&byPinyin=false&sig=" + key;
         trace("risk...response...urssssssssl" + url);
         request.url = url;
         request.method = "POST";
         fnComplete = function(param1:HashMap):Function
         {
            var map:HashMap = param1;
            return function(param1:Event):void
            {
               var _loc2_:Object = null;
               var _loc3_:Object = null;
               var _loc9_:String = null;
               var _loc5_:int = 0;
               var _loc7_:Array = null;
               var _loc8_:String = null;
               var _loc6_:String = URLLoader(param1.target).data;
               trace("risk...response..." + _loc6_);
               try
               {
                  _loc3_ = {};
                  _loc2_ = com.adobe.serialization.json.JSON.decode(_loc6_);
                  _loc9_ = map.getValue("content");
                  _loc5_ = 0;
                  for(var _loc4_:String in _loc2_)
                  {
                     _loc7_ = _loc4_.split(":");
                     _loc8_ = "";
                     if(_loc7_)
                     {
                        _loc5_ = -1;
                        _loc9_ = replaceCharsAtIndices(_loc9_,_loc7_[0],_loc7_[1],"*");
                     }
                  }
                  _loc3_["content"] = _loc9_;
                  _loc3_["code"] = _loc5_;
                  Send.sign = "";
                  Send.timestamp = map.getValue("timestamp");
                  if(_loc9_ && (_loc9_.indexOf("拉萨") >= 0 || _loc9_.indexOf("澳门") >= 0))
                  {
                     _loc5_ = 1;
                  }
                  if(_loc5_ != 0)
                  {
                     fnErrorCallback();
                  }
                  else
                  {
                     fnCallBack(_loc3_);
                  }
               }
               catch(err:JSONParseError)
               {
               }
            };
         };
         fnError = function(param1:*):void
         {
            var _loc2_:String = "";
            if(param1 is SecurityErrorEvent)
            {
               _loc2_ += "SecurityError " + SecurityErrorEvent(param1).text;
            }
         };
         loader = new URLLoader();
         loader.load(request);
         loader.addEventListener("complete",fnComplete(map));
         loader.addEventListener("ioError",fnError);
         loader.addEventListener("diskError",fnError);
         loader.addEventListener("networkError",fnError);
         loader.addEventListener("verifyError",fnError);
         loader.addEventListener("securityError",fnError);
      }
      
      private function getMD5WithUTF8(param1:String) : String
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUTFBytes(param1);
         return MD5.hashBytes(_loc2_);
      }
      
      private function replaceCharsAtIndices(param1:String, param2:int, param3:int, param4:String) : String
      {
         var _loc5_:int = 0;
         var _loc6_:Array = param1.split("");
         _loc5_ = param2;
         while(_loc5_ <= param3)
         {
            _loc6_[_loc5_] = param4;
            _loc5_++;
         }
         return _loc6_.join("");
      }
   }
}

