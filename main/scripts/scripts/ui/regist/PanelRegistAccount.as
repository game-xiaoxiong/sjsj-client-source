package ui.regist
{
   import Loading.AdvertiseControl;
   import cfg.Global;
   import com.adobe.serialization.json.JSON;
   import common.php_interface.ConnectMyFourThreeNN;
   import control.RegistControl;
   import control.ui.UILoginControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import ui.base.AccountTextInput;
   import ui.login.ViewLoginInput;
   import ui.login.base.registTipLab;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class PanelRegistAccount extends UIComponent
   {
      
      public const PACKSTR:String = "ui.regist.PanelRegistAccount";
      
      private var m_mainView:MovieClip;
      
      private var m_registView:MovieClip;
      
      private var m_quickRegist:MovieClip;
      
      private var m_successView:MovieClip;
      
      private var m_tab:F_tabBar;
      
      private var m_accountInput:registTipLab;
      
      private var m_pwdInput:registTipLab;
      
      private var m_repwdInput:registTipLab;
      
      private var m_qqInput:registTipLab;
      
      private var m_regist:F_button;
      
      private var m_back:F_button;
      
      private var m_favoritesBtn:SimpleButton;
      
      private var _goClause:F_button;
      
      private var m_isAutoReg:Boolean;
      
      public function PanelRegistAccount()
      {
         super();
         m_isAutoReg = true;
      }
      
      public static function checkPwd(param1:String) : int
      {
         var _loc2_:int = 0;
         if(hasEnglish(param1))
         {
            _loc2_++;
         }
         if(hasNumber(param1))
         {
            _loc2_++;
         }
         if(hasSymbol(param1))
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      public static function hasEnglish(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc3_:RegExp = /[A-Za-z]+/;
         var _loc2_:Object = _loc3_.exec(param1);
         if(_loc2_ == null)
         {
            return false;
         }
         return true;
      }
      
      public static function hasNumber(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc3_:RegExp = /[0-9]+/;
         var _loc2_:Object = _loc3_.exec(param1);
         if(_loc2_ == null)
         {
            return false;
         }
         return true;
      }
      
      public static function hasSymbol(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc3_:RegExp = /[^\da-zA-Z]+/;
         var _loc2_:Object = _loc3_.exec(param1);
         if(_loc2_ == null)
         {
            return false;
         }
         return true;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Regist_Panel") as MovieClip;
         addElement(m_mainView);
         m_registView = m_mainView["fla_mcRegistPanel"];
         m_successView = m_mainView["fla_mcRegistSuccess"];
         m_successView.visible = false;
         m_accountInput = new registTipLab(m_registView["fla_mcUserNameInput"],true);
         m_accountInput.maxChars = 20;
         m_accountInput.restrict = "0-9a-zA-Z";
         m_accountInput.addEventListener(AccountTextInput.CHECK_ACCOUNT,handleCheckAccount);
         m_pwdInput = new registTipLab(m_registView["fla_mcPassWorInput"],true);
         m_pwdInput.maxChars = 20;
         m_pwdInput.restrict = "^ ";
         m_repwdInput = new registTipLab(m_registView["fla_mcRpPassWorInput"],true);
         m_repwdInput.maxChars = 20;
         m_repwdInput.restrict = "^ ";
         m_qqInput = new registTipLab(m_registView["fla_mcQQNumberInput"],true);
         m_qqInput.restrict = "0-9";
         m_qqInput.maxChars = 12;
         m_pwdInput.textField.addEventListener("focusOut",this.checkInput);
         m_repwdInput.textField.addEventListener("focusOut",this.checkInput);
         m_qqInput.textField.addEventListener("focusOut",this.checkInput);
         m_pwdInput.addEventListener(AccountTextInput.CHECK_ACCOUNT,this.checkInput);
         m_repwdInput.addEventListener(AccountTextInput.CHECK_ACCOUNT,this.checkInput);
         m_qqInput.addEventListener(AccountTextInput.CHECK_ACCOUNT,this.checkInput);
         this.m_pwdInput.displayAsPassword = true;
         this.m_repwdInput.displayAsPassword = true;
         _goClause = new F_button(m_registView["fla_mGoClause"]);
         _goClause.selected = true;
         _goClause.addEventListener("click",onChangeAgree);
         var _loc1_:F_button = new F_button(m_registView["fla_btnUrlClause"]);
         _loc1_.addEventListener("click",onGoToRegistUrl);
         this.m_regist = new F_button(m_registView["fla_btnRegist"]);
         this.m_regist.visible = true;
         m_regist.enabled = false;
         m_regist.addEventListener("click",registHandler);
         m_favoritesBtn = m_registView["fla_btnFavorites"] as SimpleButton;
         m_favoritesBtn.addEventListener("click",AdvertiseControl.onFavoritesBtnClick);
         this.m_back = new F_button(m_registView["fla_btnBack"]);
         this.m_back.addEventListener("click",this.onBackHandler);
         m_quickRegist = m_registView["fla_mcQuickRegist"];
         m_tab = new F_tabBar();
         m_tab.pushSimpleBtn(m_registView["fla_btnAutoReg"]);
         m_tab.pushSimpleBtn(m_registView["fla_btnNormalReg"]);
         m_tab.addEventListener("itemClick",onTabBarClick);
         m_tab.selectIndex = 1;
         m_favoritesBtn.tabIndex = 0;
         (m_accountInput.getSelf() as TextField).tabIndex = 1;
         (m_pwdInput.getSelf() as TextField).tabIndex = 2;
         (m_repwdInput.getSelf() as TextField).tabIndex = 3;
         (m_qqInput.getSelf() as TextField).tabIndex = 4;
      }
      
      private function onTabBarClick(param1:ItemClickEvent) : void
      {
         switch(int(m_tab.selectIndex) - 1)
         {
            case 0:
               m_isAutoReg = true;
               m_quickRegist.visible = true;
               m_accountInput.visible = false;
               break;
            case 1:
               m_isAutoReg = false;
               m_quickRegist.visible = false;
               m_accountInput.visible = true;
         }
         checkAll();
      }
      
      private function setTipsText(param1:String, param2:Boolean = false) : void
      {
         if(param2 == false)
         {
         }
      }
      
      private function checkInput(param1:Event) : void
      {
         var _loc2_:int = 0;
         switch(param1.currentTarget)
         {
            case m_pwdInput:
            case m_pwdInput.textField:
               _loc2_ = checkPwd(this.m_pwdInput.text);
               if(_loc2_ == 1)
               {
                  this.m_pwdInput.setTip("低",true);
               }
               if(_loc2_ == 2)
               {
                  this.m_pwdInput.setTip("中",true);
               }
               if(_loc2_ == 3)
               {
                  this.m_pwdInput.setTip("高",true);
               }
               if(m_pwdInput.text == "")
               {
                  this.m_pwdInput.setTip("密码不能为空",false);
               }
               else if(this.m_pwdInput.textField.length < 6)
               {
                  this.m_pwdInput.setTip("密码过短",false);
               }
               if(this.m_repwdInput.text != "" && this.m_repwdInput.text != this.m_pwdInput.text)
               {
                  this.m_repwdInput.setTip("登录密码与确认密码不一致",false);
               }
               break;
            case m_repwdInput:
            case m_repwdInput.textField:
               if(this.m_repwdInput.text == this.m_pwdInput.text)
               {
                  if(this.m_repwdInput.text == "")
                  {
                     this.m_repwdInput.setTip("请输入密码",false);
                  }
                  else
                  {
                     this.m_repwdInput.setTip("",true);
                  }
               }
               else
               {
                  this.m_repwdInput.setTip("登录密码与确认密码不一致",false);
               }
               break;
            case m_qqInput:
            case m_qqInput.textField:
               if(this.m_qqInput.textField.length < 5)
               {
                  this.m_qqInput.setTip("长度为5-12个数字",false);
               }
               else if(this.m_qqInput.text.indexOf("@") == -1 && !this.isQQNumber(this.m_qqInput.text))
               {
                  this.m_qqInput.setTip("邮箱或QQ号无效，请重新输入",false);
               }
               else
               {
                  this.m_qqInput.setTip("",true);
               }
         }
         checkAll();
      }
      
      private function checkAll() : Boolean
      {
         m_regist.enabled = false;
         if(this.m_accountInput.isCorrect() == false && m_isAutoReg == false)
         {
            return false;
         }
         if(this.m_pwdInput.isCorrect() == false)
         {
            return false;
         }
         if(this.m_repwdInput.isCorrect() == false)
         {
            return false;
         }
         if(this.m_qqInput.isCorrect() == false)
         {
            return false;
         }
         if(_goClause.selected)
         {
            m_regist.enabled = true;
         }
         else
         {
            m_regist.enabled = false;
         }
         return true;
      }
      
      private function isQQNumber(param1:String) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(!(param1.charAt(_loc2_) >= "0" && param1.charAt(_loc2_) <= "9"))
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      private function handleCheckAccount(param1:Event) : void
      {
         var _loc2_:int = int(m_accountInput.text.length);
         if(_loc2_ < 3 || _loc2_ > 20)
         {
            this.m_accountInput.setTip("账号长度必须在6-20之间!",false);
            checkAll();
            return;
         }
         ConnectMyFourThreeNN.CheckUserName(this.m_accountInput.text,callbackCheckUserName);
      }
      
      private function callbackCheckUserName(param1:Event) : void
      {
         var _loc2_:Object = null;
         if(param1 == null)
         {
            this.setTipsText("");
         }
         else
         {
            _loc2_ = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
            switch(_loc2_["code"])
            {
               case 100:
                  this.m_accountInput.setTip("账号可用",true);
                  break;
               case 220:
                  this.m_accountInput.setTip("只允许包含字母和数字",false);
                  break;
               case 221:
                  this.m_accountInput.setTip("账号已经被使用",false);
                  break;
               case 222:
                  this.m_accountInput.setTip("只允许包含字母和数字",false);
                  break;
               case 223:
                  this.m_accountInput.setTip("只允许包含字母和数字",false);
                  break;
               case 224:
                  this.m_accountInput.setTip("账号只允许包含字母和数字",false);
                  break;
               case 225:
                  this.m_accountInput.setTip("账号不允许包含4399字样",false);
                  break;
               case 101:
                  this.m_accountInput.setTip("账号有非法字符",false);
                  break;
               default:
                  this.m_accountInput.setTip("",false);
            }
         }
         checkAll();
      }
      
      public function regisVisible() : Boolean
      {
         if(m_registView && m_registView.visible)
         {
            return true;
         }
         return false;
      }
      
      public function registHandler(param1:MouseEvent = null) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         if(!param1)
         {
            Global.g_Stage.focus = null;
         }
         if(m_pwdInput.text != m_repwdInput.text)
         {
            this.m_repwdInput.setTip("两次密码不一致",false);
            return;
         }
         if(!m_isAutoReg)
         {
            _loc4_ = int(m_accountInput.text.length);
            if(_loc4_ < 6 || _loc4_ > 20)
            {
               this.m_accountInput.setTip("账号长度必须在6-20之间!",false);
               return;
            }
         }
         var _loc2_:int = int(m_pwdInput.text.length);
         if(_loc2_ < 6 || _loc2_ > 20)
         {
            this.m_repwdInput.setTip("密码长度必须是6-20个字符!",false);
            return;
         }
         if(this.checkAll() == false)
         {
            return;
         }
         var _loc3_:String = m_qqInput.text;
         if(_loc3_.indexOf("@") == -1)
         {
            _loc3_ += "@qq.com";
         }
         if(!m_isAutoReg)
         {
            _loc5_ = {
               "username":m_accountInput.text.toLowerCase(),
               "password":m_pwdInput.text,
               "definepsw":m_repwdInput.text,
               "email":_loc3_
            };
            ConnectMyFourThreeNN.AskToReg(m_isAutoReg,_loc5_,callbackRegist);
         }
         else
         {
            _loc5_ = {
               "password":m_pwdInput.text,
               "definepsw":m_repwdInput.text,
               "email":_loc3_
            };
            ConnectMyFourThreeNN.AskToReg(m_isAutoReg,_loc5_,callbackAutoRegist);
         }
      }
      
      private function registSuccess() : void
      {
         var _loc2_:F_label = null;
         var _loc5_:F_label = null;
         var _loc7_:F_label = null;
         var _loc3_:F_button = null;
         var _loc6_:F_button = null;
         m_registView.visible = false;
         m_successView.visible = true;
         _loc2_ = new F_label(m_successView["fla_textUserName"]);
         _loc5_ = new F_label(m_successView["fla_textPassWord"]);
         _loc7_ = new F_label(m_successView["fla_textEmail"]);
         _loc2_.textField.tabIndex = 6;
         _loc5_.textField.tabIndex = 7;
         _loc7_.textField.tabIndex = 8;
         _loc2_.text = m_accountInput.text;
         _loc5_.text = m_pwdInput.text;
         _loc7_.text = m_qqInput.text + "@qq.com";
         _loc6_ = new F_button(m_successView["fla_btnFavorites"]);
         _loc3_ = new F_button(m_successView["fla_btnStart"]);
         _loc3_.addEventListener("click",onStartGameClick);
         _loc6_.addEventListener("click",ViewLoginInput.onFavoritesSite);
         _loc6_.button.tabIndex = 5;
         var _loc1_:F_button = new F_button(m_successView["fla_btnFavorites"]);
         _loc1_.addEventListener("click",AdvertiseControl.onFavoritesBtnClick);
         var _loc4_:PanelSaveAccount = new PanelSaveAccount(this.m_accountInput.text,this.m_pwdInput.text,this.m_qqInput.text);
         _loc4_.show();
         _loc4_.move(110,80);
      }
      
      public function onStartGameClick(param1:MouseEvent) : void
      {
         UILoginControl.getInstance().m_formLoginInput.setUserInfo(this.m_accountInput.text,this.m_pwdInput.text);
         UILoginControl.getInstance().m_formLoginInput.buttonClickHandler(null);
      }
      
      private function callbackRegist(param1:Event) : void
      {
         if(param1 == null)
         {
            trace("数据填写错误");
            setTipsText("注册信息错误。",false);
            return;
         }
         var _loc2_:Object = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
         switch(_loc2_["code"])
         {
            case 100:
               setTipsText("注册成功",true);
               this.registSuccess();
               break;
            case 213:
               this.m_accountInput.setTip("账号已经被使用",false);
               break;
            case 214:
               this.m_accountInput.setTip("账号长度必须在6-20之间",false);
               break;
            case 215:
               this.m_accountInput.setTip("只允许包含字母和数字",false);
               break;
            case 216:
               break;
            case 217:
               this.m_pwdInput.setTip("密码长度必须是6-20个字符",false);
               break;
            case 218:
               this.m_pwdInput.setTip("不允许帐号和密码一致",false);
               break;
            case 219:
               this.m_qqInput.setTip("您的QQ号码或邮箱不正确",false);
               break;
            case 999:
               this.m_pwdInput.setTip("IP被锁定",false);
               break;
            default:
               setTipsText("平台注册失败",false);
         }
      }
      
      private function callbackAutoRegist(param1:Event) : void
      {
         if(param1 == null)
         {
            trace("数据填写错误");
            setTipsText("注册信息错误。",false);
            return;
         }
         var _loc2_:Object = com.adobe.serialization.json.JSON.decode(URLLoader(param1.target).data);
         try
         {
            this.m_accountInput.text = _loc2_["result"]["username"];
         }
         catch(e:Error)
         {
         }
         switch(_loc2_["code"])
         {
            case 100:
               setTipsText("注册成功",true);
               this.registSuccess();
               break;
            case 231:
               this.m_accountInput.setTip("密码长度必须是6-20个字符",false);
               break;
            case 232:
               this.m_accountInput.setTip("您的QQ号码或邮箱不正确",false);
               break;
            case 233:
               this.m_accountInput.setTip("平台注册失败",false);
               break;
            case 234:
               this.m_pwdInput.setTip("您暂时无法使用快速注册功能",false);
               break;
            case 999:
               this.m_pwdInput.setTip("IP被锁定",false);
               break;
            default:
               setTipsText("平台注册失败",false);
         }
      }
      
      private function onChangeAgree(param1:MouseEvent) : void
      {
         _goClause.selected = !_goClause.selected;
         checkAll();
      }
      
      private function onGoToRegistUrl(param1:MouseEvent) : void
      {
         var _loc3_:String = "http://web.4399.com/local/200810/22-1230.html";
         var _loc2_:URLRequest = new URLRequest(_loc3_);
         try
         {
            navigateToURL(_loc2_,"_blank");
         }
         catch(e:Error)
         {
            trace("Error occurred!");
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredWidth = 400;
         measuredHeight = 210;
      }
      
      private function onBackHandler(param1:MouseEvent) : void
      {
         RegistControl.getInstance().closeRegistPanel();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function destroyBitmap() : void
      {
      }
   }
}

