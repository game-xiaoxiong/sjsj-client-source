package ui.preventIndulge
{
   import Loading.LoadingConf;
   import cfg.Global;
   import common.php_interface.ConnectMyFourThreeNN;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import data.GameData;
   import data.LogOnData;
   import data.PlatformAuthData;
   import event.GameEvent;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import net.protocol.preventIndulge.Send;
   import ui.mainUI.MainUIContorl;
   import wx.component.Label;
   
   public final class PreventIndulgeControl implements IResetResource
   {
      
      private static var g_preventIndulgeControl:PreventIndulgeControl;
      
      private var m_informationPanel:PanelInformation;
      
      private var m_notRegisterPanel:PanelNotRegister;
      
      private var m_remindPanel:PanelRemind;
      
      private var m_registerPanel:PanelRegister;
      
      private var m_clockIcon:Sprite;
      
      private var m_clock:PreventIndulgeClock;
      
      private var m_clockBitMap:Bitmap;
      
      private var m_isPreventIndulge:Boolean;
      
      private var m_oltime:int = 0;
      
      private var m_clockTimer:Timer;
      
      private var m_showTime:TextField;
      
      private var m_hasWriteInfo:Boolean;
      
      private var m_registerSuccessPanel:PanelRegisterSuccess;
      
      private var m_lastTimeRemind:Boolean = false;
      
      private var m_shakeCount:uint = 0;
      
      private var m_layer:int = 8;
      
      private var m_lockScreen:PanelLockScreen;
      
      private var m_showRegisterPanelTimer:Timer;
      
      private var m_clockTime:Label;
      
      private var m_toBeInit:Boolean;
      
      private var m_loadComplete:Boolean;
      
      private var m_toOpenRegisterPanel:Boolean;
      
      private var m_hasInit:Boolean;
      
      public function PreventIndulgeControl()
      {
         super();
         if(g_preventIndulgeControl)
         {
            throw Error("PreventIndulgeControl是单例");
         }
         trace("创建防沉迷单例");
         this.startLoading();
      }
      
      public static function getInstance() : PreventIndulgeControl
      {
         if(!g_preventIndulgeControl)
         {
            g_preventIndulgeControl = new PreventIndulgeControl();
         }
         return g_preventIndulgeControl;
      }
      
      private function startLoading() : void
      {
         Global.g_ResourcesManager.loadingSwf("PreventIndulge",this);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         m_loadComplete = true;
         if(this.m_toBeInit)
         {
            init();
         }
         if(this.m_toOpenRegisterPanel)
         {
            this.openRegisterPanel();
         }
      }
      
      public function init() : void
      {
         if(m_hasInit)
         {
            return;
         }
         if(this.m_loadComplete)
         {
            this.getUserInfo();
            if(m_isPreventIndulge)
            {
               this.getRestTime();
            }
            m_hasInit = true;
         }
         else
         {
            this.m_toBeInit = true;
         }
      }
      
      public function lockScreen() : void
      {
         this.getTimeOver(false);
      }
      
      public function getRestTime() : void
      {
         var _loc2_:Date = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         if(GameData.me.preventIndulgeTime != 0)
         {
            _loc2_ = new Date();
            _loc3_ = _loc2_.time / 1000;
            _loc1_ = GameData.me.preventIndulgeTime - _loc3_;
            this.m_oltime = 10800 - _loc1_;
            trace("getRestTime:",_loc1_);
            if(_loc1_ <= 7200)
            {
               if(_loc1_ <= 3600)
               {
                  if(_loc1_ <= 300)
                  {
                     if(_loc1_ > 0)
                     {
                        if(!m_lastTimeRemind)
                        {
                           m_lastTimeRemind = true;
                           this.m_clock.showTime = false;
                           this.m_clock.setTimer(30);
                           this.m_clock.setLabel("您的防沉迷剩余时间已不足5分钟。");
                        }
                     }
                     else
                     {
                        getTimeOver(true);
                     }
                  }
               }
            }
         }
         this.startTimer();
      }
      
      public function getTimeOver(param1:Boolean = false) : void
      {
         trace("get time over this.m_hasWriteInfo:",this.m_hasWriteInfo);
         if(!this.m_lockScreen)
         {
            this.m_lockScreen = new PanelLockScreen();
         }
         this.m_lockScreen.hasWrite = this.m_hasWriteInfo;
         if(!this.m_lockScreen.isLockScreen)
         {
            this.m_lockScreen.lockScreen();
         }
         if(this.m_registerPanel)
         {
            this.closeRegisterPanel();
         }
         if(this.m_remindPanel)
         {
            this.closeRemindPanel();
         }
         if(this.m_notRegisterPanel)
         {
            this.closeNotRegisterPanel();
         }
      }
      
      public function getServerRestTime(param1:int) : void
      {
         trace("getServerRestTime:",param1);
         this.m_oltime = 10800 - param1;
         if(!m_lastTimeRemind && param1 < 300)
         {
            m_lastTimeRemind = true;
            this.m_clock.showTime = false;
            this.m_clock.setTimer(30);
            this.m_clock.setLabel("您的防沉迷剩余时间已不足5分钟。");
         }
      }
      
      private function getUserInfo() : void
      {
         switch(LogOnData.limit)
         {
            case 0:
               m_isPreventIndulge = false;
               this.hasWriteInfo = true;
               break;
            case 1:
               m_isPreventIndulge = true;
               this.hasWriteInfo = false;
               break;
            case 2:
               m_isPreventIndulge = true;
               this.hasWriteInfo = true;
         }
      }
      
      private function onShowRegisterPanelWhenTriggerFinish(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("GUIDE_TRIGGER_FINISH",this.onShowRegisterPanelWhenTriggerFinish);
         this.openNotRegisterPanel();
      }
      
      private function showRegisterPanelIn2Second() : void
      {
         m_showRegisterPanelTimer = new Timer(2000,1);
         m_showRegisterPanelTimer.start();
         m_showRegisterPanelTimer.addEventListener("timerComplete",onShowRegisterPanel);
      }
      
      private function onShowRegisterPanel(param1:TimerEvent) : void
      {
         this.m_showRegisterPanelTimer.stop();
         this.m_showRegisterPanelTimer.removeEventListener("timerComplete",onShowRegisterPanel);
         if(!this.m_lockScreen)
         {
            this.openNotRegisterPanel();
         }
      }
      
      public function showClock() : void
      {
         if(!m_clock)
         {
            m_clock = new PreventIndulgeClock();
            m_clock.addEventListener("click",onClockClick);
         }
         if(MainUIContorl.getInstance().mainUIView)
         {
            MainUIContorl.getInstance().mainUIView.addPreventIndulgeClock(m_clock);
         }
      }
      
      public function hideClock() : void
      {
         if(!m_clock)
         {
            m_clock = new PreventIndulgeClock();
         }
         if(m_clock)
         {
            if(MainUIContorl.getInstance().mainUIView)
            {
               MainUIContorl.getInstance().mainUIView.removePreventIndulgeClock();
            }
         }
      }
      
      private function onClockClick(param1:MouseEvent) : void
      {
         this.openOrCloseNotRegisterPanel();
         param1.stopImmediatePropagation();
      }
      
      private function startTimer() : void
      {
         m_clockTimer = new Timer(1000);
         m_clockTimer.start();
         m_clockTimer.addEventListener("timer",onOneSecond);
      }
      
      public function setOnlineTime(param1:int) : void
      {
         this.m_oltime = param1;
      }
      
      private function onOneSecond(param1:TimerEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         if(!this.m_isPreventIndulge)
         {
            m_clockTimer.stop();
            m_clockTimer.removeEventListener("timer",onOneSecond);
         }
         m_oltime += 1;
         if(this.m_clock)
         {
            _loc4_ = m_oltime / 3600;
            _loc2_ = m_oltime % 3600 / 60;
            _loc7_ = m_oltime % 60;
            _loc3_ = "<font size=\'14\'>在线时间:<p></p>";
            _loc6_ = "<font color=\'#ff0000\'>" + (_loc4_ > 9 ? _loc4_ : "0" + _loc4_) + "小时" + (_loc2_ > 9 ? _loc2_ : "0" + _loc2_) + "分" + (_loc7_ > 9 ? _loc7_ : "0" + _loc7_) + "秒</font>";
            _loc5_ = "</font>";
            if(this.m_clock)
            {
               if(this.m_clock.showTime)
               {
                  this.m_clock.setLabel(_loc3_ + _loc6_ + _loc5_);
               }
            }
         }
         if(m_oltime == 3600)
         {
            this.m_clock.showTime = false;
            this.m_clock.showLabel();
            this.m_clock.shake();
            this.m_clock.setTimer(30);
            this.m_clock.setLabel("<font size=\'14\' color=\'#ff0000\'>您的在线时间已到达1小时。</font>");
         }
         else if(m_oltime == 7200)
         {
            this.m_clock.showTime = false;
            this.m_clock.showLabel();
            this.m_clock.shake();
            this.m_clock.setTimer(30);
            this.m_clock.setLabel("<font size=\'14\' color=\'#ff0000\'>您的在线时间已到达2小时。</font>");
         }
         else if(m_oltime == 10500)
         {
            this.m_clock.showTime = false;
            this.m_clock.showLabel();
            this.m_clock.shake();
            this.m_clock.setTimer(30);
            this.m_clock.setLabel("<font size=\'12\' color=\'#ff0000\'>您的在线时间已到达2小时55分。</font>");
            m_lastTimeRemind = true;
         }
         else if(m_oltime == 10800)
         {
            getTimeOver(false);
         }
      }
      
      private function clockShakeStart() : void
      {
         if(!this.m_clock || this.m_hasWriteInfo)
         {
            return;
         }
         this.m_clock.shake();
      }
      
      private function clockShakeStop() : void
      {
      }
      
      private function openOrCloseNotRegisterPanel() : void
      {
         if(this.m_notRegisterPanel && this.m_notRegisterPanel.isPopUp)
         {
            this.closeNotRegisterPanel();
         }
         else
         {
            this.openNotRegisterPanel();
         }
      }
      
      public function openNotRegisterPanel() : void
      {
         if(m_hasWriteInfo)
         {
            return;
         }
         if(!this.m_notRegisterPanel)
         {
            this.m_notRegisterPanel = new PanelNotRegister();
         }
         if(!this.m_notRegisterPanel.isPopUp)
         {
            this.m_notRegisterPanel.setToDefaultPosition();
            this.m_notRegisterPanel.show();
         }
      }
      
      public function closeNotRegisterPanel() : void
      {
         if(this.m_notRegisterPanel)
         {
            this.m_notRegisterPanel.hide();
         }
      }
      
      public function openRegisterPanel() : void
      {
         if(this.m_loadComplete)
         {
            if(!this.m_registerPanel)
            {
               this.m_registerPanel = new PanelRegister();
            }
            if(!this.m_registerPanel.isPopUp)
            {
               this.m_registerPanel.resetText();
               this.m_registerPanel.setToDefaultPosition();
               this.m_registerPanel.show();
            }
         }
         else
         {
            this.m_toOpenRegisterPanel = true;
         }
      }
      
      public function closeRegisterPanel() : void
      {
         if(this.m_registerPanel)
         {
            this.m_registerPanel.hide();
         }
      }
      
      public function openRemindPanel(param1:uint) : void
      {
         if(!this.m_remindPanel)
         {
            this.m_remindPanel = new PanelRemind();
            this.m_remindPanel.autoSize();
         }
         this.m_remindPanel.hasRegister = this.m_hasWriteInfo;
         switch(int(param1) - 1)
         {
            case 0:
               m_remindPanel.remindMode = 1;
               break;
            case 1:
               m_remindPanel.remindMode = 2;
               break;
            case 2:
               m_remindPanel.remindMode = 3;
         }
         this.m_remindPanel.setToDefaultPosition();
         m_remindPanel.show();
      }
      
      public function closeRemindPanel() : void
      {
      }
      
      public function openInformationPanel() : void
      {
         if(!this.m_informationPanel)
         {
            this.m_informationPanel = new PanelInformation();
         }
         if(!this.m_informationPanel.isPopUp)
         {
            this.m_informationPanel.setToDefaultPosition();
            m_informationPanel.show();
         }
      }
      
      public function closeInformationPanel() : void
      {
         if(this.m_informationPanel)
         {
            this.m_informationPanel.hide();
         }
      }
      
      public function submitPreventIndulgeInfo(param1:Object) : void
      {
         if(PlatformAuthData.uid == 0)
         {
            ConnectMyFourThreeNN.AskToFatigue(param1,callBackFatigue);
         }
         else
         {
            ConnectMyFourThreeNN.setUsersFcm(param1["truename"],param1["card"],onGetFcm);
         }
      }
      
      private function onGetFcm(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         if(param1 == null)
         {
            showRegisterFailMessage("填写防沉迷身份认证出错，请稍候再试哦！");
            return;
         }
         if(m_lockScreen && m_lockScreen.isLockScreen)
         {
            _loc2_ = param1["code"];
            if(_loc2_ == "300")
            {
               _loc3_ = int(param1["result"]);
               this.hasWriteInfo = true;
               if(_loc3_ == 0)
               {
                  openRegisterSuccessPanel();
                  Send.sendRegisterSuccessInfo(LogOnData.uid,LogOnData.time,0,LogOnData.token,1);
                  m_isPreventIndulge = false;
                  m_lockScreen.unLockScreen();
                  m_lockScreen = null;
                  m_registerSuccessPanel.setPanelTextMode(m_isPreventIndulge);
               }
               else if(_loc3_ == 2)
               {
                  Send.sendRegisterSuccessInfo(LogOnData.uid,LogOnData.time,1,LogOnData.token,1);
                  m_isPreventIndulge = true;
                  m_lockScreen.registerIsChild();
               }
               else
               {
                  trace("limit不是0也不是1！！他是：",_loc3_);
               }
            }
            else if(_loc2_ == "3002")
            {
               showRegisterFailMessage("你已经填写了防沉迷身份认证。");
            }
            else if(_loc2_ == "3006")
            {
               showRegisterFailMessage("请登录后再来填写。");
            }
            else if(param1["result"] == "exception")
            {
               showRegisterFailMessage("无效的姓名或身份证号。");
            }
         }
         else
         {
            openRegisterSuccessPanel();
            _loc2_ = param1["code"];
            if(_loc2_ == "300")
            {
               _loc3_ = int(param1["result"]);
               this.hasWriteInfo = true;
               if(_loc3_ == 0)
               {
                  openRegisterSuccessPanel();
                  Send.sendRegisterSuccessInfo(LogOnData.uid,LogOnData.time,0,LogOnData.token,1);
                  m_isPreventIndulge = false;
               }
               else if(_loc3_ == 2)
               {
                  Send.sendRegisterSuccessInfo(LogOnData.uid,LogOnData.time,1,LogOnData.token,1);
                  m_isPreventIndulge = true;
               }
               else
               {
                  trace("limit不是0也不是1！！他是：",_loc3_);
               }
               m_registerSuccessPanel.setPanelTextMode(m_isPreventIndulge);
               closeRegisterPanel();
            }
            else if(_loc2_ == "3002")
            {
               showRegisterFailMessage("你已经填写了防沉迷身份认证。");
            }
            else if(_loc2_ == "3006")
            {
               showRegisterFailMessage("请登录后再来填写。");
            }
            else if(param1["result"] == "exception")
            {
               showRegisterFailMessage("无效的姓名或身份证号。");
            }
            openRegisterSuccessPanel();
         }
      }
      
      private function callBackFatigue(param1:Object) : void
      {
         trace("收到了防沉迷认证的结果:");
         if(m_lockScreen && m_lockScreen.isLockScreen)
         {
            switch(param1["code"])
            {
               case 100:
                  this.hasWriteInfo = true;
                  if(param1["result"]["limit"] == 0)
                  {
                     this.openRegisterSuccessPanel();
                     Send.sendRegisterSuccessInfo(int(param1["result"]["uid"]),int(param1["result"]["time"]),0,String(param1["result"]["token"]));
                     this.m_isPreventIndulge = false;
                     this.m_lockScreen.unLockScreen();
                     this.m_lockScreen = null;
                     this.m_registerSuccessPanel.setPanelTextMode(this.m_isPreventIndulge);
                  }
                  else if(param1["result"]["limit"] == 1)
                  {
                     Send.sendRegisterSuccessInfo(int(param1["result"]["uid"]),int(param1["result"]["time"]),1,String(param1["result"]["token"]));
                     this.m_isPreventIndulge = true;
                     this.m_lockScreen.registerIsChild();
                  }
                  else
                  {
                     trace("limit不是0也不是1！！他是：",param1["result"]["limit"]);
                  }
                  break;
               case 232:
               case 233:
               case 239:
                  this.m_lockScreen.registerFail(param1["result"]);
                  break;
               default:
                  if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
                  {
                     switch(param1["code"])
                     {
                        case 99:
                           this.m_lockScreen.registerFail("系统出错：可能是因为您机器的时间与服务器时间相差太大，请校对后重新提交 (time与当前系统时间相差超过10分钟)");
                           break;
                        case 98:
                           this.m_lockScreen.registerFail("系统出错：数据校验出错，请重新提交 (syn校验错误)");
                           break;
                        case 97:
                           this.m_lockScreen.registerFail("系统提示：您的操作过于频繁，请休息一下下再来");
                           break;
                        case 96:
                           this.m_lockScreen.registerFail("系统出错：指定的游戏尚未开放 (appId不存在)");
                           break;
                        case 95:
                           this.m_lockScreen.registerFail("系统错误：找不到相应的系统模块 (module不存在)");
                           break;
                        case 94:
                           this.m_lockScreen.registerFail("系统错误：找不到相应的方法 (method不存在)");
                           break;
                        case 93:
                           this.m_lockScreen.registerFail("系统提示：您的IP处于锁定状态，请联系客服。");
                           break;
                        case 101:
                           this.m_lockScreen.registerFail("通用错误代码101，跟udb通信失败");
                           break;
                        default:
                           this.m_lockScreen.registerFail("进行验证的小武将太多了，请稍后再尝试。");
                     }
                  }
                  else
                  {
                     this.m_lockScreen.registerFail("防沉迷认证失败，请重新输入。");
                  }
            }
         }
         else
         {
            this.openRegisterSuccessPanel();
            switch(param1["code"])
            {
               case 100:
                  this.hasWriteInfo = true;
                  if(param1["result"]["limit"] == 0)
                  {
                     Send.sendRegisterSuccessInfo(int(param1["result"]["uid"]),int(param1["result"]["time"]),0,String(param1["result"]["token"]));
                     this.m_isPreventIndulge = false;
                  }
                  else if(param1["result"]["limit"] == 1)
                  {
                     Send.sendRegisterSuccessInfo(int(param1["result"]["uid"]),int(param1["result"]["time"]),1,String(param1["result"]["token"]));
                     this.m_isPreventIndulge = true;
                  }
                  else
                  {
                     trace("limit不是0也不是1！！他是：",param1["result"]["limit"]);
                  }
                  this.m_registerSuccessPanel.setPanelTextMode(this.m_isPreventIndulge);
                  this.closeRegisterPanel();
                  break;
               case 232:
               case 233:
               case 239:
                  this.m_registerSuccessPanel.setToUnsuccessMode(param1["result"]);
                  break;
               default:
                  if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
                  {
                     switch(param1["code"])
                     {
                        case 99:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统出错：可能是因为您机器的时间与服务器时间相差太大，请校对后重新提交 (time与当前系统时间相差超过10分钟)");
                           break;
                        case 98:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统出错：数据校验出错，请重新提交 (syn校验错误)");
                           break;
                        case 97:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统提示：您的操作过于频繁，请休息一下下再来");
                           break;
                        case 96:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统出错：指定的游戏尚未开放 (appId不存在)");
                           break;
                        case 95:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统错误：找不到相应的系统模块 (module不存在)");
                           break;
                        case 94:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统错误：找不到相应的方法 (method不存在)");
                           break;
                        case 93:
                           this.m_registerSuccessPanel.setToUnsuccessMode("系统提示：您的IP处于锁定状态，请联系客服。");
                           break;
                        case 101:
                           this.m_registerSuccessPanel.setToUnsuccessMode("通用错误代码101，跟udb通信失败");
                           break;
                        default:
                           this.m_registerSuccessPanel.setToUnsuccessMode("进行验证的小武将太多了，请稍后再尝试。");
                     }
                  }
                  else
                  {
                     trace("防沉迷出现未知错误号！！:",param1["code"]);
                     this.m_registerSuccessPanel.setToUnsuccessMode("防沉迷认证失败，请重新输入。");
                  }
            }
            this.openRegisterSuccessPanel();
         }
      }
      
      public function showRegisterFailMessage(param1:String) : void
      {
         if(m_lockScreen && m_lockScreen.isLockScreen)
         {
            this.m_lockScreen.registerFail(param1);
         }
         else
         {
            this.openRegisterSuccessPanel();
            this.m_registerSuccessPanel.setToUnsuccessMode(param1);
            this.openRegisterSuccessPanel();
         }
      }
      
      public function openRegisterSuccessPanel() : void
      {
         if(!this.m_registerSuccessPanel)
         {
            this.m_registerSuccessPanel = new PanelRegisterSuccess();
         }
         this.m_registerSuccessPanel.show();
      }
      
      public function closeRegisterSuccessPanel() : void
      {
         if(this.m_registerSuccessPanel)
         {
            this.m_registerSuccessPanel.hide();
         }
      }
      
      private function set hasWriteInfo(param1:Boolean) : void
      {
         m_hasWriteInfo = param1;
         if(this.m_lockScreen)
         {
            this.m_lockScreen.hasWrite = param1;
         }
         if(param1)
         {
            this.hideClock();
         }
         else
         {
            this.showClock();
         }
      }
   }
}

