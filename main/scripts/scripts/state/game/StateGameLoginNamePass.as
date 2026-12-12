package state.game
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.GameStateControl;
   import control.RegistControl;
   import control.SceneManager;
   import control.net.NetLoginControl;
   import control.ui.UILoginControl;
   import data.LogOnData;
   import event.GameEvent;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import myconsole.FlashConsole;
   import ui.prompt.PromptControl;
   import utils.DisplayTool;
   
   public final class StateGameLoginNamePass extends AbsStateGame
   {
      
      private var m_bDebug:Boolean = true;
      
      public function StateGameLoginNamePass()
      {
         super();
      }
      
      override protected function initOnceWhenEnter() : void
      {
         m_type = 3;
         Global.g_SceneManager = new SceneManager();
         Global.g_SceneManager.scrollRect = new Rectangle(0,0,1000,560);
         Global.g_SceneManager.x = 0;
         Global.g_SceneManager.y = 0;
         initListeners();
      }
      
      private function initListeners() : void
      {
         UILoginControl.getInstance().addEventListener("GAME_START_CONNECT",onStartConnect);
         Global.g_NetEvents.addEventListener("gameLoginOk",onLoginOk);
         Global.g_NetEvents.addEventListener("gameLoginFailed",onLoginFailed);
         Global.g_NetEvents.addEventListener("gameAllowCreate",onAllowCreate);
      }
      
      private function onAllowCreate(param1:Event) : void
      {
         GameStateControl.getInstance().switchState(5);
      }
      
      private function onStartConnect(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = null;
         _loc3_ = UILoginControl.getInstance().m_formLoginInput.username;
         _loc2_ = UILoginControl.getInstance().m_formLoginInput.password;
         if(_loc3_ == "")
         {
            PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(0,1,"帐号或密码不能为空"));
            return;
         }
         LogOnData.userName = _loc3_;
         LogOnData.passWord = _loc2_;
         trace("开始连接登录服务器。");
         NetLoginControl.getInstance().autoConnect(LogOnData.userName,LogOnData.passWord);
         UILoginControl.getInstance().m_hintLoginConnect.hint("Login_Status_Watting");
         DisplayTool.centerStageObject(UILoginControl.getInstance().m_hintLoginConnect,Global.g_Stage);
         Global.g_SceneManager.addChildToScene(UILoginControl.getInstance().m_hintLoginConnect,8);
         UILoginControl.getInstance().m_formLoginInput.lock(true);
         Global.g_SceneManager.addChildToScene(new FlashConsole(),8);
      }
      
      private function onLoginOk(param1:GameEvent) : void
      {
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_formLoginInput);
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_hintLoginConnect);
         if(UILoginControl.getInstance().m_roleListData.length > 0)
         {
            GameStateControl.getInstance().switchState(4);
         }
         else
         {
            GameStateControl.getInstance().switchState(5);
         }
         PromptControl.getInstance().autoDestroyText("您已成功登录");
      }
      
      private function onLoginFailed(param1:GameEvent) : void
      {
         UILoginControl.getInstance().m_formLoginInput.lock(false);
         UILoginControl.getInstance().m_formLoginInput.clearInputs();
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_hintLoginConnect);
      }
      
      override public function onKeyDown(param1:int) : void
      {
         if(param1 == 13)
         {
            if(RegistControl.getInstance().isPopUp == false)
            {
               UILoginControl.getInstance().m_formLoginInput.buttonClickHandler(null);
            }
            else if(RegistControl.getInstance().getRegistPanel().regisVisible() == true)
            {
               RegistControl.getInstance().getRegistPanel().registHandler(null);
            }
            else
            {
               RegistControl.getInstance().getRegistPanel().onStartGameClick(null);
            }
         }
      }
      
      private function checkNightShutdown() : Boolean
      {
         var _loc1_:Date = new Date();
         var _loc2_:int = _loc1_.getHours();
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            return false;
         }
         if(_loc2_ >= 6 && _loc2_ < 23)
         {
            return false;
         }
         return true;
      }
      
      override public function enter() : void
      {
         super.enter();
         Global.g_Stage.addChildAt(Global.g_SceneManager,0);
         Global.g_SceneManager.showOnlyLoginLayers();
         PromptControl.getInstance().resetAutoTextInitX();
         Global.g_SceneManager.addChildToScene(UILoginControl.getInstance().m_formLoginInput,8);
         UILoginControl.getInstance().m_formLoginInput.lock(false);
      }
      
      override public function exit() : void
      {
         DisplayTool.removeFromStage(Global.g_SceneManager);
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_formLoginInput);
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_hintLoginConnect);
         super.exit();
      }
   }
}

