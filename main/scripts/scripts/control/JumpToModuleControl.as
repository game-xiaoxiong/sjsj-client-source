package control
{
   import control.data.DataSoulPalace;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.CatchSoulData;
   import data.GameData;
   import data.hunterSoul.HunterDataModel;
   import data.soul.CatchData;
   import func.soulChangePanel.SoulChangePanelControl;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public class JumpToModuleControl
   {
      
      public function JumpToModuleControl()
      {
         super();
      }
      
      public static function jumpToCatchSoul(param1:int) : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间内禁止跳转");
            return false;
         }
         var _loc2_:CatchData = CatchSoulData.getInstance().getCatchDataBySoulId(param1);
         if(_loc2_.token >= 100)
         {
            PromptControl.getInstance().autoDestroyText("武魂已绝版");
            return false;
         }
         DataSoulPalace.getInstance().openCatchSoul(param1);
         ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
         return true;
      }
      
      public static function jumpToHunterSoul(param1:int, param2:int = 0) : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间内禁止跳转");
            return false;
         }
         var _loc3_:CatchData = CatchSoulData.getInstance().getCatchDataBySoulId(param1);
         if(_loc3_.token >= 100)
         {
            PromptControl.getInstance().autoDestroyText("武魂已绝版");
            return false;
         }
         HunterDataModel.getInstance().setPalaceAndType(0,param1,param2);
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
         return true;
      }
      
      public static function jumpToHunterForbidden(param1:int = 0) : Boolean
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间内禁止跳转");
            return false;
         }
         if(GameData.me.soulID != 10176)
         {
            _loc2_ = new PromptMsgCanCallBack("只有刘协武魂可以进入禁之魔殿，快用刘协武魂出战吧。","系统提示",4,SoulChangePanelControl.getInstance().openPanel);
            _loc2_.isSingle = false;
            PromptWindowControl.getInstance().prompt(_loc2_);
            return false;
         }
         HunterDataModel.getInstance().setPalaceAndType(1,param1);
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
         return true;
      }
      
      public static function jumpToWoLongTower() : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间内禁止跳转");
            return false;
         }
         PracticeTowerControl.getInstance().onOpenWolong();
         return true;
      }
      
      public static function jumpToConquer() : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间内禁止跳转");
            return false;
         }
         PracticeTowerControl.getInstance().onOpenConquer();
         return true;
      }
      
      public static function jumpToHunterSpeed(param1:int = 0) : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间内禁止跳转");
            return false;
         }
         HunterDataModel.getInstance().setPalaceAndType(2,param1);
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
         return true;
      }
   }
}

