package control.login
{
   import control.net.ReconnectStateData;
   import control.ui.UILoginControl;
   import data.PlatformAuthData;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class LoginControl
   {
      
      private static var m_instance:LoginControl;
      
      private static var m_dictLoginError:Dictionary;
      
      private var m_timer:Timer;
      
      public function LoginControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例.");
         }
         init();
      }
      
      public static function getInstance() : LoginControl
      {
         if(m_instance == null)
         {
            m_instance = new LoginControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         initLoginErrorMsg();
      }
      
      private function initLoginErrorMsg() : void
      {
         m_dictLoginError = new Dictionary();
         m_dictLoginError[201] = "帐号不存在";
         m_dictLoginError[202] = "您还没有输入密码！";
         m_dictLoginError[203] = "帐号或密码不正确，请重新输入。";
         m_dictLoginError[204] = "密码错误";
         m_dictLoginError[101] = "系统通信失败，请稍候重新登陆";
         m_dictLoginError[997] = "帐号被锁定";
         m_dictLoginError[998] = "帐号待出售";
         m_dictLoginError[999] = "IP被锁定";
         m_dictLoginError[97] = "您的操作过于频繁，请休息一下下再来";
         m_dictLoginError[98] = "数据校验异常，请刷新游戏";
      }
      
      public function showLoginErrorMsg(param1:int) : void
      {
         var _loc2_:String = m_dictLoginError[param1];
         if(_loc2_ == null)
         {
            _loc2_ = "未知错误" + param1;
         }
         UILoginControl.getInstance().m_formLoginInput.setProcessText(_loc2_);
         this.removeCountDown();
      }
      
      public function showLoginProcessMsg(param1:String, param2:Boolean = false) : void
      {
         if(ReconnectStateData.isReconnect)
         {
            return;
         }
         if(PlatformAuthData.uid == 0)
         {
            UILoginControl.getInstance().m_formLoginInput.setStepText(param1);
         }
         else
         {
            UILoginControl.getInstance().setStepText(param1);
         }
         if(param2)
         {
            this.startCountDown();
         }
         else
         {
            this.removeCountDown();
         }
      }
      
      private function startCountDown() : void
      {
         if(!this.m_timer)
         {
            m_timer = new Timer(1000,60);
            m_timer.addEventListener("timer",onCountDown);
            m_timer.start();
         }
      }
      
      private function removeCountDown() : void
      {
         if(this.m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timer",onCountDown);
            m_timer = null;
         }
      }
      
      private function onCountDown(param1:TimerEvent) : void
      {
         var _loc2_:int = 60 - this.m_timer.currentCount;
         UILoginControl.getInstance().m_formLoginInput.setStepText("正在请求服务器数据，请稍候(" + _loc2_ + ")...");
         if(_loc2_ == 0)
         {
            this.removeCountDown();
         }
      }
   }
}

