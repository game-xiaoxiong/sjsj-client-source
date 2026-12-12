package Loading
{
   import control.load.IBitmapDataHolder;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Stage;
   import flash.system.LoaderContext;
   
   public class LoadingConf
   {
      
      public static var g_resManager:IBitmapDataHolder;
      
      public static var g_main:DisplayObject;
      
      public static var hunterContext:LoaderContext;
      
      public static var catchContext:LoaderContext;
      
      public static var g_storage:Object;
      
      public static var g_context:LoaderContext;
      
      public static var g_loaderProgressBar:LProgressBar;
      
      public static var g_stage:Stage;
      
      public static var g_advertisement:MovieClip;
      
      public static var g_loginCreateRole:MovieClip;
      
      public static var g_loginSelectRole:MovieClip;
      
      public static var g_loadList:Array = [["resource/cfg/loadingCfg.data",LoaderControl.LOAD_TYPE_CONF],["sj_activity.swf",LoaderControl.LOAD_TYPE_CORE],["main.swf",LoaderControl.LOAD_TYPE_MAIN],["sj_code.swf",LoaderControl.LOAD_TYPE_CORE],["resource/secondloading/mainres.swf",LoaderControl.LOAD_TYPE_SWF],["resource/secondloading/StartPage.swf",LoaderControl.LOAD_TYPE_ADV]];
      
      public static var g_releaseVer:Boolean = true;
      
      public static var g_insideVer:Boolean = false;
      
      public static var g_isMobile:Boolean = false;
      
      public static var g_mobileResURL:String = "";
      
      public static var g_loadInside:Boolean = false;
      
      public static var g_isAndroid:Boolean = false;
      
      public static var g_androidVersion:String = "android_version_v1_2";
      
      public static var g_isIos:Boolean = false;
      
      public static var g_iosVersion:String = "ios_version_v1_1";
      
      public static var g_forceSetup:Boolean = true;
      
      public static var g_showDebugText:Boolean = true;
      
      public static var g_returnLoginURL:String = "http://sjsj.4399.com/";
      
      public function LoadingConf()
      {
         super();
      }
   }
}

