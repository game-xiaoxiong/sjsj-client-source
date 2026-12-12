package com.unicom
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.system.Capabilities;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class UnicomRateCount
   {
      
      private static var m_instance:UnicomRateCount;
      
      public static const RECEIVE_4399_SERVER_OVER_TIME:int = 101;
      
      public static const CONNECT_4399_ERROR:int = 102;
      
      public static const CONNECT_4399_SERVER_OVER_TIME:int = 103;
      
      public static const CANNOT_CONNECT_LOGIN:int = 201;
      
      public static const CONNECT_LOGIN_OVER_TIME:int = 202;
      
      public static const LOGIN_USERNAME_CHECK_NOT_RETURN:int = 211;
      
      public static const LOGIN_ROLE_CREATE_CHECK_NOT_RETURN:int = 212;
      
      public static const LOGIN_LINE_CHECK_NOT_RETURN:int = 213;
      
      public static const CANNOT_CONNECT_SCENE:int = 301;
      
      public static const CONNECT_SCENE_OVER_TIME:int = 302;
      
      public static const SCENE_NOT_RETURN:int = 311;
      
      public static const SCENE_RETURN_ERROR:int = 312;
      
      public static const RES_LOADED_TO_ENTER_ERROR:int = 313;
      
      public static const NET_CLOSE_IN_SCENE:int = 401;
      
      public static const NET_CLOSE_IN_LOGIN:int = 402;
      
      public static const PING_PONG_OVER_TIME:int = 403;
      
      public static const REPEAT_LOGIN:int = 404;
      
      public static const LOAD_SCENE_OVER_TIME:int = 501;
      
      public static const SWITCH_SCENE_OVER_TIME:int = 502;
      
      public static const RECEIVE_MAP_URL_OVER_TIME:int = 503;
      
      public static const LOADER_FILE_FAILURE:int = 504;
      
      public static const LOADER_FILE_RELOAD_FAILURE:int = 505;
      
      public static const LOADER_FILE_RELOAD_SUCCED:int = 506;
      
      public static const BGP_LOGIN_TO_BGP:int = 601;
      
      public static const BGP_LOGIN_TO_ORIGIN_EXCEED_TWICE:int = 602;
      
      public static const BGP_LOGIN_TO_BGP_CONECT_SUCCED:int = 603;
      
      public static const BGP_LOGIN_TO_BGP_LOGIN_SUCCED:int = 604;
      
      public static const BGP_SCENE_TO_BGP:int = 701;
      
      public static const BGP_SCENE_TO_ORIGIN_EXCEED_TWICE:int = 702;
      
      public static const BGP_SCENE_TO_BGP_CONECT_SUCCED:int = 703;
      
      public static const BGP_SCENE_TO_BGP_LOGIN_SUCCED:int = 704;
      
      public static const TEST_EMPTY_PHP_LOADER:int = 801;
      
      public static const GAME_SPEED_SLOW:int = 901;
      
      public static const UNCAUGHT_EVENT:int = 902;
      
      public static const MEMORY_OUT_SIZE:int = 903;
      
      public static const USER_SUPER_SPEED:int = 1001;
      
      public var dOverTime:Number = 3000;
      
      public var dTimeLimitNoReturn:Number = 5000;
      
      public var m_timer:Timer;
      
      public var m_mapTimer:Object;
      
      private var m_strName:String;
      
      private var m_strHost:String;
      
      private var m_uiPort:uint;
      
      private var m_uid:uint;
      
      private var m_fCallBack:Function;
      
      private var m_fCallBackTimer:Function;
      
      public function UnicomRateCount(no:NoThing)
      {
         var strReg:String;
         var request:URLRequest;
         var loader:URLLoader;
         var iLastTime:Number = NaN;
         var OnComplete:Function = null;
         super();
         OnComplete = function(evt:Event):void
         {
            var delay:Number = getTimer() - iLastTime;
            trace(delay);
            if(delay > 2000)
            {
               SendNetErrorLog(TEST_EMPTY_PHP_LOADER,0,String(delay));
            }
         };
         this.m_strHost = "";
         this.m_uiPort = 0;
         this.m_timer = new Timer(30);
         this.m_timer.addEventListener(TimerEvent.TIMER,this.OnEveryTime);
         this.m_mapTimer = {};
         strReg = "http://link.wanwan4399.com/gwsjczai.php";
         request = new URLRequest(strReg);
         loader = new URLLoader();
         loader.addEventListener(Event.COMPLETE,OnComplete);
         loader.addEventListener(IOErrorEvent.IO_ERROR,this.OnIOERROR);
         loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.OnSecurityError);
         iLastTime = getTimer();
         loader.load(request);
      }
      
      public static function GetInstance(gameName:String = "") : UnicomRateCount
      {
         if(m_instance == null)
         {
            if(gameName == "")
            {
               return null;
            }
            m_instance = new UnicomRateCount(new NoThing());
            m_instance.m_strName = gameName;
         }
         return m_instance;
      }
      
      public function SetHostAndPort(host:String, port:uint) : void
      {
         this.m_strHost = host;
         this.m_uiPort = port;
      }
      
      public function SetUID(uid:uint) : void
      {
         this.m_uid = uid;
      }
      
      public function StopTimerByErrorCode(errorCode:uint) : Boolean
      {
         if(!this.m_mapTimer.hasOwnProperty(errorCode))
         {
            return false;
         }
         delete this.m_mapTimer[errorCode];
         this.CheckToRestTimer();
         return true;
      }
      
      public function SetTimerToSendError(errorCode:uint, host:String = "", port:uint = 0, delay:uint = 0, fun:Function = null, doc:String = "") : void
      {
         var errorObj:ERROR_TIMER = null;
         if(this.m_mapTimer.hasOwnProperty(errorCode))
         {
            return;
         }
         if(!this.m_timer.running)
         {
            this.m_timer.reset();
            this.m_timer.start();
            errorObj = new ERROR_TIMER();
            errorObj.uiErrorCode = errorCode;
            errorObj.strHost = host;
            errorObj.uiPort = port;
            errorObj.dDelay = delay == 0 ? this.dTimeLimitNoReturn : delay;
            errorObj.dStartTime = 0;
            errorObj.fCallBack = fun;
            errorObj.sDoc = doc;
            this.m_mapTimer[errorCode] = errorObj;
         }
         else
         {
            errorObj = new ERROR_TIMER();
            errorObj.uiErrorCode = errorCode;
            errorObj.strHost = host;
            errorObj.uiPort = port;
            errorObj.dDelay = delay == 0 ? this.dTimeLimitNoReturn : delay;
            errorObj.dStartTime = this.m_timer.currentCount * 30;
            errorObj.fCallBack = fun;
            errorObj.sDoc = doc;
            this.m_mapTimer[errorCode] = errorObj;
         }
      }
      
      private function OnEveryTime(evt:TimerEvent) : void
      {
         var code:String = null;
         var errorObj:ERROR_TIMER = null;
         var flag:Boolean = false;
         for(code in this.m_mapTimer)
         {
            flag = true;
            errorObj = this.m_mapTimer[code] as ERROR_TIMER;
            if(this.m_timer.currentCount * 30 >= errorObj.dStartTime + errorObj.dDelay)
            {
               if(errorObj.sDoc != "")
               {
                  this.SendNetErrorLog(errorObj.uiErrorCode,0,String(errorObj.dDelay) + "_" + errorObj.sDoc,errorObj.strHost,errorObj.uiPort,errorObj.fCallBack);
               }
               else
               {
                  this.SendNetErrorLog(errorObj.uiErrorCode,0,String(errorObj.dDelay),errorObj.strHost,errorObj.uiPort,errorObj.fCallBack);
               }
               delete this.m_mapTimer[code];
            }
         }
         if(!flag)
         {
            this.m_timer.stop();
         }
      }
      
      private function CheckToRestTimer() : void
      {
         var code:String = null;
         var flag:Boolean = false;
         for(code in this.m_mapTimer)
         {
            flag = true;
         }
         if(!flag)
         {
            this.m_timer.reset();
            this.m_timer.stop();
         }
      }
      
      public function SendNetErrorLog(errorCode:uint, uid:uint = 0, delay:String = "0", host:String = "", port:uint = 0, fun:Function = null) : void
      {
         var strNaviVersion:String;
         var strFlashVersion:String;
         var date:Date;
         var request:URLRequest;
         var strReg:String;
         var strPar:String;
         var loader:URLLoader;
         var Format:Function = function(num:Number):String
         {
            if(num > 9)
            {
               return String(num);
            }
            return "0" + num;
         };
         this.m_fCallBack = fun;
         strNaviVersion = "";
         strFlashVersion = "";
         date = new Date();
         request = new URLRequest();
         strReg = "http://link.wanwan4399.com/" + this.m_strName + "/?";
         strPar = "";
         strPar += "g=" + this.m_strName;
         strPar += "&s=" + (host == "" ? this.m_strHost : host);
         strPar += "&p=" + (port == 0 ? this.m_uiPort : port);
         strPar += "&b=" + strNaviVersion;
         strPar += "&f=" + Capabilities.version.replace(",",".");
         strPar += "&os=" + Capabilities.os;
         strPar += "&t=" + date.fullYear + "-" + Format(date.month + 1) + "-" + Format(date.date) + " " + Format(date.hours) + ":" + Format(date.minutes) + ":" + Format(date.seconds);
         strPar += "&c=" + errorCode;
         strPar += "&d=" + delay;
         strPar += "&u=" + (uid == 0 ? this.m_uid : uid);
         trace("联通率统计码:" + strReg + strPar);
         strPar = Base64.encode(strPar);
         request.url = strReg + "m=" + strPar;
         request.contentType = "application/x-form-urlencoding";
         request.method = URLRequestMethod.POST;
         trace("联通率统计码最终发送:" + request.url);
         loader = new URLLoader();
         loader.addEventListener(Event.COMPLETE,this.OnWirteLogCplt);
         loader.addEventListener(IOErrorEvent.IO_ERROR,this.OnIOERROR);
         loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.OnSecurityError);
         loader.load(request);
      }
      
      private function OnIOERROR(evt:IOErrorEvent) : void
      {
         if(Boolean(this.m_fCallBack))
         {
            this.m_fCallBack(evt.text);
         }
      }
      
      private function OnSecurityError(evt:SecurityErrorEvent) : void
      {
         if(Boolean(this.m_fCallBack))
         {
            this.m_fCallBack(evt.text);
         }
      }
      
      private function OnWirteLogCplt(evt:Event) : void
      {
         if(Boolean(this.m_fCallBack))
         {
            this.m_fCallBack(evt.target.data);
         }
         trace("发送错误码成功");
      }
   }
}

class NoThing
{
   
   public function NoThing()
   {
      super();
   }
}
