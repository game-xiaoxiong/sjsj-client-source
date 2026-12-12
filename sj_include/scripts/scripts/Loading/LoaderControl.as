package Loading
{
   import cfg.UnicomCode;
   import com.unicom.UnicomRateCount;
   import control.load.IBitmapDataHolder;
   import data.PlatformAuthData;
   import data.versionData.Version;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import utils.ConnectLog;
   
   public final class LoaderControl extends EventDispatcher
   {
      
      private static var m_instance:LoaderControl;
      
      public static const LOAD_TYPE_MAIN:int = 0;
      
      public static const LOAD_TYPE_RES:int = 1;
      
      public static const LOAD_TYPE_SWF:int = 2;
      
      public static const LOAD_TYPE_CONF:int = 3;
      
      public static const LOAD_TYPE_ADV:int = 4;
      
      public static const LOAD_TYPE_CORE:int = 5;
      
      private var m_loader:Loader;
      
      private var m_urlLoader:URLLoader;
      
      private var m_loadList:Array;
      
      private var m_loadLength:int;
      
      private var m_currentLoadURL:String;
      
      private var m_currentLoadType:int;
      
      private var m_resManager:IBitmapDataHolder;
      
      private var m_loaderInfo:LoaderInfo;
      
      private var m_progressBar:LProgressBar;
      
      private var m_currentRes:String;
      
      private var m_reloadTime:int;
      
      private var m_reloadTimer:Timer;
      
      private var m_reloadLoader:Object;
      
      private var m_context1:LoaderContext;
      
      private var m_context2:LoaderContext;
      
      private var m_storageLoadRes:String;
      
      public function LoaderControl(param1:SingletonEnforcer)
      {
         super();
         this.init();
      }
      
      public static function getInstance() : LoaderControl
      {
         if(m_instance == null)
         {
            m_instance = new LoaderControl(new SingletonEnforcer());
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_loader = new Loader();
         this.m_loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onLoaderError);
         this.m_loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress);
         this.m_loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoaderComplete);
         this.m_urlLoader = new URLLoader();
         this.m_urlLoader.addEventListener(IOErrorEvent.IO_ERROR,this.onLoaderError);
         this.m_urlLoader.addEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress);
         this.m_urlLoader.addEventListener(Event.COMPLETE,this.onLoaderComplete);
         this.m_urlLoader.dataFormat = URLLoaderDataFormat.BINARY;
         this.m_resManager = LoadingConf.g_resManager;
      }
      
      public function startLoad(param1:Event = null) : void
      {
         this.load();
      }
      
      public function initParam(param1:Boolean, param2:Object) : void
      {
         LoadingConf.g_loadInside = param1;
         LoadingConf.g_storage = param2;
      }
      
      public function initAndroidParam(param1:String) : void
      {
         LoadingConf.g_isAndroid = true;
         LoadingConf.g_forceSetup = param1 != LoadingConf.g_androidVersion;
      }
      
      public function initIosParam(param1:String) : void
      {
         LoadingConf.g_isIos = true;
         LoadingConf.g_forceSetup = param1 != LoadingConf.g_iosVersion;
      }
      
      public function initContext(param1:LoaderContext = null, param2:LoaderContext = null, param3:LoaderContext = null, param4:LoaderContext = null, param5:Boolean = false) : void
      {
         this.m_context1 = param1;
         this.m_context2 = param2;
         LoadingConf.hunterContext = param3;
         LoadingConf.catchContext = param4;
         LoadingConf.g_isMobile = true;
      }
      
      public function startMovie(param1:Array, param2:LoaderInfo, param3:LProgressBar) : void
      {
         if(PlatformAuthData.uid != 0)
         {
            param1.pop();
         }
         this.m_loadList = param1;
         this.m_loadLength = param1.length;
         this.m_loaderInfo = param2;
         this.m_progressBar = param3;
         this.startLoad();
      }
      
      private function onReadCallBack(param1:ByteArray) : void
      {
         this.m_loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoaderComplete);
         this.m_loader.loadBytes(param1,LoadingConf.g_context);
      }
      
      private function load() : void
      {
         var _loc1_:Array = null;
         var _loc2_:String = null;
         var _loc3_:LoaderContext = null;
         this.sendUnicom();
         if(this.m_loadList.length > 0)
         {
            _loc1_ = this.m_loadList.pop();
            if(_loc1_[1] == LoaderControl.LOAD_TYPE_CONF)
            {
               this.m_currentLoadURL = Version.replaceCfgUrl(_loc1_[0]);
            }
            else
            {
               this.m_currentLoadURL = Version.replaceUrl(_loc1_[0]);
            }
            this.m_currentLoadURL += Version.getVersionName();
            _loc2_ = "";
            if(Boolean(LoadingConf.g_storage))
            {
               this.m_storageLoadRes = this.m_currentLoadURL;
               _loc2_ = LoadingConf.g_storage.getLocalStroagePath(this.m_currentLoadURL);
            }
            this.m_currentLoadURL = Version.replaceVersioinUrl(this.m_currentLoadURL);
            this.m_currentRes = _loc1_[0];
            this.m_currentLoadType = _loc1_[1];
            if(_loc2_ != "")
            {
               LoadingConf.g_storage.loadLocalStorage(this.m_storageLoadRes,this.onReadCallBack);
            }
            else
            {
               switch(this.m_currentLoadType)
               {
                  case LOAD_TYPE_ADV:
                  case LOAD_TYPE_RES:
                  case LOAD_TYPE_SWF:
                     _loc3_ = new LoaderContext(false,ApplicationDomain.currentDomain);
                     this.m_loader.load(new URLRequest(this.m_currentLoadURL),_loc3_);
                     break;
                  case LOAD_TYPE_CORE:
                  case LOAD_TYPE_MAIN:
                  case LOAD_TYPE_CONF:
                     this.m_urlLoader.load(new URLRequest(this.m_currentLoadURL));
               }
            }
         }
         else
         {
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      private function sendUnicom() : void
      {
         switch(this.m_currentRes)
         {
            case "resource/cfg/loadingCfg.data":
            case "sj_activity.swf":
            case "main.swf":
            case "sj_code.swf":
            case "resource/secondloading/mainres.swf":
            case "resource/secondloading/StartPage.swf":
         }
      }
      
      private function saveLocalStorage(param1:ByteArray) : void
      {
         if(Boolean(LoadingConf.g_storage))
         {
            if(!LoadingConf.g_storage.checkLocalStorage(this.m_storageLoadRes))
            {
               LoadingConf.g_storage.saveLocalStorage(this.m_storageLoadRes,param1);
            }
         }
      }
      
      public function saveLocalStorageRes(param1:ByteArray, param2:String) : void
      {
         if(Boolean(LoadingConf.g_storage))
         {
            if(!LoadingConf.g_storage.checkLocalStorage(param2))
            {
               LoadingConf.g_storage.saveLocalStorage(param2,param1);
            }
         }
      }
      
      public function getLocalStoragePath(param1:String) : String
      {
         if(Boolean(LoadingConf.g_storage))
         {
            return LoadingConf.g_storage.getLocalStroagePath(param1);
         }
         return "";
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var _loc2_:Loader = null;
         if(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer)
         {
         }
         this.m_reloadTime = 0;
         var _loc3_:ByteArray = null;
         switch(this.m_currentLoadType)
         {
            case LOAD_TYPE_ADV:
               this.showAdvertisement(this.m_loader.contentLoaderInfo);
               this.saveLocalStorage(this.m_loader.contentLoaderInfo.bytes);
               break;
            case LOAD_TYPE_MAIN:
               _loc2_ = new Loader();
               if(!this.m_context2)
               {
                  this.m_context2 = new LoaderContext(false,ApplicationDomain.currentDomain);
               }
               _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onMainComplete);
               _loc3_ = null;
               if(!LoadingConf.g_releaseVer)
               {
                  _loc3_ = this.m_urlLoader.data;
               }
               else
               {
                  _loc3_ = this._9527(this.m_urlLoader.data,"ilovedg@4399");
               }
               this.saveLocalStorage(this.m_urlLoader.data);
               _loc2_.loadBytes(_loc3_,this.m_context2);
               return;
            case LOAD_TYPE_CORE:
               _loc2_ = new Loader();
               if(!this.m_context1)
               {
                  this.m_context1 = new LoaderContext(false,ApplicationDomain.currentDomain);
               }
               _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onCoreComplete);
               _loc3_ = null;
               if(!LoadingConf.g_releaseVer)
               {
                  _loc3_ = this.m_urlLoader.data;
               }
               else
               {
                  _loc3_ = this._9527(this.m_urlLoader.data,"ilovedg@4399");
               }
               this.saveLocalStorage(this.m_urlLoader.data);
               _loc2_.loadBytes(_loc3_,this.m_context1);
               break;
            case LOAD_TYPE_RES:
               this.saveLocalStorage(this.m_loader.contentLoaderInfo.bytes);
               this.putRes(this.m_loader.contentLoaderInfo);
               break;
            case LOAD_TYPE_SWF:
               this.saveLocalStorage(this.m_loader.contentLoaderInfo.bytes);
               this.putSwf(this.m_loader.contentLoaderInfo);
               break;
            case LOAD_TYPE_CONF:
               this.saveLocalStorage(this.m_urlLoader.data);
               this.putConfig(this.m_urlLoader.data);
         }
         ConnectLog.getInstance().writeLog(this.m_currentLoadURL);
         this.load();
      }
      
      private function onCoreComplete(param1:Event) : void
      {
         ConnectLog.getInstance().writeLog("初始化code");
      }
      
      private function onMainComplete(param1:Event) : void
      {
         param1.target.removeEventListener(Event.COMPLETE,this.onMainComplete);
         LoadingConf.g_main = param1.target.content;
         var _loc2_:Class = param1.target.applicationDomain.getDefinition("control.load.ResManager") as Class;
         LoadingConf.g_resManager = new _loc2_() as IBitmapDataHolder;
         ConnectLog.getInstance().writeLog("初始化g_resManager" + LoadingConf.g_resManager);
         this.m_resManager = LoadingConf.g_resManager;
         this.load();
      }
      
      private function _9527(param1:ByteArray, param2:String) : ByteArray
      {
         var _loc3_:int = 0;
         var _loc4_:ByteArray = new ByteArray();
         var _loc5_:int = 0;
         while(_loc5_ < param1.length)
         {
            if(_loc3_ >= param2.length)
            {
               _loc3_ = 0;
            }
            _loc4_.writeByte(param1[_loc5_] - param2.charCodeAt(_loc3_));
            _loc5_++;
            _loc3_++;
         }
         return _loc4_;
      }
      
      private function showAdvertisement(param1:LoaderInfo) : void
      {
         var _loc2_:Class = param1.applicationDomain.getDefinition("Loading.Advertisement_View") as Class;
         LoadingConf.g_advertisement = new _loc2_() as MovieClip;
         LoadingConf.g_stage.addChild(LoadingConf.g_advertisement);
         AdvertiseControl.getInstance().resetView();
      }
      
      private function putConfig(param1:ByteArray) : void
      {
         this.m_resManager.parseConfigXML(param1,true);
      }
      
      private function putSwf(param1:LoaderInfo) : void
      {
         var _loc2_:Class = null;
         var _loc3_:Class = null;
         if(param1.url.indexOf("login3.swf") != -1)
         {
            _loc2_ = param1.applicationDomain.getDefinition("ui.login.LoginCreateRole") as Class;
            LoadingConf.g_loginCreateRole = new _loc2_() as MovieClip;
            _loc3_ = param1.applicationDomain.getDefinition("ui.login.LoginSelectRole") as Class;
            LoadingConf.g_loginSelectRole = new _loc3_() as MovieClip;
         }
      }
      
      private function putRes(param1:LoaderInfo) : void
      {
         var _loc2_:String = null;
         var _loc3_:Dictionary = (param1.content as Object).resourceDic;
         for(_loc2_ in _loc3_)
         {
            this.m_resManager.putRes(_loc2_,_loc3_[_loc2_]);
         }
      }
      
      private function onLoaderProgress(param1:ProgressEvent) : void
      {
         var _loc2_:Number = param1.bytesLoaded / param1.bytesTotal;
         var _loc3_:Number = (this.m_loadLength - this.m_loadList.length - 1) / this.m_loadLength + _loc2_ * 1 / this.m_loadLength;
         this.m_progressBar.setPercent(_loc2_ * 100,_loc3_ * 100);
      }
      
      public function setProgressBarText(param1:String) : void
      {
         if(this.m_progressBar == null)
         {
            this.m_progressBar = LoadingConf.g_loaderProgressBar;
         }
         this.m_progressBar.text = param1;
      }
      
      private function onLoaderError(param1:IOErrorEvent) : void
      {
         var _loc2_:String = this.m_currentLoadURL + "_" + this.m_reloadTime;
         UnicomRateCount.GetInstance().SendNetErrorLog(UnicomCode.LOADER_FILE_FAILURE,0,_loc2_);
         if(this.m_reloadTime < 5)
         {
            ++this.m_reloadTime;
            if(this.m_reloadTime < 3)
            {
               this.reloadSwf(param1.target);
            }
            else
            {
               this.setReloadTimer(param1.target);
            }
            return;
         }
         this.m_progressBar.text = "资源加载错误:" + this.m_currentLoadURL;
      }
      
      private function reloadSwf(param1:Object) : void
      {
         var _loc2_:LoaderContext = null;
         this.m_progressBar.text = "资源出错，正在重试" + (this.m_reloadTime - 1);
         if(param1 == this.m_loader)
         {
            _loc2_ = new LoaderContext(false,ApplicationDomain.currentDomain);
            this.m_loader.load(new URLRequest(this.m_currentLoadURL),_loc2_);
         }
         else
         {
            this.m_urlLoader.load(new URLRequest(this.m_currentLoadURL));
         }
      }
      
      private function setReloadTimer(param1:Object) : void
      {
         this.m_reloadLoader = param1;
         if(!this.m_reloadTimer)
         {
            this.m_reloadTimer = new Timer(2000,1);
            this.m_reloadTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onReloadTimerComplete);
            this.m_reloadTimer.start();
         }
      }
      
      private function onReloadTimerComplete(param1:TimerEvent) : void
      {
         if(Boolean(this.m_reloadTimer))
         {
            this.m_reloadTimer.stop();
            this.m_reloadTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onReloadTimerComplete);
            this.m_reloadTimer = null;
         }
         this.reloadSwf(this.m_reloadLoader);
         this.m_reloadLoader = null;
      }
      
      public function destroy() : void
      {
         m_instance = null;
         this.m_resManager = null;
         this.m_loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,this.onLoaderError);
         this.m_loader.contentLoaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress);
         this.m_loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onLoaderComplete);
         this.m_loader = null;
         this.m_urlLoader.removeEventListener(IOErrorEvent.IO_ERROR,this.onLoaderError);
         this.m_urlLoader.removeEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress);
         this.m_urlLoader.removeEventListener(Event.COMPLETE,this.onLoaderComplete);
         this.m_urlLoader = null;
         this.m_loadList = null;
         this.m_context1 = null;
         this.m_context2 = null;
      }
   }
}

class SingletonEnforcer
{
   
   public function SingletonEnforcer()
   {
      super();
   }
}
