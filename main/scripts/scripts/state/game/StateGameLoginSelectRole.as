package state.game
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.GameStateControl;
   import control.prompt.PromptWindowControl;
   import control.ui.UILoginControl;
   import data.LogOnData;
   import data.PlayerData;
   import event.GameEvent;
   import flash.events.Event;
   import net.protocol.logon.Send;
   import ui.login.PromptMsgSwitchCreateRole;
   import ui.prompt.PromptControl;
   import utils.DisplayTool;
   
   public final class StateGameLoginSelectRole extends AbsStateGame
   {
      
      private var m_currentDeleteRoleName:String;
      
      public function StateGameLoginSelectRole()
      {
         super();
      }
      
      override protected function init() : void
      {
         m_type = 4;
      }
      
      override protected function initOnceWhenEnter() : void
      {
         initEvents();
      }
      
      private function initEvents() : void
      {
         Global.g_NetEvents.addEventListener("loginDeleteSuccess",onDeleteSuccess);
         UILoginControl.getInstance().m_windowDel.addEventListener("complete",onDeleteRoleOperation);
         UILoginControl.getInstance().m_windowDel.addEventListener("cancel",onDeleteRoleOperation);
      }
      
      private function onDeleteSuccess(param1:Event) : void
      {
         UILoginControl.getInstance().deleteRoleFromServer(m_currentDeleteRoleName);
      }
      
      private function onDeleteRoleOperation(param1:Event) : void
      {
         switch(param1.type)
         {
            case "complete":
               DisplayTool.removeFromStage(UILoginControl.getInstance().m_windowDel);
               sendDelRole(UILoginControl.getInstance().m_windowDel.getDelName());
               break;
            case "cancel":
               DisplayTool.removeFromStage(UILoginControl.getInstance().m_windowDel);
               break;
            default:
               throw Error("Undefined Operation");
         }
         UILoginControl.getInstance().lockSelectRole(false);
      }
      
      private function sendDelRole(param1:String) : void
      {
         if(UILoginControl.getInstance().getDataByPlayerName(param1))
         {
            m_currentDeleteRoleName = param1;
            Send.roleDel(param1,LogOnData.userName);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("您的帐号上没有该角色");
         }
      }
      
      private function onSelectRoleOperation(param1:Event) : void
      {
         switch(param1.type)
         {
            case "GotoCreateRole":
               GameStateControl.getInstance().switchState(5);
               break;
            case "DeleteRole":
               Global.g_SceneManager.addChildToScene(UILoginControl.getInstance().m_windowDel,8);
               UILoginControl.getInstance().m_windowDel.resetInput();
               UILoginControl.getInstance().lockSelectRole(true);
               break;
            case "StartGame":
               sendLoadingGame(UILoginControl.getInstance().m_currentSelectRoleData);
               break;
            case "ReturnToLogin":
               UILoginControl.getInstance().returnLogin();
               break;
            default:
               throw Error("Undefined Operation");
         }
      }
      
      private function sendLoadingGame(param1:PlayerData) : void
      {
         if(UILoginControl.getInstance().m_roleListData.length == 0)
         {
            PromptWindowControl.getInstance().prompt(new PromptMsgSwitchCreateRole());
            UILoginControl.getInstance().lockSelectRole(true);
            return;
         }
         if(!UILoginControl.getInstance().m_currentSelectRoleData)
         {
            PromptControl.getInstance().autoDestroyText("请您先选择角色");
            return;
         }
         LogOnData.rID = param1.rID;
         Send.roleLogon(LogOnData.rID,LogOnData.userName);
         GameStateControl.getInstance().switchState(2);
      }
      
      override public function onKeyDown(param1:int) : void
      {
      }
      
      override public function enter() : void
      {
         super.enter();
         Global.g_NetEvents.addEventListener("gameKicked",onKicked);
         Global.g_Stage.addChildAt(Global.g_SceneManager,0);
         UILoginControl.getInstance().showLoginSelectRole();
         LoadingConf.g_stage.addEventListener("GotoCreateRole",onSelectRoleOperation);
         LoadingConf.g_stage.addEventListener("DeleteRole",onSelectRoleOperation);
         LoadingConf.g_stage.addEventListener("ReturnToLogin",onSelectRoleOperation);
         LoadingConf.g_stage.addEventListener("StartGame",onSelectRoleOperation);
         LoadingConf.g_stage.addEventListener("RoleSelectedAndStartGame",onRoleSelectedAndStartGame);
      }
      
      private function onRoleSelectedAndStartGame(param1:Event) : void
      {
         sendLoadingGame(UILoginControl.getInstance().m_currentSelectRoleData);
      }
      
      private function onKicked(param1:GameEvent) : void
      {
         GameStateControl.getInstance().switchState(3);
      }
      
      override public function exit() : void
      {
         Global.g_NetEvents.removeEventListener("gameKicked",onKicked);
         UILoginControl.getInstance().lockSelectRole(false);
         DisplayTool.removeFromStage(Global.g_SceneManager);
         DisplayTool.removeFromStage(UILoginControl.getInstance().m_windowDel);
         UILoginControl.getInstance().hideLoginSelectRole();
         LoadingConf.g_stage.removeEventListener("GotoCreateRole",onSelectRoleOperation);
         LoadingConf.g_stage.removeEventListener("DeleteRole",onSelectRoleOperation);
         LoadingConf.g_stage.removeEventListener("ReturnToLogin",onSelectRoleOperation);
         LoadingConf.g_stage.removeEventListener("StartGame",onSelectRoleOperation);
         LoadingConf.g_stage.removeEventListener("RoleSelectedAndStartGame",onRoleSelectedAndStartGame);
         super.exit();
      }
   }
}

