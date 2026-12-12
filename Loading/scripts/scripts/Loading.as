package
{
   import Loading.LProgressBar;
   import Loading.LoaderControl;
   import Loading.LoadingConf;
   import Loading.LoadingTool;
   import com.unicom.UnicomRateCount;
   import data.PlatformAuthData;
   import data.ServerList;
   import data.versionData.Version;
   import debug.MovieClipCapture;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.ProgressEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import flash.utils.ByteArray;
   import utils.ConnectLog;
   
   [SWF(width="1000",height="560",backgroundColor="#000000",frameRate="29")]
   public final class Loading extends Sprite
   {
      
      public static var g_releaseVer:Boolean = true;
      
      public static var g_insideVer:Boolean = false;
      
      public static const GAME_WIDTH:int = 1000;
      
      public static const GAME_HEIGHT:int = 560;
      
      private var m_progressBar:*;
      
      private var m_preProgress:PreLoading;
      
      private var m_urlLoader:URLLoader;
      
      private var m_version:String = "";
      
      public function Loading()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
      }
      
      private function onAddToStage(param1:Event) : void
      {
         this.m_preProgress = new PreLoading();
         this.m_preProgress.x = (GAME_WIDTH - this.m_preProgress.width) / 2;
         this.m_preProgress.y = (GAME_HEIGHT - this.m_preProgress.height) / 2 - 80;
         addChild(this.m_preProgress);
         var _loc2_:TextFormat = new TextFormat(null,24,16777215,false);
         _loc2_.align = "center";
         this.m_preProgress.fla_txtProgress.defaultTextFormat = _loc2_;
         this.m_preProgress.fla_txtProgress.text = "00%";
         this.loadLib();
      }
      
      private function loadLib() : void
      {
         var _loc2_:String = null;
         var _loc1_:String = "";
         if(g_releaseVer)
         {
            _loc2_ = stage.loaderInfo.parameters["version"];
            this.m_version = stage.loaderInfo.parameters["resVersion"];
            if(!_loc2_)
            {
               _loc2_ = "1.0.0.9527";
            }
            _loc2_ = _loc2_.split(".").join("_");
            _loc1_ = "sj_include_" + _loc2_ + ".swf";
            if(this.m_version)
            {
               _loc1_ = _loc1_ + "?v=" + this.m_version;
               _loc1_ = this.m_version + "/" + _loc1_;
            }
         }
         else
         {
            _loc1_ = "sj_include.swf?v=" + Math.random();
         }
         this.m_urlLoader = new URLLoader();
         this.m_urlLoader.addEventListener(Event.COMPLETE,this.onLoaderComplete);
         this.m_urlLoader.addEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress);
         this.m_urlLoader.dataFormat = URLLoaderDataFormat.BINARY;
         this.m_urlLoader.load(new URLRequest(_loc1_));
      }
      
      private function onLoaderProgress(param1:ProgressEvent) : void
      {
         var _loc2_:Number = param1.bytesLoaded / param1.bytesTotal;
         this.m_preProgress.fla_txtProgress.text = int(_loc2_ * 100).toString() + "%";
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var _loc2_:Loader = new Loader();
         var _loc3_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onCoreComplete);
         var _loc4_:ByteArray = null;
         if(!g_releaseVer)
         {
            _loc4_ = this.m_urlLoader.data;
         }
         else
         {
            _loc4_ = this._9527(this.m_urlLoader.data,"ilovedg@4399");
         }
         _loc2_.loadBytes(_loc4_,_loc3_);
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
      
      private function onCoreComplete(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(ExternalInterface.available)
         {
            _loc3_ = ExternalInterface.call("eval","navigator.userAgent");
            if(_loc3_.indexOf(".NET4") >= 0 && _loc3_.indexOf("Mozilla/4.0") >= 0 && _loc3_.indexOf("compatible") >= 0 && _loc3_.indexOf("Trident/7.0") >= 0)
            {
               this.m_preProgress.fla_txtProgress.width += 50;
               this.m_preProgress.fla_txtProgress.text = "网络异常";
               return;
            }
            _loc4_ = ExternalInterface.call("eval","self!=top") + "";
            if(_loc4_ != "true")
            {
               this.m_preProgress.fla_txtProgress.width += 50;
               this.m_preProgress.fla_txtProgress.text = "网络异常3";
               return;
            }
         }
         else if(g_releaseVer)
         {
            this.m_preProgress.fla_txtProgress.width += 50;
            this.m_preProgress.fla_txtProgress.text = "网络异常2";
            return;
         }
         var _loc2_:Object = this.getUrlParamsObject();
         if(Boolean(_loc2_) && Boolean(_loc2_.hasOwnProperty("uid")) && _loc2_.hasOwnProperty("username"))
         {
            PlatformAuthData.uid = int(_loc2_.uid);
            PlatformAuthData.username = _loc2_.username;
            PlatformAuthData.time = Number(_loc2_.time);
            PlatformAuthData.fcm = int(_loc2_.fcm);
            PlatformAuthData.show = int(_loc2_.show);
            PlatformAuthData.sig = _loc2_.sig;
            PlatformAuthData.url = _loc2_.url.replace("&debug=true","");
            if(_loc2_.hasOwnProperty("isMicro"))
            {
               PlatformAuthData.isMicro = _loc2_.isMicro;
            }
         }
         if(g_insideVer)
         {
            MovieClipCapture.start(stage);
         }
         this.loadServerList();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.F9)
         {
            ConnectLog.getInstance().visible = !ConnectLog.getInstance().visible;
         }
      }
      
      private function initCookie() : void
      {
         LoadingConf.g_stage = this.stage;
         this.stage.frameRate = 29;
         if(LoadingConf.g_stage.loaderInfo.url.search("sjsjin.wanwan4399.com") != -1)
         {
         }
      }
      
      private function initVersion() : void
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         if(LoadingConf.g_releaseVer)
         {
            _loc1_ = LoadingConf.g_stage.loaderInfo.parameters["version"];
            if(!_loc1_)
            {
               _loc1_ = "1.0.0.9527";
            }
            _loc2_ = _loc1_.split(".");
            Version.setVersion(int(_loc2_[0]),int(_loc2_[1]),int(_loc2_[2]),int(_loc2_[3]));
         }
         else
         {
            Version.setVersion(1,0,0,9527);
         }
         Version.setVersionName(this.m_version);
      }
      
      private function onTotalLoadComplete(param1:Event) : void
      {
         this.stage.addChild(LoadingConf.g_main);
         this.clear();
      }
      
      private function clear() : void
      {
         LoaderControl.getInstance().removeEventListener(Event.COMPLETE,this.onTotalLoadComplete);
         LoaderControl.getInstance().destroy();
         LoadingTool.removeFromStage(this.m_progressBar);
         LoadingTool.removeFromStage(this);
         LoadingConf.g_loaderProgressBar = this.m_progressBar;
      }
      
      private function loadServerList() : void
      {
         var _loc1_:URLLoader = new URLLoader();
         _loc1_.addEventListener(Event.COMPLETE,this.ServerListHandler);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR,this.handlerConfigNotExeist);
         _loc1_.load(new URLRequest("resource/cfg/server.xml?v=" + Math.random()));
      }
      
      private function handlerConfigNotExeist(param1:Event) : void
      {
         var _loc2_:URLLoader = new URLLoader();
         _loc2_.addEventListener(Event.COMPLETE,this.ServerListHandler);
         _loc2_.addEventListener(IOErrorEvent.IO_ERROR,this.loadServerXmlFaild);
         _loc2_.load(new URLRequest("resource/cfg/server.xml.svn?v=" + Math.random()));
      }
      
      private function loadServerXmlFaild(param1:Event) : void
      {
      }
      
      private function ServerListHandler(param1:Event) : void
      {
         param1.target.removeEventListener(Event.COMPLETE,this.ServerListHandler);
         ServerList.setServerXml(new XML(param1.target.data));
         var _loc2_:UnicomRateCount = UnicomRateCount.GetInstance("sjsj");
         _loc2_.dOverTime = 2000;
         _loc2_.dTimeLimitNoReturn = 4000;
         this.initCookie();
         this.initUI();
         this.initVersion();
         this.initLoad();
         var _loc3_:ConnectLog = ConnectLog.getInstance();
         stage.addChild(_loc3_);
         _loc3_.visible = false;
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      private function initLoad() : void
      {
         LoaderControl.getInstance().addEventListener(Event.COMPLETE,this.onTotalLoadComplete);
         LoaderControl.getInstance().startMovie(LoadingConf.g_loadList,loaderInfo,this.m_progressBar);
      }
      
      private function initUI() : void
      {
         LoadingTool.initStage(stage);
         this.m_progressBar = new LProgressBar();
         addChild(this.m_progressBar);
      }
      
      public function getUrlParamsObject() : Object
      {
         var nowURL:String = null;
         var array:Array = null;
         var i:int = 0;
         var str:String = null;
         var childArray:Array = null;
         var key:String = null;
         var value:String = null;
         var map:Object = new Object();
         if(!ExternalInterface.available)
         {
            return map;
         }
         try
         {
            nowURL = ExternalInterface.call("window.location.search.substring",1);
            map["url"] = nowURL;
            array = nowURL.split("&");
            i = 0;
            while(i < array.length)
            {
               str = array[i];
               childArray = str.split("=");
               if(childArray.length == 2)
               {
                  key = childArray[0];
                  value = childArray[1];
                  map[key] = value;
               }
               i++;
            }
         }
         catch(error:Error)
         {
         }
         return map;
      }
   }
}

