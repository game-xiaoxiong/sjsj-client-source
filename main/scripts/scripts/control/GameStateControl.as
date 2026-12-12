package control
{
   import cfg.*;
   import flash.events.*;
   import state.game.*;
   import utils.SystemUtils;
   
   public class GameStateControl
   {
      
      public static const STATE_INIT:int = 1;
      
      public static const STATE_LOADING:int = 2;
      
      public static const STATE_LOGIN_NAME_PASS:int = 3;
      
      public static const STATE_LOGIN_SELECT_ROLE:int = 4;
      
      public static const STATE_LOGIN_CREATE_ROLE:int = 5;
      
      public static const STATE_PLAY_GAME:int = 6;
      
      public static const STATE_NEW_LOGIN:int = 7;
      
      private static var g_instance:GameStateControl;
      
      private var m_stateInit:IStateGame;
      
      private var m_stateLoading:IStateGame;
      
      private var m_stateLoginNamePass:IStateGame;
      
      private var m_stateNewLogin:IStateGame;
      
      private var m_stateLoginSelectRole:IStateGame;
      
      private var m_stateLoginCreateRole:IStateGame;
      
      private var m_statePlay:IStateGame;
      
      private var m_currentState:IStateGame;
      
      private var m_nextState:IStateGame;
      
      public function GameStateControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : GameStateControl
      {
         if(g_instance == null)
         {
            g_instance = new GameStateControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initStates();
         initListeners();
      }
      
      private function initListeners() : void
      {
         Global.g_Stage.addEventListener("deactivate",onDeactiveStage);
         Global.g_Stage.addEventListener("activate",onActivateStage);
         Global.g_Stage.addEventListener("keyDown",onKeyDown);
         Global.g_Stage.addEventListener("keyUp",onKeyUp);
      }
      
      private function onDeactiveStage(param1:Event) : void
      {
         m_currentState.onStageFoucsInActive();
      }
      
      private function onActivateStage(param1:Event) : void
      {
         m_currentState.onStageFocusActive();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = int(param1.keyCode);
         if(param1.shiftKey)
         {
            _loc2_ += 300;
         }
         m_currentState.onKeyDown(_loc2_);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:Object = null;
         try
         {
            m_currentState.onKeyUp(param1.keyCode);
         }
         catch(err:Error)
         {
            _loc2_ = {};
            _loc2_.error = err;
            SystemUtils.onUncaughtError(_loc2_);
         }
      }
      
      private function initStates() : void
      {
         this.m_stateInit = new StateGameInit();
         this.m_stateLoading = new StateGameLoadingRes();
         this.m_stateLoginCreateRole = new StateGameLoginCreateRole();
         this.m_stateLoginSelectRole = new StateGameLoginSelectRole();
         this.m_stateLoginNamePass = new StateGameLoginNamePass();
         this.m_stateNewLogin = new StateGameNewLogin();
         this.m_statePlay = new StateGamePlay();
      }
      
      public function switchState(param1:int) : void
      {
         if(this.m_nextState != null)
         {
            throw Error("状态错误!");
         }
         if(this.m_currentState == null)
         {
            this.m_currentState = this.getState(param1);
            this.m_currentState.enter();
         }
         else
         {
            this.m_nextState = this.getState(param1);
            this.m_currentState.addEventListener("complete",this.onStateComplete);
            this.m_currentState.exit();
         }
      }
      
      public function get currentStateType() : int
      {
         return this.m_currentState.type;
      }
      
      private function onStateComplete(param1:Event) : void
      {
         param1.target.removeEventListener("complete",this.onStateComplete);
         this.m_currentState = this.m_nextState;
         this.m_currentState.enter();
         this.m_nextState = null;
      }
      
      private function getState(param1:int) : IStateGame
      {
         var _loc2_:IStateGame = null;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = this.m_stateInit;
               break;
            case 1:
               _loc2_ = this.m_stateLoading;
               break;
            case 2:
               _loc2_ = this.m_stateLoginNamePass;
               break;
            case 3:
               _loc2_ = this.m_stateLoginSelectRole;
               break;
            case 4:
               _loc2_ = this.m_stateLoginCreateRole;
               break;
            case 5:
               _loc2_ = this.m_statePlay;
               break;
            case 6:
               _loc2_ = this.m_stateNewLogin;
               break;
            default:
               _loc2_ = null;
         }
         return _loc2_;
      }
      
      public function resetStateWhenReconnect() : void
      {
         if(this.m_statePlay)
         {
            this.m_statePlay.reset();
         }
      }
   }
}

