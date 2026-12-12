package
{
   import com.unicom.UnicomRateCount;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   
   [SWF(width="1000",height="560",backgroundColor="#000000",frameRate="29")]
   public class sj_start extends Sprite
   {
      
      public static const LOADER_FILE_FAILURE:int = 504;
      
      public static var g_releaseVer:Boolean = true;
      
      public static const GAME_WIDTH:int = 1000;
      
      public static const GAME_HEIGHT:int = 560;
      
      private var m_preProgress:PreLoading;
      
      private var m_loader:Loader;
      
      private var m_currentLoadURL:String;
      
      private var m_reloadTime:int;
      
      private var m_reloadLoader:Object;
      
      private var m_reloadTimer:Timer;
      
      private var m_version:String = "";
      
      public function sj_start()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
      }
      
      private function onAddToStage(param1:Event) : void
      {
         var _loc2_:UnicomRateCount = UnicomRateCount.GetInstance("sjsj");
         _loc2_.dOverTime = 2000;
         _loc2_.dTimeLimitNoReturn = 4000;
         this.m_preProgress = new PreLoading();
         this.m_preProgress.x = (GAME_WIDTH - this.m_preProgress.width) / 2;
         this.m_preProgress.y = (GAME_HEIGHT - this.m_preProgress.height) / 2 - 80;
         addChild(this.m_preProgress);
         var _loc3_:TextFormat = new TextFormat(null,24,16777215,false);
         _loc3_.align = "center";
         this.m_preProgress.fla_txtProgress.defaultTextFormat = _loc3_;
         this.m_preProgress.fla_txtProgress.text = "00%";
         this.loadAdv();
      }
      
      private function loadAdv() : void
      {
         var _loc2_:String = null;
         if(g_releaseVer)
         {
            _loc2_ = stage.loaderInfo.parameters["version"];
            this.m_version = stage.loaderInfo.parameters["resVersion"];
            if(!_loc2_)
            {
               _loc2_ = "1.0.0.9527";
            }
            _loc2_ = _loc2_.split(".").join("_");
            this.m_currentLoadURL = "resource/secondloading/StartPage_" + _loc2_ + ".swf";
            if(this.m_version)
            {
               this.m_currentLoadURL = this.m_currentLoadURL + "?v=" + this.m_version;
               this.m_currentLoadURL = this.m_version + "/" + this.m_currentLoadURL;
            }
         }
         else
         {
            this.m_currentLoadURL = "resource/secondloading/StartPage.swf?v=" + Math.random();
         }
         this.m_loader = new Loader();
         this.m_loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onLoaderError);
         this.m_loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onLoaderProgress);
         this.m_loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoaderComplete);
         var _loc1_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         this.m_loader.load(new URLRequest(this.m_currentLoadURL),_loc1_);
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         this.showAdvertisement(this.m_loader.contentLoaderInfo);
      }
      
      private function onLoaderProgress(param1:ProgressEvent) : void
      {
         var _loc2_:Number = param1.bytesLoaded / param1.bytesTotal;
         this.m_preProgress.fla_txtProgress.text = int(_loc2_ * 100).toString() + "%";
      }
      
      private function onLoaderError(param1:IOErrorEvent) : void
      {
         var _loc2_:String = this.m_currentLoadURL + "_" + this.m_reloadTime;
         UnicomRateCount.GetInstance().SendNetErrorLog(LOADER_FILE_FAILURE,0,_loc2_);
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
         this.m_preProgress.fla_txtProgress.text = "资源加载错误:" + this.m_currentLoadURL;
      }
      
      private function reloadSwf(param1:Object) : void
      {
         this.m_preProgress.fla_txtProgress.text = "资源出错，正在重试" + (this.m_reloadTime - 1);
         var _loc2_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         this.m_loader.load(new URLRequest(this.m_currentLoadURL),_loc2_);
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
         if(this.m_reloadTimer)
         {
            this.m_reloadTimer.stop();
            this.m_reloadTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onReloadTimerComplete);
            this.m_reloadTimer = null;
         }
         this.reloadSwf(this.m_reloadLoader);
         this.m_reloadLoader = null;
      }
      
      private function showAdvertisement(param1:LoaderInfo) : void
      {
         var _loc2_:Class = param1.applicationDomain.getDefinition("Loading.Advertisement_View") as Class;
         AdvertiseControl.g_advertisement = new _loc2_() as MovieClip;
         this.stage.addChild(AdvertiseControl.g_advertisement);
         AdvertiseControl.getInstance().resetView();
      }
   }
}

