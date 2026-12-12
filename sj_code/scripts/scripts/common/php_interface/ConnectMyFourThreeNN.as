package common.php_interface
{
   import cfg.*;
   import com.adobe.serialization.json.JSON;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   
   public class ConnectMyFourThreeNN
   {
      
      public static var ms_Data:Object;
      
      public static var ms_LoginData:Object;
      
      private static var APP_ID:String = "kid_sjsj";
      
      private static var appId:int = 10007;
      
      private static var cltSecret:String = "3a16b749825811f34f279cc339b52473";
      
      public function ConnectMyFourThreeNN()
      {
         super();
      }
      
      public static function AskIsLogin(param1:Function) : void
      {
         var _loc2_:URLRequest = new URLRequest();
         var _loc3_:String = "http://api.kid.4399.com";
         var _loc4_:Number = new Date().getTime();
         var _loc5_:String = String(_loc4_).substring(0,10);
         var _loc6_:String = "passport";
         var _loc7_:String = "check";
         var _loc8_:String = ".json";
         var _loc9_:String = MD5.hash(_loc6_ + "|" + appId + "|" + cltSecret + "|" + _loc7_ + "|" + cltSecret + "|" + _loc5_);
         var _loc10_:String = "";
         _loc3_ += "/" + appId;
         _loc3_ += "/" + _loc6_;
         _loc3_ += "/" + _loc7_;
         _loc3_ += "/" + _loc4_;
         _loc3_ += _loc8_;
         _loc10_ += "&syn=" + _loc9_;
         _loc2_.url = _loc3_;
         _loc2_.data = _loc10_;
         _loc2_.method = URLRequestMethod.POST;
         var _loc11_:URLLoader = new URLLoader();
         _loc11_.load(_loc2_);
         _loc11_.addEventListener(Event.COMPLETE,param1);
         _loc11_.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         _loc11_.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         _loc11_.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         _loc11_.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         _loc11_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function AskUsernameAndPsw(param1:String, param2:String, param3:Function) : void
      {
         var _loc4_:URLRequest = null;
         var _loc5_:String = "http://api.kid.4399.com";
         var _loc6_:Number = new Date().getTime();
         var _loc7_:String = String(_loc6_).substring(0,10);
         var _loc8_:String = "user";
         var _loc9_:String = "login";
         var _loc10_:String = ".json";
         var _loc11_:String = MD5.hash(_loc8_ + "|" + appId + "|" + cltSecret + "|" + _loc9_ + "|" + cltSecret + "|" + _loc7_);
         _loc5_ += "/" + appId;
         _loc5_ += "/" + _loc8_;
         _loc5_ += "/" + _loc9_;
         _loc5_ += "/" + _loc6_;
         _loc5_ += _loc10_;
         _loc4_ = new URLRequest(_loc5_);
         _loc4_.data = "syn=" + _loc11_ + "&params[username]=" + encodeURIComponent(param1) + "&params[password]=" + encodeURIComponent(param2);
         _loc4_.method = URLRequestMethod.POST;
         var _loc12_:URLLoader = new URLLoader();
         _loc12_.load(_loc4_);
         _loc12_.addEventListener(Event.COMPLETE,param3);
         _loc12_.addEventListener(IOErrorEvent.IO_ERROR,param3);
         _loc12_.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         _loc12_.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         _loc12_.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         _loc12_.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         _loc12_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function AskToLogout(param1:Function) : void
      {
         var _loc2_:URLRequest = new URLRequest();
         var _loc3_:String = "http://api.kid.4399.com";
         var _loc4_:Number = new Date().getTime();
         var _loc5_:String = String(_loc4_).substring(0,10);
         var _loc6_:String = "user";
         var _loc7_:String = "logout";
         var _loc8_:String = ".json";
         var _loc9_:String = MD5.hash(_loc6_ + "|" + appId + "|" + cltSecret + "|" + _loc7_ + "|" + cltSecret + "|" + _loc5_);
         _loc3_ += "/" + appId;
         _loc3_ += "/" + _loc6_;
         _loc3_ += "/" + _loc7_;
         _loc3_ += "/" + _loc4_;
         _loc3_ += _loc8_;
         _loc2_.url = _loc3_;
         _loc2_.data = "syn=" + _loc9_;
         _loc2_.method = URLRequestMethod.POST;
         var _loc10_:URLLoader = new URLLoader();
         _loc10_.load(_loc2_);
         _loc10_.addEventListener(Event.COMPLETE,param1);
         _loc10_.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         _loc10_.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         _loc10_.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         _loc10_.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         _loc10_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function CheckUserName(param1:String, param2:Function) : void
      {
         if(CheckUserNameBySelf(param1) == false)
         {
            param2(null);
            return;
         }
         var _loc3_:URLRequest = new URLRequest();
         var _loc4_:String = "http://api.kid.4399.com";
         var _loc5_:Number = new Date().getTime();
         var _loc6_:String = String(_loc5_).substring(0,10);
         var _loc7_:String = "user";
         var _loc8_:String = "check";
         var _loc9_:String = ".json";
         var _loc10_:String = MD5.hash(_loc7_ + "|" + appId + "|" + cltSecret + "|" + _loc8_ + "|" + cltSecret + "|" + _loc6_);
         _loc4_ += "/" + appId;
         _loc4_ += "/" + _loc7_;
         _loc4_ += "/" + _loc8_;
         _loc4_ += "/" + _loc5_;
         _loc4_ += _loc9_;
         _loc3_.url = _loc4_;
         _loc3_.data = "syn=" + _loc10_ + "&params[username]=" + encodeURIComponent(param1);
         _loc3_.method = URLRequestMethod.POST;
         var _loc11_:URLLoader = new URLLoader();
         _loc11_.load(_loc3_);
         _loc11_.addEventListener(Event.COMPLETE,param2);
         _loc11_.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         _loc11_.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         _loc11_.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         _loc11_.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         _loc11_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      private static function CheckUserNameBySelf(param1:String) : Boolean
      {
         if(param1.length < 3)
         {
            return false;
         }
         return true;
      }
      
      public static function AskToReg(param1:Boolean, param2:Object, param3:Function) : void
      {
         var request:URLRequest;
         var strReg:String;
         var callId:Number;
         var time:String;
         var module:String;
         var format:String;
         var syn:String;
         var _data:String;
         var loader:URLLoader;
         var method:String = null;
         var _isAutoReg:Boolean = param1;
         var parm:Object = param2;
         var fnCallBack:Function = param3;
         if(!_isAutoReg)
         {
            if(CheckUserNameBySelf(parm["username"]) == false)
            {
               fnCallBack(null);
               return;
            }
         }
         if(parm["definepsw"] != parm["password"])
         {
            fnCallBack(null);
            return;
         }
         request = new URLRequest();
         strReg = "http://api.kid.4399.com";
         callId = new Date().getTime();
         time = String(callId).substring(0,10);
         module = "user";
         if(!_isAutoReg)
         {
            method = "register";
         }
         else
         {
            method = "autoRegister";
         }
         format = ".json";
         syn = MD5.hash(module + "|" + appId + "|" + cltSecret + "|" + method + "|" + cltSecret + "|" + time);
         _data = "";
         if(!_isAutoReg)
         {
            parm["username"] = parm["username"].toLowerCase();
            strReg += "/" + appId;
            strReg += "/" + module;
            strReg += "/" + method;
            strReg += "/" + callId;
            strReg += format;
            _data += "&syn=" + syn;
            _data += "&params[username]=" + encodeURIComponent(parm["username"]);
            _data += "&params[password]=" + encodeURIComponent(parm["password"]);
            _data += "&params[email]=" + parm["email"];
         }
         else
         {
            strReg += "/" + appId;
            strReg += "/" + module;
            strReg += "/" + method;
            strReg += "/" + callId;
            strReg += format;
            _data += "&syn=" + syn;
            _data += "&params[password]=" + encodeURIComponent(parm["password"]);
            _data += "&params[email]=" + parm["email"];
         }
         request.url = strReg;
         request.data = _data;
         request.method = URLRequestMethod.POST;
         loader = new URLLoader();
         try
         {
            loader.load(request);
         }
         catch(error:Error)
         {
         }
         loader.addEventListener(Event.COMPLETE,fnCallBack);
         loader.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function AskToFatigue(param1:Object, param2:Function) : void
      {
         var loader:URLLoader;
         var OnComplete:Function = null;
         var parm:Object = param1;
         var fnCall:Function = param2;
         OnComplete = function(param1:Event):void
         {
            var _loc2_:Object = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
            fnCall(_loc2_);
         };
         var request:URLRequest = new URLRequest();
         var strReg:String = "http://api.kid.4399.com";
         var callId:Number = new Date().getTime();
         var time:String = String(callId).substring(0,10);
         var module:String = "user";
         var method:String = "edit";
         var format:String = ".json";
         var syn:String = MD5.hash(module + "|" + appId + "|" + cltSecret + "|" + method + "|" + cltSecret + "|" + time);
         var _data:String = "";
         strReg += "/" + appId;
         strReg += "/" + module;
         strReg += "/" + method;
         strReg += "/" + callId;
         strReg += format;
         _data += "&syn=" + syn;
         _data += "&params[uid]=" + parm["uid"];
         _data += "&params[ic]=" + parm["card"];
         _data += "&params[rn]=" + encodeURIComponent(parm["truename"]);
         _data += "&params[returnLimit]=1";
         request.url = strReg;
         request.data = _data;
         request.method = URLRequestMethod.POST;
         loader = new URLLoader();
         loader.load(request);
         loader.addEventListener(Event.COMPLETE,OnComplete);
         loader.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function AskUserInfo(param1:uint, param2:Function) : void
      {
         var loader:URLLoader;
         var OnComplete:Function = null;
         var uid:uint = param1;
         var fnCall:Function = param2;
         OnComplete = function(param1:Event):void
         {
            var _loc2_:Object = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
            fnCall(_loc2_);
         };
         var request:URLRequest = new URLRequest();
         var strReg:String = "http://api.kid.4399.com";
         var callId:Number = new Date().getTime();
         var time:String = String(callId).substring(0,10);
         var module:String = "user";
         var method:String = "get";
         var format:String = ".json";
         var syn:String = MD5.hash(module + "|" + appId + "|" + cltSecret + "|" + method + "|" + cltSecret + "|" + time);
         var _data:String = "";
         strReg += "/" + appId;
         strReg += "/" + module;
         strReg += "/" + method;
         strReg += "/" + callId;
         strReg += format;
         _data += "&syn=" + syn;
         _data += "&params[uid]=" + uid;
         request.url = strReg;
         request.data = _data;
         request.method = URLRequestMethod.POST;
         loader = new URLLoader();
         loader.load(request);
         loader.addEventListener(Event.COMPLETE,OnComplete);
         loader.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function OnSecurityError(param1:SecurityErrorEvent) : void
      {
         (param1.target as URLLoader).removeEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function OnIoError(param1:IOErrorEvent) : void
      {
         (param1.target as URLLoader).removeEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         (param1.target as URLLoader).removeEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         (param1.target as URLLoader).removeEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         (param1.target as URLLoader).removeEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
      }
      
      public static function UpdateEmail(param1:uint, param2:String, param3:Function) : void
      {
         var loader:URLLoader;
         var OnComplete:Function = null;
         var uid:uint = param1;
         var email:String = param2;
         var fnCall:Function = param3;
         OnComplete = function(param1:Event):void
         {
            var _loc2_:Object = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
            fnCall(_loc2_);
         };
         var request:URLRequest = new URLRequest();
         var strReg:String = "http://api.kid.4399.com";
         var callId:Number = new Date().getTime();
         var time:String = String(callId).substring(0,10);
         var module:String = "user";
         var method:String = "edit";
         var format:String = ".json";
         var syn:String = MD5.hash(module + "|" + appId + "|" + cltSecret + "|" + method + "|" + cltSecret + "|" + time);
         var _data:String = "";
         strReg += "/" + appId;
         strReg += "/" + module;
         strReg += "/" + method;
         strReg += "/" + callId;
         strReg += format;
         _data += "&syn=" + syn;
         _data += "&params[uid]=" + uid;
         _data += "&params[em]=" + email;
         request.url = strReg;
         request.data = _data;
         request.method = URLRequestMethod.POST;
         loader = new URLLoader();
         loader.load(request);
         loader.addEventListener(Event.COMPLETE,OnComplete);
         loader.addEventListener(IOErrorEvent.IO_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.DISK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.NETWORK_ERROR,OnIoError);
         loader.addEventListener(IOErrorEvent.VERIFY_ERROR,OnIoError);
         loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,OnSecurityError);
      }
      
      public static function setUsersFcm(param1:String, param2:String, param3:Function) : void
      {
         var kLoader:URLLoader = null;
         var onSetFcmResult:Function = null;
         var onSetFcmFail:Function = null;
         var strRealName:String = param1;
         var strIDCard:String = param2;
         var fnCallback:Function = param3;
         kLoader = new URLLoader();
         onSetFcmResult = function(param1:Event):void
         {
            var _loc2_:String = kLoader.data;
            var _loc3_:Object = com.adobe.serialization.json.JSON.decode(_loc2_);
            fnCallback(_loc3_);
            kLoader.removeEventListener(Event.COMPLETE,onSetFcmResult);
            kLoader.removeEventListener(IOErrorEvent.IO_ERROR,onSetFcmFail);
            kLoader.removeEventListener(IOErrorEvent.DISK_ERROR,onSetFcmFail);
            kLoader.removeEventListener(IOErrorEvent.NETWORK_ERROR,onSetFcmFail);
            kLoader.removeEventListener(IOErrorEvent.VERIFY_ERROR,onSetFcmFail);
            kLoader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,onSetFcmFail);
            kLoader = null;
         };
         onSetFcmFail = function(param1:Event):void
         {
            kLoader.removeEventListener(Event.COMPLETE,onSetFcmResult);
            kLoader.removeEventListener(IOErrorEvent.IO_ERROR,onSetFcmFail);
            kLoader.removeEventListener(IOErrorEvent.DISK_ERROR,onSetFcmFail);
            kLoader.removeEventListener(IOErrorEvent.NETWORK_ERROR,onSetFcmFail);
            kLoader.removeEventListener(IOErrorEvent.VERIFY_ERROR,onSetFcmFail);
            kLoader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,onSetFcmFail);
            kLoader = null;
            fnCallback(null);
         };
         strRealName = encodeURIComponent(strRealName);
         strIDCard = encodeURIComponent(strIDCard);
         var strURL:String = "http://ptlogin.4399.com/ptlogin/setUsersFcm.do?realname=" + strRealName + "&idcard=" + strIDCard + "&appId=" + APP_ID;
         kLoader.addEventListener(Event.COMPLETE,onSetFcmResult);
         kLoader.addEventListener(IOErrorEvent.IO_ERROR,onSetFcmFail);
         kLoader.addEventListener(IOErrorEvent.DISK_ERROR,onSetFcmFail);
         kLoader.addEventListener(IOErrorEvent.NETWORK_ERROR,onSetFcmFail);
         kLoader.addEventListener(IOErrorEvent.VERIFY_ERROR,onSetFcmFail);
         kLoader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,onSetFcmFail);
         kLoader.load(new URLRequest(strURL));
      }
   }
}

