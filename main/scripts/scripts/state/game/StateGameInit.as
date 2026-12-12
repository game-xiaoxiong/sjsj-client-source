package state.game
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.GameStateControl;
   import control.QuickKeyControl;
   import control.catchAnything.CatchItemModule;
   import control.catchCat.CatchCatResControl;
   import control.events.LocalEventManager;
   import control.events.NetEventManager;
   import control.load.ResManager;
   import control.map.MapRequestControl;
   import control.map.MapSwitchControl;
   import control.mouse.MouseControl;
   import control.net.NetChatControl;
   import control.net.NetGameControl;
   import control.net.NetLoginControl;
   import control.render.RenderContainerControl;
   import data.PlatformAuthData;
   import debuge.DebugeManage;
   import event.GameEvent;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import func.specialReward.SpecialRewardControl;
   import func.weddingSnow.WeddingSnowControl;
   import module.StaticModule;
   import net.Gateway;
   import signal.MainSignal;
   import signal.SignalManager;
   import ui.newSoulSkill.SoulSkillControl;
   import utils.DateManage;
   
   public final class StateGameInit extends AbsStateGame
   {
      
      private var m_main:Sprite;
      
      public function StateGameInit()
      {
         super();
      }
      
      override protected function init() : void
      {
         m_type = 1;
         initStage();
         initEvents();
         initResource();
         initControls();
         DebugeManage.setDebugPara(Global.g_Stage.loaderInfo.parameters);
      }
      
      private function initStage() : void
      {
         Global.g_Stage.showDefaultContextMenu = true;
         Global.g_Stage.scaleMode = "noScale";
         Global.g_Stage.align = "TL";
         Global.g_Stage.scaleMode = "exactFit";
         Global.g_Stage.align = "T";
         Global.g_Stage.quality = "high";
         Global.g_Stage.stageFocusRect = false;
         Global.g_Stage.frameRate = 29;
      }
      
      private function initEvents() : void
      {
         Global.g_NetEvents = new EventDispatcher();
         Global.g_LocalEvents = new EventDispatcher();
         Global.m_NetEventManager = new NetEventManager();
         Global.m_LocalEventManager = new LocalEventManager();
         SignalManager.siLogTrace.add(siLog);
         MainSignal.getInstance();
      }
      
      public function siLog(param1:String) : void
      {
         trace(param1);
      }
      
      private function initResource() : void
      {
         Global.g_ResourcesManager = LoadingConf.g_resManager as ResManager;
      }
      
      private function initControls() : void
      {
         Global.g_RenderContainerControl = RenderContainerControl.getInstance();
         NetChatControl.getInstance();
         NetGameControl.getInstance();
         NetLoginControl.getInstance();
         Gateway.initAllCallBack();
         MapSwitchControl.getInstance();
         StaticModule.mouseControl = MouseControl.getInstance();
         MapRequestControl.getInstance();
         DateManage.getInstance();
         Global.g_CatchCatModule = CatchCatResControl.getInstance();
         Global.g_CatchItemModule = CatchItemModule.getInstance();
         Global.g_QuickKeyControl = QuickKeyControl.getInstance();
         Global.g_SpecialRewardControl = SpecialRewardControl.getInstance();
         SoulSkillControl.getInstance();
         WeddingSnowControl.getInstance();
      }
      
      override public function onKeyDown(param1:int) : void
      {
      }
      
      override public function enter() : void
      {
         super.enter();
         if(PlatformAuthData.uid == 0)
         {
            GameStateControl.getInstance().switchState(3);
         }
         else
         {
            GameStateControl.getInstance().switchState(7);
         }
         Global.g_LocalEvents.addEventListener("NEW_GUIDE_OPEN_HUNTER_SOUL",onGameEventCase);
      }
      
      protected function onGameEventCase(param1:GameEvent) : void
      {
      }
      
      override public function exit() : void
      {
         super.exit();
      }
   }
}

