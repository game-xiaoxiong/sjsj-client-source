package func.signIn
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.soul.SoulModel;
   import event.MainUseEvent;
   import func.godvalley.GodValleyController;
   import func.gradualOpen.GradualOpenModule;
   import func.kingdom.KingdomModule;
   import func.mission.MissionModule;
   import func.newOrbment.NewOrbmentControl;
   import func.soulTalk.SoulTalkControl;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.adventure.AdventureMapContorl;
   import ui.adventureUnify.AdventureUnifyControl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.room.Speed.SpeedRewardControl;
   import ui.soul.SoulControl;
   
   public class ModuleUseMainFuncControl
   {
      
      private static var g_instance:ModuleUseMainFuncControl;
      
      public function ModuleUseMainFuncControl()
      {
         super();
         Global.g_LocalEvents.addEventListener("openToMain",onUseFunc);
      }
      
      public static function getInstance() : ModuleUseMainFuncControl
      {
         if(!g_instance)
         {
            g_instance = new ModuleUseMainFuncControl();
         }
         return g_instance;
      }
      
      private function onUseFunc(param1:MainUseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc2_:int = 0;
         switch(int(param1.openType) - 1)
         {
            case 0:
               _loc5_ = int(param1.parameter);
               AdventureMapContorl.getInstance().openToPass(_loc5_);
               break;
            case 1:
               AdventureUnifyControl.getInstance().openPanel();
               break;
            case 2:
               break;
            case 3:
               MissionModule.getInstance().openOrCloseTaskList(false);
               GradualOpenModule.getInstance().setPreOpenVisible(false);
               break;
            case 4:
               KingdomModule.getInstance().openPanel();
               break;
            case 5:
               RoomControl.getInstance().openHunterSoulRoom(param1.parameter);
               break;
            case 6:
               SoulSkillControl.getInstance().openPanel();
               SoulSkillControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
               break;
            case 7:
               _loc4_ = int((param1.parameter as Array)[0]);
               _loc3_ = (param1.parameter as Array)[1];
               SoulTalkControl.getInstance().showRight(_loc4_,_loc3_);
               break;
            case 8:
               break;
            case 9:
               _loc2_ = int(param1.parameter);
               SpeedRewardControl.getInstance().onSendMsgToGetList(_loc2_);
               RoomControl.getInstance().setRoomType(_loc2_);
               RoomControl.getInstance().openHallPanel(5,true);
               break;
            case 10:
               break;
            case 11:
               SoulControl.getInstance().switchTab(3);
               break;
            case 12:
               GodValleyController.instance.onOpenGodValley();
               break;
            case 13:
               SoulControl.getInstance().switchTab(2);
               break;
            case 14:
               NewOrbmentControl.getInstance().openOrbmentPanel();
               break;
            case 15:
               RoomControl.getInstance().requestAccessToOnePass(820001);
               break;
            case 16:
               MentalMethodControl.getInstance().openPanel();
         }
      }
   }
}

