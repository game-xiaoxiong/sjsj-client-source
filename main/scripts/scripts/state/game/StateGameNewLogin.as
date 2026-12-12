package state.game
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.GameStateControl;
   import control.SceneManager;
   import control.net.NetLoginControl;
   import control.ui.UILoginControl;
   import data.LogOnData;
   import debuge.DebugLoginSelect;
   import event.GameEvent;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import myconsole.FlashConsole;
   import ui.prompt.PromptControl;
   import utils.DisplayTool;
   
   public final class StateGameNewLogin extends AbsStateGame
   {
      
      public function StateGameNewLogin()
      {
         super();
      }
      
      override protected function initOnceWhenEnter() : void
      {
         m_type = 7;
         Global.g_SceneManager = new SceneManager();
         Global.g_SceneManager.scrollRect = new Rectangle(0,0,1000,560);
         Global.g_SceneManager.x = 0;
         Global.g_SceneManager.y = 0;
         initListeners();
         onStartConnect(null);
      }
      
      private function initListeners() : void
      {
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
         if(!LoadingConf.g_releaseVer || Boolean(LoadingConf.g_insideVer))
         {
            DebugLoginSelect.autoSelect = false;
            DebugLoginSelect.getInstance().init();
            DebugLoginSelect.getInstance().addEventListener("select",onLoginSvrSelected);
         }
         else
         {
            NetLoginControl.getInstance().autoConnect(LogOnData.userName,LogOnData.passWord);
         }
         Global.g_SceneManager.addChildToScene(new FlashConsole(),8);
      }
      
      private function onLoginSvrSelected(param1:Event) : void
      {
         DebugLoginSelect.getInstance().removeEventListener("select",onLoginSvrSelected);
         DebugLoginSelect.getInstance().closePanel();
         NetLoginControl.getInstance().autoConnect(LogOnData.userName,LogOnData.passWord);
      }
      
      private function onLoginOk(param1:GameEvent) : void
      {
         if(UILoginControl.getInstance().m_roleListData.length > 0)
         {
            GameStateControl.getInstance().switchState(4);
         }
         else
         {
            GameStateControl.getInstance().switchState(5);
         }
         trace("onLoginOk: 您已成功登录");
         PromptControl.getInstance().autoDestroyText("您已成功登录");
      }
      
      private function onLoginFailed(param1:GameEvent) : void
      {
      }
      
      override public function enter() : void
      {
         super.enter();
         Global.g_Stage.addChildAt(Global.g_SceneManager,0);
         Global.g_SceneManager.showOnlyLoginLayers();
         PromptControl.getInstance().resetAutoTextInitX();
      }
      
      override public function exit() : void
      {
         DisplayTool.removeFromStage(Global.g_SceneManager);
         UILoginControl.getInstance().hideStepText();
         super.exit();
      }
   }
}

