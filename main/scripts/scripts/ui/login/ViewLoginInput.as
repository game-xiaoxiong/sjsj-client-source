package ui.login
{
   import Loading.AdvertiseControl;
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.GlobalResource;
   import cfg.staticCFG;
   import com.adobe.serialization.json.JSON;
   import com.adobe.serialization.json.JSONParseError;
   import com.adobe.utils.StringUtil;
   import com.unicom.UnicomRateCount;
   import common.php_interface.ConnectMyFourThreeNN;
   import common.php_interface.JsUtil;
   import common.php_interface.MD5;
   import control.RegistControl;
   import control.login.LoginControl;
   import control.net.NetLoginControl;
   import control.prompt.PromptWindowControl;
   import control.ui.UILoginControl;
   import data.GameData;
   import data.LogOnData;
   import data.PlatformAuthData;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.external.ExternalInterface;
   import flash.filters.GlowFilter;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import module.ModuleWithProgressBar;
   import ui.activity.PromptMsgCanCallBack;
   import ui.base.DropLimitInput;
   import ui.base.UIFactory;
   import ui.base.XyFilterButton;
   import ui.base.XyTextButton;
   import ui.login.base.LoginCookieJar;
   import ui.login.base.LoginCookieSO;
   import ui.login.base.PasswordInput;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.DisplayTool;
   import utils.TextFieldUtil;
   import wx.collections.ArrayCollection;
   
   public final class ViewLoginInput extends ModuleWithProgressBar
   {
      
      public static var deletedUserId:Object;
      
      private static const m_openCookieJar:Boolean = true;
      
      private static const m_favoriteJS:Boolean = true;
      
      private var m_mainView:MovieClip;
      
      private var m_LoginView:Sprite;
      
      private var m_backGround:Bitmap;
      
      private var m_registerText:F_button;
      
      private var m_forgetText:F_button;
      
      private var m_loginButton:F_button;
      
      private var m_favoritesBtn:SimpleButton;
      
      private var m_accountInput:DropLimitInput;
      
      private var m_passwordInput:PasswordInput;
      
      private var m_canSend:Boolean;
      
      private var m_cookieSO:LoginCookieSO;
      
      private var m_allUserInfo:ArrayCollection;
      
      private var m_allUserName:ArrayCollection;
      
      private var m_errorTimes:int = 0;
      
      private var m_lockTimes:int = 0;
      
      private var m_timer:Timer;
      
      private var m_guestButton:XyTextButton;
      
      private var m_checkBox:F_button;
      
      private var m_processText:F_label;
      
      private var m_stepText:F_label;
      
      private var m_netNJKBtn:XyFilterButton;
      
      private var m_netGWBtn:XyFilterButton;
      
      private var m_btnRealNameRegister:F_button;
      
      private var m_dLastTime:Number;
      
      private var m_loginsvrRemem:PromptMsgCanCallBack;
      
      private var m_visible:Boolean = true;
      
      private var m_userName:String;
      
      public function ViewLoginInput()
      {
         super();
         loadSwf("LoginInput_Res");
      }
      
      public static function onFavoritesSite(param1:MouseEvent = null) : void
      {
         ExternalInterface.call("function addFavorxxoo(){try{if(document.all){window.external.addFavorite(\'http://sjsj.4399.com/\',\'神将世界\');}else if(window.sidebar){window.sidebar.addPanel(\'神将世界\',\'http://sjsj.4399.com/\',\'\');}else if(window.opera && window.print){ alert(\'请按Ctrl键 + D， 将神将世界添加到收藏夹\');}else{ alert(\'请按Ctrl键 + D， 将神将世界添加到收藏夹\'); }}catch(e){alert(\'未知浏览器，请手动添加到收藏夹^o^\');}}");
      }
      
      public function showOrHide(param1:Boolean) : void
      {
         if(m_mainView)
         {
            m_mainView.visible = param1;
         }
         m_visible = param1;
      }
      
      override protected function pushAllMovingObjects() : void
      {
         super.pushAllMovingObjects();
         pushMovingObject(m_favoritesBtn);
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         init();
         pushAllMovingObjects();
         UILoginControl.getInstance().m_hintLoginConnect.init();
         mouseEnabled = false;
         tabEnabled = false;
         this.m_accountInput.textField.addEventListener("focusIn",onFocusInHander);
         this.getCookie();
      }
      
      private function onFocusInHander(param1:FocusEvent) : void
      {
         if(this.m_accountInput.text == "请输入4399账号")
         {
            this.m_accountInput.text = "";
         }
      }
      
      public function get username() : String
      {
         return m_userName;
      }
      
      public function lockUserName() : void
      {
         m_userName = StringUtil.trim(m_accountInput.text).toLowerCase();
         staticCFG.userNameMD5 = MD5.hash(m_userName);
      }
      
      public function get password() : String
      {
         return m_passwordInput.text;
      }
      
      public function setUserInfo(param1:String, param2:String) : void
      {
         this.m_accountInput.text = param1;
         this.m_passwordInput.text = param2;
         this.m_checkBox.selected = false;
      }
      
      public function lock(param1:Boolean) : void
      {
         mouseChildren = !param1;
      }
      
      public function clearInputs() : void
      {
         m_passwordInput.text = "";
         if(stage)
         {
            stage.focus = m_accountInput.textField;
            m_accountInput.setSelection(0,m_accountInput.textField.length);
         }
         m_canSend = true;
      }
      
      public function buttonClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:Object = null;
         if(m_canSend)
         {
            m_canSend = false;
            lockUserName();
            _loc3_ = false;
            _loc2_ = JsUtil.getUrlParamsObject();
            if(_loc2_ && _loc2_.hasOwnProperty("inside"))
            {
               _loc3_ = true;
            }
            if(LoadingConf.g_isMobile)
            {
               _loc3_ = true;
            }
            if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer) || _loc3_)
            {
               this.setCurrUser();
               dispatchEvent(new Event("connect"));
               return;
            }
            LoginControl.getInstance().showLoginProcessMsg("开始平台认证...");
            ConnectMyFourThreeNN.AskUsernameAndPsw(username,password,onCheckPwd);
            UnicomRateCount.GetInstance().SetTimerToSendError(103,"",0,2000);
            m_dLastTime = getTimer();
            staticCFG.userName = username;
            PromptWindowControl.getInstance().removePromptWindow(m_loginsvrRemem);
         }
      }
      
      private function onCheckBoxClickHandler(param1:MouseEvent) : void
      {
         m_checkBox.selected = !m_checkBox.selected;
         if(this.m_checkBox.selected == true)
         {
            this.m_checkBox.selected = false;
            param1.stopPropagation();
            if(!m_loginsvrRemem)
            {
               m_loginsvrRemem = new PromptMsgCanCallBack("如果不是你自己的电脑，不要选择记住密码哦！","温馨提示",3,selCheckBox);
            }
            PromptWindowControl.getInstance().prompt(m_loginsvrRemem);
         }
      }
      
      public function selCheckBox() : void
      {
         this.m_checkBox.selected = true;
      }
      
      public function showNetBtn() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:TextField = null;
         var _loc1_:* = null;
         if(!this.m_netGWBtn)
         {
            this.m_netGWBtn = new XyFilterButton("SJ_Net_GWSJ");
            this.m_netNJKBtn = new XyFilterButton("SJ_Net_RZM");
         }
         this.mouseChildren = true;
         this.m_LoginView.visible = false;
         UILoginControl.getInstance().m_hintLoginConnect.visible = false;
         _loc3_ = TextFieldUtil.getCommonTextField();
         _loc3_.width = 300;
         _loc3_.wordWrap = true;
         _loc3_.filters = [new GlowFilter(0,1,2,2,3,3)];
         _loc3_.htmlText = "<font bold=\"true\" face=\"黑体\" size=\"25\" color=\"#FFFFFF\">\n\n勇猛的武将们：\n\n\n</font><font bold=\"true\" face=\"黑体\" size=\"20\" color=\"#FF6100\">     服务器爆满，请耐心等待！\n</font><font bold=\"true\" face=\"黑体\" size=\"16\" color=\"#FFFFFF\">\n\n\n                 4399神将世界运营组</font>";
         _loc3_.x = 350;
         _loc3_.y = 150;
         _loc2_ = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         _loc2_.width = 350;
         _loc2_.height = 300;
         _loc2_.x = _loc3_.x - 25;
         _loc2_.y = _loc3_.y - 25;
         this.m_netGWBtn.x = 1000 / 2 - this.m_netGWBtn.width - 10;
         this.m_netNJKBtn.x = 510;
         this.m_netGWBtn.addEventListener("click",onNetClickHandle);
         this.m_netNJKBtn.addEventListener("click",onNetClickHandle);
         this.m_netGWBtn.y = 480;
         this.m_netNJKBtn.y = this.m_netGWBtn.y;
         this.addChild(_loc2_);
         this.addChild(this.m_netGWBtn);
         this.addChild(this.m_netNJKBtn);
         this.addChild(_loc3_);
      }
      
      private function onNetClickHandle(param1:MouseEvent) : void
      {
         if(param1.currentTarget == this.m_netGWBtn)
         {
            navigateToURL(new URLRequest("http://news.4399.com/guaiwushijie/"),"_blank");
         }
         else
         {
            navigateToURL(new URLRequest("http://www.renzhemao.com/"),"_blank");
         }
      }
      
      private function onCheckPwd(param1:Event) : void
      {
         var _loc2_:Date = null;
         var _loc4_:Object = null;
         var _loc3_:Object = null;
         (param1.target as Loader).removeEventListener("complete",onCheckPwd);
         UnicomRateCount.GetInstance().StopTimerByErrorCode(103);
         var _loc7_:Number = getTimer() - m_dLastTime;
         if(_loc7_ >= 2000)
         {
            UnicomRateCount.GetInstance().SendNetErrorLog(101,0,String(_loc7_));
         }
         if(param1 is IOErrorEvent)
         {
            UnicomRateCount.GetInstance().SendNetErrorLog(102,0,"0");
            return;
         }
         if(param1 == null)
         {
            trace("数据填写错误");
            return;
         }
         if(!LoadingConf.g_releaseVer || Boolean(LoadingConf.g_insideVer))
         {
            LoginControl.getInstance().showLoginProcessMsg("平台认证成功...");
            trace("登录成功!");
            this.setCurrUser();
            _loc2_ = new Date();
            LogOnData.time = Math.floor(_loc2_.getTime() / 1000);
            LogOnData.uid = 0;
            LogOnData.limit = 0;
            dispatchEvent(new Event("connect"));
            UILoginControl.getInstance().m_formLoginInput.setProcessText("");
            return;
         }
         try
         {
            _loc4_ = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
         }
         catch(err:JSONParseError)
         {
            LoginControl.getInstance().showLoginErrorMsg(101);
            m_canSend = true;
            return;
         }
         var _loc5_:int = int(_loc4_["code"]);
         if(_loc5_ == 100)
         {
            LoginControl.getInstance().showLoginProcessMsg("平台认证成功...");
            trace("登录成功!");
            for(var _loc6_:String in _loc4_["result"])
            {
               trace("登陆收到的信息：persons[\"result\"][",_loc6_,"]   is  ",_loc4_["result"][_loc6_]);
            }
            this.setCurrUser();
            _loc3_ = _loc4_.result;
            LogOnData.time = _loc3_["time"];
            LogOnData.token = (_loc3_["token"] as String).toUpperCase();
            LogOnData.uid = _loc3_["uid"];
            if(LogOnData.uid == 9526615)
            {
               PromptControl.getInstance().autoDestroyText(LogOnData.token);
            }
            LogOnData.limit = _loc3_["limit"];
            dispatchEvent(new Event("connect"));
            UILoginControl.getInstance().m_formLoginInput.setProcessText("");
            return;
         }
         if(_loc5_ == 202 && m_passwordInput.text.length > 0)
         {
            _loc5_ = 203;
         }
         if(_loc5_ == 201 || _loc5_ == 203 || _loc5_ == 204)
         {
            onPassWordError();
            UnicomRateCount.GetInstance().SendNetErrorLog(214);
         }
         m_passwordInput.text = "";
         LoginControl.getInstance().showLoginErrorMsg(_loc5_);
         m_canSend = true;
      }
      
      private function onPassWordError() : void
      {
         m_errorTimes = m_errorTimes + 1;
         if(m_errorTimes >= 5)
         {
            lock(true);
            if(!m_timer)
            {
               m_timer = new Timer(1000);
            }
            m_timer.reset();
            m_timer.repeatCount = 15 + 5 * m_lockTimes;
            m_timer.start();
            m_timer.addEventListener("timer",showTimeCount);
            m_timer.addEventListener("timerComplete",onTimerComplete);
            showTimeCount(null);
            m_lockTimes = m_lockTimes + 1;
         }
      }
      
      private function showTimeCount(param1:TimerEvent) : void
      {
         setProcessText("账号密码不正确，请" + (m_timer.repeatCount - m_timer.currentCount) + "秒后再试。");
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         lock(false);
         m_timer.stop();
         setProcessText("");
         if(m_LoginView.visible == true)
         {
            stage.focus = m_passwordInput.textField;
         }
      }
      
      private function onGuestModule(param1:MouseEvent) : void
      {
         GameData.g_loginType = 1;
         NetLoginControl.getInstance().autoConnect("","");
         UILoginControl.getInstance().m_hintLoginConnect.hint("Login_Status_Watting");
         UILoginControl.getInstance().m_formLoginInput.lock(true);
      }
      
      private function onInputEnterDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            if(this.m_accountInput.text == "")
            {
               this.stage.focus = this.m_accountInput.textField;
            }
            else if(this.m_passwordInput.text == "" && this.stage.focus != this.m_passwordInput.textField)
            {
               this.stage.focus = this.m_passwordInput.textField;
            }
         }
      }
      
      private function loginLinkHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case m_registerText:
               this.openRegisterWin(null);
               break;
            case m_forgetText:
               navigateToURL(new URLRequest("http://web.4399.com/pwd/"));
         }
      }
      
      private function openRegisterWin(param1:Event) : void
      {
         RegistControl.getInstance().showRegistPanel();
         AdvertiseControl.getInstance().removeEventListener("Register",this.openRegisterWin);
      }
      
      override public function destroy() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:Bitmap = null;
         super.destroy();
         while(this.m_LoginView.numChildren)
         {
            _loc1_ = this.m_LoginView.getChildAt(0);
            this.m_LoginView.removeChildAt(0);
            if(_loc1_ is Bitmap)
            {
               _loc2_ = _loc1_ as Bitmap;
               _loc2_.bitmapData.dispose();
               _loc2_ = null;
            }
            else
            {
               DisplayTool.destroy(_loc1_);
            }
         }
         while(this.numChildren)
         {
            _loc1_ = this.getChildAt(0);
            this.removeChildAt(0);
            if(_loc1_ is Bitmap)
            {
               _loc2_ = _loc1_ as Bitmap;
               _loc2_.bitmapData.dispose();
               _loc2_ = null;
            }
            else
            {
               DisplayTool.destroy(_loc1_);
            }
         }
         _loc1_ = null;
         m_registerText = null;
         m_forgetText = null;
         m_loginButton = null;
         m_favoritesBtn = null;
         m_accountInput = null;
         m_passwordInput = null;
         m_cookieSO = null;
         m_allUserInfo = null;
         m_allUserName = null;
         m_guestButton = null;
         m_checkBox = null;
         m_processText = null;
         m_stepText = null;
         m_LoginView = null;
         m_netNJKBtn = null;
         m_netGWBtn = null;
         m_backGround = null;
         m_mainView = null;
         Global.g_ResourcesManager.deleteRes("Login_BackGround");
         Global.g_ResourcesManager.deleteRes("Login_Frame");
         Global.g_ResourcesManager.deleteRes("Login_Logo");
         Global.g_ResourcesManager.deleteRes("SJ_LoginView_BackGround");
      }
      
      override public function init() : void
      {
         m_backGround = UIFactory.getBitmap("SJ_LoginView_BackGround");
         addChild(m_backGround);
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_LoginInputView") as MovieClip;
         m_mainView.visible = m_visible;
         addChild(m_mainView);
         this.m_LoginView = new Sprite();
         this.addChild(this.m_LoginView);
         this.m_cookieSO = new LoginCookieSO();
         m_accountInput = new DropLimitInput(m_mainView["fla_mcAccountInput"]);
         m_accountInput.textField.tabIndex = 1;
         m_accountInput.text = "请输入4399账号";
         m_accountInput.limitChars = 30;
         m_accountInput.limitEnter = true;
         m_accountInput.addEventListener("clear",onClearOneUserName);
         m_accountInput.addEventListener("change",this.resetPassWord);
         m_accountInput.addEventListener("keyDown",onInputEnterDown);
         m_guestButton = new XyTextButton();
         m_guestButton.labelText = "游客方式";
         var _loc1_:int = m_accountInput.x + m_accountInput.width + 5;
         m_guestButton.move(_loc1_,250);
         m_passwordInput = new PasswordInput(m_mainView["fla_mcPasswordInput"]);
         m_passwordInput.textField.tabIndex = 2;
         m_passwordInput.displayAsPassword = true;
         m_passwordInput.limitChars = 20;
         m_passwordInput.limitEnter = true;
         m_passwordInput.text = "";
         m_registerText = new F_button(m_mainView["fla_btnRegister"]);
         m_registerText.addEventListener("click",loginLinkHandler);
         m_forgetText = new F_button(m_mainView["fla_btnForget"] as SimpleButton);
         m_forgetText.addEventListener("click",loginLinkHandler);
         m_processText = new F_label(m_mainView["fla_mcTips"]);
         m_processText.text = "";
         m_stepText = m_processText;
         m_checkBox = new F_button(m_mainView["fla_btnCheckBox"]);
         m_checkBox.addEventListener("click",onCheckBoxClickHandler);
         m_loginButton = new F_button(m_mainView["fla_btnLogin"]);
         m_loginButton.addEventListener("click",buttonClickHandler);
         m_favoritesBtn = m_mainView["fla_btnFavorites"];
         m_favoritesBtn.addEventListener("click",onFavoritesSite);
         m_btnRealNameRegister = new F_button(m_mainView["fla_btnRealNameRegister"] as SimpleButton);
         m_canSend = true;
         if(PlatformAuthData.uid == 0)
         {
            if(AdvertiseControl.getInstance().m_isRegister == true)
            {
               this.openRegisterWin(null);
            }
            else if(AdvertiseControl.getInstance().m_isStarGame == false)
            {
               AdvertiseControl.getInstance().addEventListener("Register",this.openRegisterWin);
            }
         }
         m_btnRealNameRegister.addEventListener("click",onRealNameRegisterClick);
      }
      
      private function onRealNameRegisterClick(param1:MouseEvent) : void
      {
         var _loc2_:String = "http://u.4399.com/user/realname";
         navigateToURL(new URLRequest(_loc2_),"_blank");
      }
      
      public function setProcessText(param1:String) : void
      {
         m_processText.htmlText = "<a href=\'event:register\'>" + param1 + "</a>";
      }
      
      public function setStepText(param1:String) : void
      {
         m_stepText.htmlText = "<a href=\'event:register\'>" + param1 + "</a>";
      }
      
      private function getCookie() : void
      {
         var _loc1_:Object = null;
         this.m_allUserInfo = this.m_cookieSO.getAllUserInfo();
         this.m_allUserName = this.m_cookieSO.getAllUserName();
         if(this.m_allUserInfo && this.m_allUserInfo.length == 0)
         {
            LoginCookieJar.getCookie(this.m_allUserInfo,this.m_allUserName);
         }
         this.m_accountInput.dataProvider = this.m_allUserName;
         if(!this.m_allUserInfo)
         {
            return;
         }
         _loc1_ = this.m_allUserInfo.getItemAt(0);
         if(_loc1_ && _loc1_.name)
         {
            this.m_accountInput.text = _loc1_.name;
            this.resetPassWord(null);
         }
         else if(stage)
         {
            stage.focus = this.m_accountInput.textField;
         }
      }
      
      private function onClearOneUserName(param1:LocalEvent) : void
      {
         var _loc2_:String = param1.Parameter;
         if(_loc2_ == "")
         {
            return;
         }
         var _loc3_:int = int(m_allUserName.getItemIndex(_loc2_));
         deletedUserId = m_allUserName.removeItemAt(_loc3_);
         m_allUserInfo.removeItemAt(_loc3_);
         setCurrUser();
      }
      
      private function resetPassWord(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         if(!this.m_accountInput || this.m_accountInput.text == "")
         {
            return;
         }
         if(!this.m_allUserInfo || this.m_allUserInfo.length == 0)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < this.m_allUserInfo.length)
         {
            _loc3_ = this.m_allUserInfo.getItemAt(_loc2_);
            if(_loc3_.name == this.m_accountInput.text)
            {
               if(_loc3_.passWord && _loc3_.passWord != "")
               {
                  this.m_passwordInput.text = _loc3_.passWord;
                  this.m_checkBox.selected = true;
               }
               else
               {
                  this.m_passwordInput.text = "";
                  this.m_checkBox.selected = false;
               }
               break;
            }
            this.m_passwordInput.text = "";
            this.m_checkBox.selected = false;
            _loc2_++;
         }
      }
      
      private function setCurrUser() : void
      {
         var _loc1_:Object = null;
         if(this.m_accountInput.text && this.m_accountInput.text.length)
         {
            _loc1_ = {};
            _loc1_.name = this.m_accountInput.text;
            if(this.m_checkBox.selected == true)
            {
               _loc1_.passWord = this.m_passwordInput.text;
            }
            else
            {
               _loc1_.passWord = "";
            }
            this.m_cookieSO.setCurrUser(_loc1_);
            if(!LoadingConf.g_isMobile)
            {
               LoginCookieJar.setCookie(this.m_cookieSO.getAllUserInfo());
            }
         }
      }
   }
}

