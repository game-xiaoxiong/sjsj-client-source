package secondLoading
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.load.ProxyLoadControl;
   import control.load.ProxyMsgControl;
   import data.LoadData;
   import data.versionData.Version;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.ByteArray;
   import ui.shop.ShopControl;
   import utils.DisplayTool;
   
   public class SecLoadingControl extends EventDispatcher implements IResetResourceWithProgress
   {
      
      private static var g_instance:SecLoadingControl;
      
      private static const RES_START_LOAD_MAINCFG:int = 1;
      
      private static const RES_START_LOAD_MAP:int = 2;
      
      private static const RES_START_LOAD_OTHER:int = 3;
      
      private static const RES_START_LOAD_MAP_TEST:int = 4;
      
      private static const RES_START_LOAD_FONT_CSS:int = 5;
      
      private static const RES_START_LOAD_MAINCFG_TEST:int = 6;
      
      private var isStarted:Boolean;
      
      private var isLoaded:Boolean;
      
      private var m_resourceLoadArray:Array;
      
      private var m_resourceLoadLength:int;
      
      private var m_text:TextField;
      
      private var m_currentRes:String;
      
      public function SecLoadingControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : SecLoadingControl
      {
         if(g_instance == null)
         {
            g_instance = new SecLoadingControl();
         }
         return g_instance;
      }
      
      public static function hasInstance() : Boolean
      {
         if(g_instance == null)
         {
            return false;
         }
         return true;
      }
      
      private function init() : void
      {
         m_resourceLoadArray = getLoadDatas();
         m_resourceLoadLength = m_resourceLoadArray.length;
         this.isLoaded = false;
      }
      
      private function getLoadDatas() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(new LoadData("主界面UI","MainUI_RES",3,5));
         _loc1_.push(new LoadData("房间界面UI","RoomCommonResource",3,5));
         _loc1_.push(new LoadData("玩家信息面板","MainUI_PersonPanel",3,5));
         _loc1_.push(new LoadData("副本界面UI","InstanceView",3,5));
         _loc1_.push(new LoadData("活动图片","MainUI_ActivityButton",3,5));
         _loc1_.push(new LoadData("字体css","resource/cfg/sjsj.font",5,2));
         _loc1_.push(new LoadData("主界面资源","resource/secondloading/interface1.swf",3,3));
         _loc1_.push(new LoadData("表情资源","resource/secondloading/emoji.swf",3,3));
         _loc1_.push(new LoadData("新的主界面资源","resource/secondloading/newInterface.swf",3,3));
         _loc1_.push(new LoadData("按钮皮肤","resource/secondloading/BtnSkin.swf",3,3));
         _loc1_.push(new LoadData("地图配置byte","resource/cfg/map.map",4,2));
         _loc1_.push(new LoadData("配置表","resource/cfg/cfg.data",6,2));
         _loc1_.push(new LoadData("顶部按钮资源","resource/secondloading/topButtonCtrl.swf",3,3));
         return _loc1_;
      }
      
      public function start() : void
      {
         if(isStarted)
         {
            return;
         }
         if(LoadingConf.g_loaderProgressBar)
         {
            LoadingConf.g_loaderProgressBar.clear();
         }
         this.isStarted = true;
         resetResource(null);
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:TextFormat = null;
         if(!m_text)
         {
            _loc2_ = new TextFormat();
            _loc2_.color = 16776960;
            _loc2_.size = 16;
            m_text = new TextField();
            m_text.width = 300;
            m_text.height = 50;
            m_text.x = 350;
            m_text.y = 280;
            m_text.defaultTextFormat = _loc2_;
         }
         m_text.text = param1;
         if(!m_text.parent)
         {
            Global.g_Stage.addChild(m_text);
         }
      }
      
      private function resourceLoadComplete() : void
      {
         isLoaded = true;
         LoadingConf.g_loaderProgressBar.setPercent(100,100);
         Global.g_ShopControl = ShopControl.getInstance();
      }
      
      public function isCompleted() : Boolean
      {
         return this.isLoaded && this.isStarted;
      }
      
      public function onProgress(param1:Number) : void
      {
         var _loc2_:Number = (m_resourceLoadLength - m_resourceLoadArray.length - 1) / m_resourceLoadLength + 1 / m_resourceLoadLength * param1;
         var _loc3_:int = _loc2_ * 100;
         if(_loc3_ < 50)
         {
            _loc3_ *= 1.5;
         }
         else
         {
            _loc3_ = 75 + (_loc3_ - 50) * 0.5;
         }
         if(_loc3_ >= 100)
         {
            _loc3_ = 99;
         }
         LoadingConf.g_loaderProgressBar.setPercent(param1 * 100,_loc3_);
      }
      
      private function _9527(param1:ByteArray, param2:String) : ByteArray
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ByteArray = new ByteArray();
         _loc5_ = 0;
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
      
      public function resetResource(param1:IProxyMsg) : void
      {
         var _loc3_:LoadData = null;
         var _loc2_:IProxyMsg = null;
         if(param1)
         {
            if(param1.resourceType == 2)
            {
               switch((param1.param as LoadData).type - 4)
               {
                  case 0:
                     LoadingConf.g_resManager.parseMap(param1.data);
                     break;
                  case 1:
                     LoadingConf.g_resManager.parseFontCSS(param1.data);
                     break;
                  case 2:
                     if(!LoadingConf.g_releaseVer)
                     {
                        LoadingConf.g_resManager.parseConfigXML(param1.data);
                     }
                     else
                     {
                        LoadingConf.g_resManager.parseConfigXML(_9527(param1.data,"ilovedg@4399"));
                     }
               }
            }
         }
         if(m_resourceLoadArray.length > 0)
         {
            _loc3_ = m_resourceLoadArray.pop();
            _loc2_ = ProxyMsgControl.getInstance().getProxyMsg(_loc3_.resourceType);
            m_currentRes = _loc3_.url;
            if(_loc3_.url == "resource/cfg/cfg.data" || _loc3_.url == "resource/cfg/loadingCfg.data" || _loc3_.url == "resource/cfg/map.map")
            {
               _loc2_.url = Version.replaceCfgUrl(_loc3_.url);
            }
            else
            {
               _loc2_.url = Version.replaceUrl(_loc3_.url);
            }
            if(_loc3_.resourceType == 5)
            {
               _loc2_.name = _loc3_.url;
               _loc2_.url = ProxyMsgControl.getInstance().getURLByNameAndType(60,_loc3_.url);
            }
            else
            {
               _loc2_.url += Version.getVersionName();
               _loc2_.url = Version.replaceVersioinUrl(_loc2_.url);
            }
            _loc2_.fileDir = _loc2_.url;
            _loc2_.param = _loc3_;
            _loc2_.pushResetResource(this);
            _loc2_.timeoutTime = 20000000;
            ProxyLoadControl.getInstance().addProxyMsg(_loc2_);
         }
         else
         {
            resourceLoadComplete();
            this.dispatchEvent(new Event("complete"));
         }
      }
      
      private function sendUnicom() : void
      {
         switch(m_currentRes)
         {
            case "resource/cfg/cfg.data":
            case "resource/cfg/sjsj.font":
            case "resource/secondloading/interface1.swf":
            case "resource/secondloading/newInterface.swf":
            case "resource/secondloading/BtnSkin.swf":
            case "resource/cfg/map.map":
            case "MainUI_RES":
         }
      }
      
      public function addProgressBar() : void
      {
         if(LoadingConf.g_loaderProgressBar.parent)
         {
            return;
         }
         if(!isStarted)
         {
            start();
         }
         Global.g_Stage.addChild(LoadingConf.g_loaderProgressBar);
         Global.g_Stage.focus = null;
      }
      
      public function removeProgressBar() : void
      {
         if(LoadingConf.g_loaderProgressBar.parent)
         {
            LoadingConf.g_loaderProgressBar.parent.removeChild(LoadingConf.g_loaderProgressBar);
            LoadingConf.g_loaderProgressBar.destroy();
         }
      }
      
      public function destroy() : void
      {
         DisplayTool.removeFromStage(LoadingConf.g_loaderProgressBar);
         LoadingConf.g_loaderProgressBar.destroy();
         g_instance = null;
         isStarted = false;
         isLoaded = false;
      }
   }
}

