package Loading
{
   import cfg.staticCFG;
   import cookie.CacheData;
   import data.PlatformAuthData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.events.SecurityErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.FileReference;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.navigateToURL;
   import flash.utils.getTimer;
   import ui.checkBox.F_checkBoxGroup;
   
   public class AdvertiseControl extends EventDispatcher
   {
      
      private static var g_instance:AdvertiseControl;
      
      public static const REGISTER:String = "Register";
      
      private var m_startView:MovieClip;
      
      private var m_nightView:MovieClip;
      
      private var m_btnStart:SimpleButton;
      
      private var m_btnGWSJ:SimpleButton;
      
      private var m_btnDownLoad:SimpleButton;
      
      private var m_btnNJK2:SimpleButton;
      
      private var m_btnFavorites2:SimpleButton;
      
      private var m_btnDownLoad2:SimpleButton;
      
      private var m_btnTymy:SimpleButton;
      
      public var m_isStarGame:Boolean;
      
      public var m_isRegister:Boolean;
      
      public var m_showAdv45:Boolean;
      
      public var m_btnTip:SimpleButton;
      
      public var m_mcTipPanel:MovieClip;
      
      public var m_btnPanelClose:SimpleButton;
      
      public var m_btnPanelGo:SimpleButton;
      
      public var m_mcBg:MovieClip;
      
      public var m_mcBgNew:Vector.<MovieClip>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectLvlIndex:int;
      
      public function AdvertiseControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : AdvertiseControl
      {
         if(g_instance == null)
         {
            g_instance = new AdvertiseControl();
         }
         return g_instance;
      }
      
      public static function onDownLoadBtnClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:FileReference = new FileReference();
         var _loc3_:String = "[InternetShortcut]\n";
         _loc3_ += "URL=http://sjsj.4399.com\n";
         _loc3_ += "IconFile=http://sjsj-client.wanwan4399.com/favicon.ico\n";
         _loc3_ += "IconIndex=1";
         _loc3_ = "https://webpic.my4399.com/re/packer/sjsj/4399/3000_2/%E7%A5%9E%E5%B0%86%E4%B8%96%E7%95%8C.exe";
         navigateToURL(new URLRequest(_loc3_),"_blank");
      }
      
      public static function onFavoritesBtnClick(param1:MouseEvent = null) : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         ExternalInterface.call("function addFavorxxoo()" + "{" + "try{" + "if(document.all)" + "{window.external.addFavorite(\'http://sjsj.4399.com/\',\'神将世界\');}" + "else if(window.sidebar)" + "{window.sidebar.addPanel(\'神将世界\',\'http://sjsj.4399.com/\',\'\');}" + "else if(window.opera && window.print)" + "{ alert(\'请按Ctrl键 + D， 将神将世界添加到收藏夹\');}" + "else{ alert(\'请按Ctrl键 + D， 将神将世界添加到收藏夹\'); }" + "}catch(e){alert(\'未知浏览器，请手动添加到收藏夹^o^\');}" + "}");
      }
      
      public static function returnLogin() : void
      {
         staticCFG.preventLogoutTip = true;
         if(ExternalInterface.available)
         {
            if(PlatformAuthData.isMicro == 1)
            {
               ExternalInterface.call("function navigateToHomePage()" + "{" + "location.href = \'http://web.4399.com/sjsj/clients/sjsj_20220818_dlq/login.html\'" + "}");
            }
            else
            {
               navigateToURL(new URLRequest("start.html"),"_self");
            }
         }
      }
      
      private function init() : void
      {
         this.m_mcBgNew = new Vector.<MovieClip>();
         this.m_startView = LoadingConf.g_advertisement["fla_mcStartView"];
         this.m_nightView = LoadingConf.g_advertisement["fla_mcNightView"];
         this.m_mcBg = this.m_startView["fla_mcBg"];
         this.m_mcBg.gotoAndStop(1);
         this.m_btnStart = this.m_startView["fla_btnStart"];
         this.m_btnGWSJ = this.m_startView["fla_btnGWSJ"];
         this.m_btnTymy = this.m_startView["fla_btnTymy"];
         this.m_btnDownLoad = this.m_startView["fla_btnDownLoad"];
         this.m_btnDownLoad2 = this.m_nightView["fla_btnDownLoad"];
         this.m_btnNJK2 = this.m_nightView["m_nkStudiosBtn"];
         this.m_btnFavorites2 = this.m_nightView["m_nkFavoritesBtn"];
         this.m_btnTip = this.m_startView["fla_btnTip"];
         this.m_mcTipPanel = this.m_startView["fla_mcTipPanel"];
         this.m_mcTipPanel.visible = false;
         this.m_btnPanelClose = this.m_startView["fla_mcTipPanel"]["fla_btnClose"];
         this.m_btnPanelGo = this.m_startView["fla_mcTipPanel"]["fla_btnGo"];
         this.m_checkboxGroup = new F_checkBoxGroup();
         var _loc1_:int = 1;
         while(_loc1_ <= 2)
         {
            this.m_checkboxGroup.pushCheckBoxMc(this.m_startView["fla_select"]["fla_checkBox" + _loc1_] as MovieClip);
            this.m_mcBgNew.push(this.m_startView["fla_mcBgNew" + _loc1_]);
            this.m_mcBgNew[_loc1_ - 1].visible = false;
            _loc1_++;
         }
         this.m_checkboxGroup.selectLimit = 1;
         this.m_selectLvlIndex = this.getDefaultCheckIndex();
         this.m_mcBgNew[this.m_selectLvlIndex - 1].visible = true;
         this.m_checkboxGroup.selectItem(this.m_selectLvlIndex);
      }
      
      private function getSelectServer() : int
      {
         var _loc1_:Boolean = CacheData.getInstance().SelectServerEffState;
         return _loc1_ == true ? 2 : 1;
      }
      
      private function addListener() : void
      {
         if(!LoadingConf.g_advertisement)
         {
            return;
         }
         this.m_btnStart.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnGWSJ.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnTymy.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnDownLoad.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnNJK2.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnFavorites2.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnDownLoad2.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnTip.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnPanelClose.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnPanelGo.addEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_checkboxGroup.addEventListener(MouseEvent.CLICK,this.onCheckBoxClick);
      }
      
      private function removeListener() : void
      {
         this.m_btnStart.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnGWSJ.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnTymy.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnDownLoad.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnNJK2.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnFavorites2.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnDownLoad2.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnTip.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnPanelClose.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_btnPanelGo.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandle);
         this.m_checkboxGroup.removeEventListener(MouseEvent.CLICK,this.onCheckBoxClick);
      }
      
      public function resetView() : void
      {
         if(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer)
         {
            this.getTimeFromServer();
         }
         else
         {
            this.showEnterGamePage();
         }
      }
      
      public function showAdvPage() : void
      {
         this.m_nightView["fla_mcFridayView"].visible = this.m_showAdv45;
         this.m_nightView.visible = true;
         this.m_startView.visible = false;
         this.addListener();
      }
      
      private function showEnterGamePage() : void
      {
         this.m_nightView.visible = false;
         this.m_startView.visible = true;
         this.addListener();
      }
      
      private function onMouseClickHandle(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         switch(param1.currentTarget)
         {
            case this.m_btnTip:
               this.m_mcTipPanel.visible = true;
               break;
            case this.m_btnPanelClose:
            case this.m_btnPanelGo:
               this.m_mcTipPanel.visible = false;
               break;
            case this.m_btnFavorites2:
               onFavoritesBtnClick();
               break;
            case this.m_btnStart:
               this.onStarGameBtnClick();
               this.destroy();
               break;
            case this.m_btnGWSJ:
               navigateToURL(new URLRequest("http://gwsj.4399.com/"),"_blank");
               break;
            case this.m_btnDownLoad:
            case this.m_btnDownLoad2:
               onDownLoadBtnClick();
               break;
            case this.m_btnNJK2:
               navigateToURL(new URLRequest("http://www.renzhemao.com/"),"_blank");
               break;
            case this.m_btnTymy:
               navigateToURL(new URLRequest("http://tymy.4399sy.com/"),"_blank");
               break;
            default:
               return;
         }
      }
      
      private function getDefaultCheckIndex() : int
      {
         this.m_selectLvlIndex = 1;
         var _loc1_:Boolean = CacheData.getInstance().SelectServerEffState;
         if(_loc1_ == true)
         {
            this.m_selectLvlIndex = 2;
         }
         return this.m_selectLvlIndex;
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.m_checkboxGroup.firstSelectedItem();
         var _loc3_:int = 0;
         while(_loc3_ < this.m_mcBgNew.length)
         {
            this.m_mcBgNew[_loc3_].visible = false;
            _loc3_++;
         }
         this.m_mcBgNew[_loc2_ - 1].visible = true;
         this.m_selectLvlIndex = _loc2_;
         CacheData.getInstance().SelectServerEffState = _loc2_ == 1 ? false : true;
      }
      
      private function onLoadingError(param1:IOErrorEvent) : void
      {
      }
      
      private function onRegisterBtnClick() : void
      {
         this.m_isRegister = true;
         this.dispatchEvent(new Event(REGISTER));
         this.destroy();
      }
      
      private function onStarGameBtnClick() : void
      {
         this.m_isStarGame = true;
         this.destroy();
      }
      
      private function checkNightShutdown() : Boolean
      {
         var _loc1_:Date = new Date();
         var _loc2_:int = _loc1_.getHours();
         this.m_showAdv45 = false;
         if(_loc1_.day == 5)
         {
            if(_loc2_ >= 9 && _loc2_ < 23)
            {
               return false;
            }
         }
         else if(_loc2_ >= 6 && _loc2_ < 23)
         {
            return false;
         }
         return true;
      }
      
      private function getTimeFromServer() : void
      {
         var _loc1_:URLLoader = new URLLoader();
         var _loc2_:int = getTimer();
         var _loc3_:URLRequest = new URLRequest("http://sjsj-client.wanwan4399.com/www_sjsj/time3.php?" + _loc2_.toString());
         _loc3_.method = URLRequestMethod.POST;
         _loc1_.dataFormat = URLLoaderDataFormat.TEXT;
         _loc1_.addEventListener(Event.COMPLETE,this.onTimeFinish,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.DISK_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.NETWORK_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.VERIFY_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.load(_loc3_);
      }
      
      private function onTimeIOError(param1:Event) : void
      {
         this.showAdvPage();
      }
      
      protected function onTimeFinish(param1:Event) : void
      {
         var _loc6_:Boolean = false;
         var _loc2_:URLLoader = param1.target as URLLoader;
         var _loc3_:String = _loc2_.data as String;
         var _loc4_:Array = _loc3_.split(",");
         if(_loc4_[1] == "1")
         {
            this.showAdvPage();
            return;
         }
         var _loc5_:Array = _loc4_[0].split(" ");
         var _loc7_:String = _loc5_[0] as String;
         _loc3_ = _loc5_[2] as String;
         var _loc8_:Array = _loc3_.split(":");
         this.m_showAdv45 = false;
         if((_loc7_ == "Thursday" || _loc7_ == "Thurs" || _loc7_ == "星期四") && _loc5_[1] != "20140130")
         {
            _loc6_ = true;
         }
         else
         {
            _loc6_ = false;
         }
         var _loc9_:Boolean = false;
         var _loc10_:int = int(_loc8_[0]);
         var _loc11_:int = 1;
         var _loc12_:int = 23;
         if(_loc5_[1] == "2012-06-15")
         {
            this.m_showAdv45 = true;
            _loc11_ = 9;
         }
         if(_loc10_ >= _loc11_ && _loc10_ < _loc12_)
         {
            _loc9_ = true;
         }
         if(_loc9_ == false)
         {
            this.showAdvPage();
            return;
         }
         this.showEnterGamePage();
      }
      
      public function destroy() : void
      {
         LoadingTool.stopMovieClip(LoadingConf.g_advertisement);
         LoadingTool.removeFromStage(LoadingConf.g_advertisement);
         this.removeListener();
      }
   }
}

