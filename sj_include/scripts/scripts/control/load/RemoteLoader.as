package control.load
{
   import Loading.LoaderControl;
   import Loading.LoadingConf;
   import cfg.UnicomCode;
   import com.unicom.UnicomRateCount;
   import control.load.msg.AbsProxyMsg;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.media.Sound;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import utils.ConnectLog;
   
   public class RemoteLoader extends EventDispatcher
   {
      
      public var isIdle:Boolean = true;
      
      private var m_id:int;
      
      private var m_proxySourceMsg:IProxyMsg;
      
      private var m_timeOutTime:int;
      
      private var m_sound:Sound;
      
      private var m_swfLoader:Loader;
      
      private var m_byteLoader:URLLoader;
      
      public function RemoteLoader(param1:int)
      {
         super();
         this.m_id = param1;
         this.init();
      }
      
      private function init() : void
      {
         this.m_swfLoader = new Loader();
         this.m_byteLoader = new URLLoader();
         this.m_byteLoader.dataFormat = URLLoaderDataFormat.BINARY;
         this.initListeners();
      }
      
      private function initListeners() : void
      {
         this.m_swfLoader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
         this.m_byteLoader.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
      }
      
      private function onModuleComplete(param1:Event) : void
      {
         param1.target.removeEventListener(Event.COMPLETE,this.onModuleComplete);
         this.m_proxySourceMsg.complete(param1.target);
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc4_:Loader = null;
         var _loc5_:LoaderContext = null;
         if(this.m_proxySourceMsg.url.indexOf("sj_hunterSoul") >= 0)
         {
            ConnectLog.getInstance().writeLog(this.m_proxySourceMsg.url + "is onComplete");
         }
         var _loc2_:Boolean = false;
         var _loc3_:Event = param1;
         if(this.m_proxySourceMsg.resourceType == AbsProxyMsg.RESOURCE_TYPE_BYTE)
         {
            _loc2_ = this.m_proxySourceMsg.complete(this.m_byteLoader.data);
         }
         else if(this.m_proxySourceMsg.resourceType == AbsProxyMsg.RESOURCE_TYPE_SOUND || this.m_proxySourceMsg.resourceType == AbsProxyMsg.RESOURCE_LOCAL_SOUND)
         {
            _loc2_ = this.m_proxySourceMsg.complete(this.m_sound);
         }
         else if(this.m_proxySourceMsg.resourceType == AbsProxyMsg.RESOURCE_TYPE_MODULE && LoadingConf.g_isMobile)
         {
            _loc4_ = new Loader();
            _loc5_ = null;
            if(this.m_proxySourceMsg.url.indexOf("sj_hunterSoul") >= 0)
            {
               _loc5_ = LoadingConf.hunterContext;
            }
            else if(this.m_proxySourceMsg.url.indexOf("sj_soulPalace") >= 0)
            {
               _loc5_ = LoadingConf.catchContext;
            }
            _loc4_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onModuleComplete);
            _loc4_.loadBytes(this.m_byteLoader.data,_loc5_);
         }
         else
         {
            if(LoadingConf.g_isMobile)
            {
               LoaderControl.getInstance().saveLocalStorageRes(this.m_swfLoader.contentLoaderInfo.bytes,this.m_proxySourceMsg.fileDir);
            }
            _loc2_ = this.m_proxySourceMsg.complete(this.m_swfLoader.contentLoaderInfo);
            if(this.m_swfLoader.content is DisplayObjectContainer && (this.m_swfLoader.content as DisplayObjectContainer).numChildren > 0)
            {
               if(LoadingConf.g_releaseVer)
               {
               }
            }
         }
         if(this.m_proxySourceMsg.resourceType != AbsProxyMsg.RESOURCE_TYPE_MODULE || !LoadingConf.g_isMobile)
         {
            this.clear();
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         var _loc2_:String = "名字不存在";
         if(Boolean(this.m_proxySourceMsg))
         {
            _loc2_ = this.m_proxySourceMsg.name;
         }
         UnicomRateCount.GetInstance().SendNetErrorLog(UnicomCode.LOADER_FILE_FAILURE,0,_loc2_);
         this.clear();
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      private function onTimeOut() : void
      {
         if(Boolean(this.m_proxySourceMsg))
         {
            if(this.m_proxySourceMsg.isTimeoutReload)
            {
               ProxyLoadControl.getInstance().removeProxyMsg(this.m_proxySourceMsg);
               ProxyLoadControl.getInstance().addProxyMsg(this.m_proxySourceMsg);
               this.clear();
               dispatchEvent(new Event(Event.COMPLETE));
            }
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(Boolean(this.m_proxySourceMsg))
         {
            this.m_timeOutTime -= param1;
            if(this.m_timeOutTime <= 0)
            {
               this.onTimeOut();
            }
         }
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      private function onReadCallBack(param1:ByteArray) : void
      {
         this.m_swfLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onComplete);
         this.m_swfLoader.loadBytes(param1,LoadingConf.g_context);
      }
      
      public function loadProxyResource(param1:IProxyMsg) : void
      {
         var _loc3_:LoaderContext = null;
         this.clear();
         var _loc2_:String = "";
         if(LoadingConf.g_isMobile)
         {
            _loc2_ = LoaderControl.getInstance().getLocalStoragePath(param1.fileDir);
         }
         this.m_swfLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onComplete);
         this.m_byteLoader.addEventListener(Event.COMPLETE,this.onComplete);
         this.m_timeOutTime = param1.timeoutTime;
         this.m_proxySourceMsg = param1;
         this.isIdle = false;
         if(_loc2_ != "" && this.m_proxySourceMsg.fileDir != "")
         {
            LoadingConf.g_storage.loadLocalStorage(this.m_proxySourceMsg.fileDir,this.onReadCallBack);
         }
         else
         {
            switch(param1.resourceType)
            {
               case AbsProxyMsg.RESOURCE_TYPE_BYTE:
                  this.m_byteLoader.load(new URLRequest(this.m_proxySourceMsg.url));
                  break;
               case AbsProxyMsg.RESOURCE_TYPE_SOUND:
               case AbsProxyMsg.RESOURCE_LOCAL_SOUND:
                  this.m_sound = new Sound();
                  this.m_sound.load(new URLRequest(this.m_proxySourceMsg.url));
                  this.m_sound.addEventListener(ProgressEvent.PROGRESS,this.onProgress);
                  this.m_sound.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
                  this.m_sound.addEventListener(Event.COMPLETE,this.onComplete);
                  break;
               case AbsProxyMsg.RESOURCE_TYPE_MODULE:
                  if(LoadingConf.g_isMobile)
                  {
                     this.m_byteLoader.load(new URLRequest(this.m_proxySourceMsg.url));
                  }
                  else
                  {
                     _loc3_ = new LoaderContext();
                     this.m_swfLoader.load(new URLRequest(this.m_proxySourceMsg.url),_loc3_);
                  }
                  break;
               case AbsProxyMsg.RESOURCE_TYPE_MINIGAME:
                  _loc3_ = new LoaderContext();
                  this.m_swfLoader.load(new URLRequest(this.m_proxySourceMsg.url),_loc3_);
                  break;
               case AbsProxyMsg.RESOURCE_TYPE_ACTIVITY:
                  _loc3_ = new LoaderContext();
                  _loc3_.applicationDomain = ApplicationDomain.currentDomain;
                  this.m_swfLoader.load(new URLRequest(this.m_proxySourceMsg.url),_loc3_);
                  break;
               default:
                  this.m_swfLoader.load(new URLRequest(this.m_proxySourceMsg.url));
            }
         }
         this.setAdditionalEvent();
      }
      
      private function setAdditionalEvent() : void
      {
         if(this.m_proxySourceMsg.needProgress)
         {
            this.m_byteLoader.addEventListener(ProgressEvent.PROGRESS,this.onProgress);
            this.m_swfLoader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onProgress);
         }
      }
      
      private function onProgress(param1:ProgressEvent) : void
      {
         this.m_proxySourceMsg.onProgress(param1.bytesLoaded / param1.bytesTotal);
         if(this.m_proxySourceMsg.url.indexOf("sj_hunterSoul") >= 0)
         {
            ConnectLog.getInstance().writeLog("progress: " + param1.bytesLoaded / param1.bytesTotal);
         }
      }
      
      public function clear() : void
      {
         this.isIdle = true;
         this.m_proxySourceMsg = null;
         try
         {
            this.m_swfLoader.unload();
            this.m_swfLoader.close();
            this.m_byteLoader.close();
            this.m_sound.close();
         }
         catch(e:Error)
         {
         }
         if(Boolean(this.m_sound))
         {
            this.m_sound.removeEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
            this.m_sound.removeEventListener(Event.COMPLETE,this.onComplete);
            this.m_sound.removeEventListener(ProgressEvent.PROGRESS,this.onProgress);
         }
         this.m_swfLoader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onComplete);
         this.m_byteLoader.removeEventListener(Event.COMPLETE,this.onComplete);
         this.m_byteLoader.removeEventListener(ProgressEvent.PROGRESS,this.onProgress);
         this.m_swfLoader.contentLoaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.onProgress);
      }
   }
}

