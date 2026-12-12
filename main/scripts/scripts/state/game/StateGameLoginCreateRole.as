package state.game
{
   import cfg.Global;
   import control.GameStateControl;
   import control.ui.UILoginControl;
   import data.IroleData;
   import data.LogOnData;
   import event.GameEvent;
   import flash.events.Event;
   import net.protocol.logon.Send;
   import ui.prompt.PromptControl;
   import utils.DisplayTool;
   
   public final class StateGameLoginCreateRole extends AbsStateGame
   {
      
      private var m_currentCreateCareerID:int;
      
      public function StateGameLoginCreateRole()
      {
         super();
      }
      
      override protected function init() : void
      {
         m_type = 5;
      }
      
      override protected function initOnceWhenEnter() : void
      {
         initListeners();
      }
      
      private function initListeners() : void
      {
         UILoginControl.getInstance().addEventListener("complete",onNameCreateOperation);
         Global.g_NetEvents.addEventListener("loginCreateSuccess",onCreateRoleSuccess);
      }
      
      private function onNameCreateOperation(param1:Event) : void
      {
         switch(param1.type)
         {
            case "complete":
               sendCreateRole(UILoginControl.getInstance().getCreateName(),UILoginControl.getInstance().getSex());
               break;
            case "cancel":
               break;
            default:
               throw Error("Undefined Operation");
         }
      }
      
      private function onCreateRoleSuccess(param1:GameEvent) : void
      {
         var _loc2_:IroleData = param1.Parameter;
         _loc2_.classID = m_currentCreateCareerID;
         _loc2_.level = 1;
         UILoginControl.getInstance().lockCreateRole(false);
         GameStateControl.getInstance().switchState(4);
         PromptControl.getInstance().autoDestroyText("角色创建成功");
      }
      
      private function sendCreateRole(param1:String, param2:int) : void
      {
         Send.sendRoleCreate(param1,LogOnData.userName,param2);
      }
      
      private function onCreateOperation(param1:Event) : void
      {
         switch(param1.type)
         {
            case "loginCreateRole":
               break;
            case "createReturn":
               GameStateControl.getInstance().switchState(4);
               break;
            default:
               throw Error("Undefined Operation");
         }
      }
      
      override public function onKeyDown(param1:int) : void
      {
      }
      
      override public function enter() : void
      {
         super.enter();
         Global.g_Stage.addChildAt(Global.g_SceneManager,0);
         Global.g_NetEvents.addEventListener("gameKicked",onKicked);
         UILoginControl.getInstance().showLoginCreateRole();
         Global.g_Stage.addEventListener("createReturn",onCreateOperation);
         Global.g_Stage.addEventListener("loginCreateRole",onCreateOperation);
      }
      
      private function onKicked(param1:GameEvent) : void
      {
         GameStateControl.getInstance().switchState(3);
      }
      
      override public function exit() : void
      {
         Global.g_NetEvents.removeEventListener("gameKicked",onKicked);
         UILoginControl.getInstance().lockWindowCreate(false);
         UILoginControl.getInstance().lockCreateRole(false);
         DisplayTool.removeFromStage(Global.g_SceneManager);
         Global.g_Stage.removeEventListener("createReturn",onCreateOperation);
         Global.g_Stage.removeEventListener("loginCreateRole",onCreateOperation);
         UILoginControl.getInstance().hideLoginCreateRole();
         super.exit();
      }
   }
}

