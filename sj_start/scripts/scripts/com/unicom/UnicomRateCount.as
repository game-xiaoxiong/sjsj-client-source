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
      
      public function UnicomRateCount(param1:NoThing)
      {
         var strReg:String;
         var request:URLRequest;
         var loader:URLLoader;
         var iLastTime:Number = NaN;
         var OnComplete:Function = null;
         var no:NoThing = param1;
         super();
         OnComplete = function(param1:Event):void
         {
            var _loc2_:Number = getTimer() - iLastTime;
            trace(_loc2_);
            if(_loc2_ > 2000)
            {
               SendNetErrorLog(TEST_EMPTY_PHP_LOADER,0,String(_loc2_));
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
      
      public static function GetInstance(param1:String = "") : UnicomRateCount
      {
         if(m_instance == null)
         {
            if(param1 == "")
            {
               return null;
            }
            m_instance = new UnicomRateCount(new NoThing());
            m_instance.m_strName = param1;
         }
         return m_instance;
      }
      
      public function SetHostAndPort(param1:String, param2:uint) : void
      {
         this.m_strHost = param1;
         this.m_uiPort = param2;
      }
      
      public function SetUID(param1:uint) : void
      {
         this.m_uid = param1;
      }
      
      public function StopTimerByErrorCode(param1:uint) : Boolean
      {
         if(!this.m_mapTimer.hasOwnProperty(param1))
         {
            return false;
         }
         delete this.m_mapTimer[param1];
         this.CheckToRestTimer();
         return true;
      }
      
      public function SetTimerToSendError(param1:uint, param2:String = "", param3:uint = 0, param4:uint = 0, param5:Function = null, param6:String = "") : void
      {
         var _loc7_:ERROR_TIMER = null;
         if(this.m_mapTimer.hasOwnProperty(param1))
         {
            return;
         }
         if(!this.m_timer.running)
         {
            this.m_timer.reset();
            this.m_timer.start();
            _loc7_ = new ERROR_TIMER();
            _loc7_.uiErrorCode = param1;
            _loc7_.strHost = param2;
            _loc7_.uiPort = param3;
            _loc7_.dDelay = param4 == 0 ? this.dTimeLimitNoReturn : param4;
            _loc7_.dStartTime = 0;
            _loc7_.fCallBack = param5;
            _loc7_.sDoc = param6;
            this.m_mapTimer[param1] = _loc7_;
         }
         else
         {
            _loc7_ = new ERROR_TIMER();
            _loc7_.uiErrorCode = param1;
            _loc7_.strHost = param2;
            _loc7_.uiPort = param3;
            _loc7_.dDelay = param4 == 0 ? this.dTimeLimitNoReturn : param4;
            _loc7_.dStartTime = this.m_timer.currentCount * 30;
            _loc7_.fCallBack = param5;
            _loc7_.sDoc = param6;
            this.m_mapTimer[param1] = _loc7_;
         }
      }
      
      private function OnEveryTime(param1:TimerEvent) : void
      {
         var _loc2_:String = null;
         var _loc4_:ERROR_TIMER = null;
         var _loc3_:Boolean = false;
         for(_loc2_ in this.m_mapTimer)
         {
            _loc3_ = true;
            _loc4_ = this.m_mapTimer[_loc2_] as ERROR_TIMER;
            if(this.m_timer.currentCount * 30 >= _loc4_.dStartTime + _loc4_.dDelay)
            {
               if(_loc4_.sDoc != "")
               {
                  this.SendNetErrorLog(_loc4_.uiErrorCode,0,String(_loc4_.dDelay) + "_" + _loc4_.sDoc,_loc4_.strHost,_loc4_.uiPort,_loc4_.fCallBack);
               }
               else
               {
                  this.SendNetErrorLog(_loc4_.uiErrorCode,0,String(_loc4_.dDelay),_loc4_.strHost,_loc4_.uiPort,_loc4_.fCallBack);
               }
               delete this.m_mapTimer[_loc2_];
            }
         }
         if(!_loc3_)
         {
            this.m_timer.stop();
         }
      }
      
      private function CheckToRestTimer() : void
      {
         var _loc1_:String = null;
         var _loc2_:Boolean = false;
         for(_loc1_ in this.m_mapTimer)
         {
            _loc2_ = true;
         }
         if(!_loc2_)
         {
            this.m_timer.reset();
            this.m_timer.stop();
         }
      }
      
      public function SendNetErrorLog(param1:uint, param2:uint = 0, param3:String = "0", param4:String = "", param5:uint = 0, param6:Function = null) : void
      {
         var strNaviVersion:String;
         var strFlashVersion:String;
         var date:Date;
         var request:URLRequest;
         var strReg:String;
         var strPar:String;
         var loader:URLLoader;
         var errorCode:uint = param1;
         var uid:uint = param2;
         var delay:String = param3;
         var host:String = param4;
         var port:uint = param5;
         var fun:Function = param6;
         var Format:Function = function(param1:Number):String
         {
            if(param1 > 9)
            {
               return String(param1);
            }
            return "0" + param1;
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
      
      private function OnIOERROR(param1:IOErrorEvent) : void
      {
         if(Boolean(this.m_fCallBack))
         {
            this.m_fCallBack(param1.text);
         }
      }
      
      private function OnSecurityError(param1:SecurityErrorEvent) : void
      {
         if(Boolean(this.m_fCallBack))
         {
            this.m_fCallBack(param1.text);
         }
      }
      
      private function OnWirteLogCplt(param1:Event) : void
      {
         if(Boolean(this.m_fCallBack))
         {
            this.m_fCallBack(param1.target.data);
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
