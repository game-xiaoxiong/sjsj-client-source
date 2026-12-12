package state.game
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.GameStateControl;
   import control.system.SYNSystem;
   import event.GameEvent;
   import flash.events.Event;
   import secondLoading.SecLoadingControl;
   
   public final class StateGameLoadingRes extends AbsStateGame
   {
      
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
      
      public function StateGameLoadingRes()
      {
         super();
      }
      
      override protected function init() : void
      {
         m_type = 2;
      }
      
      override public function enter() : void
      {
         super.enter();
         Global.g_NetEvents.addEventListener("gameStart",startGame);
         Global.g_NetEvents.addEventListener("gameInit",startGame);
         SecLoadingControl.getInstance().addProgressBar();
         if(!SecLoadingControl.getInstance().isCompleted())
         {
            SecLoadingControl.getInstance().addEventListener("complete",this.checkToGoNextState);
         }
      }
      
      private function startGame(param1:GameEvent) : void
      {
         param1.updateAfterEvent();
         SYNSystem.setIdle(false);
         staticCFG.g_mapID = param1.Parameter;
         isStarted = true;
         checkToGoNextState(null);
      }
      
      private function checkToGoNextState(param1:Event) : void
      {
         if(SecLoadingControl.getInstance().isCompleted() && this.isStarted)
         {
            GameStateControl.getInstance().switchState(6);
         }
      }
      
      override public function exit() : void
      {
         Global.g_NetEvents.removeEventListener("gameStart",startGame);
         Global.g_NetEvents.removeEventListener("gameInit",startGame);
         isStarted = false;
         super.exit();
      }
   }
}

