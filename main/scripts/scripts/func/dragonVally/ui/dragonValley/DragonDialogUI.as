package func.dragonVally.ui.dragonValley
{
   import cfg.Global;
   import control.catchAnything.CatchItemModule;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.hunterSoul.HunterDataModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dragonVally.DragonVallyModule;
   import func.fashionRoom.FashionRoomControl;
   import func.kingdom.KingdomModule;
   import func.nation.UnitedNationsModule;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.mainUI.MainUIContorl;
   import uiComponent.text.F_label;
   
   public class DragonDialogUI
   {
      
      private static const contentArr:Array = ["/(ㄒoㄒ)/~~君主，咱们城池里又有恐龙出现了！","一只恐龙正在国家联盟撒野，妨碍我们开会，天命小武将，你表现的时候到啦。","天命小武将，桃源村那恐龙被我的雷电劈了个半死，你再补一下刀弄死它就完美啦，嘿嘿。","不好啦，你的装扮屋里被恐龙乱入了，快去看看吧~","小小畜生，也想伪装成战魂殿的武魂？去，把它们杀掉，吾记你一功！","文若察觉远航“聚龙潭”内有大量恐龙，对人民造成威胁，是否前往？","卧龙塔第六层被恐龙群占据，请天命小武将速速前往屠龙！"];
      
      private var m_content:MovieClip;
      
      private var m_btnClose:SimpleButton;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_txtContent:F_label;
      
      private var m_btnGo:SimpleButton;
      
      private var m_index:int;
      
      public function DragonDialogUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_content.visible = false;
         m_btnClose = m_content["fla_btnClose"];
         m_btnGo = m_content["fla_btnGo"];
         m_mcAvatar = m_content["fla_mcAvatar"];
         m_mcAvatar.gotoAndStop(1);
         m_txtName = m_content["fla_txtPlayerName"];
         m_txtName.text = GameData.me.name;
         m_txtContent = new F_label(m_content["fla_txtContent"]);
         m_txtContent.bold = true;
         m_btnClose.addEventListener("click",onCloseClick);
         m_btnGo.addEventListener("click",onGoClick);
      }
      
      public function openDialog(param1:int) : void
      {
         m_index = param1;
         m_content.visible = true;
         m_mcAvatar.gotoAndStop(param1);
         m_txtContent.text = contentArr[param1 - 1];
      }
      
      public function hideDialog() : void
      {
         m_content.visible = false;
      }
      
      protected function onGoClick(param1:MouseEvent) : void
      {
         DragonVallyModule.getInstance().markCanShow(m_index);
         CatchItemModule.getInstance().updateCatchItem(1);
         DragonVallyModule.getInstance().closeMainPanel();
         switch(m_index - 1)
         {
            case 0:
               KingdomModule.getInstance().openPanel();
               break;
            case 1:
               UnitedNationsModule.getInstance().openPanel();
               break;
            case 2:
               KingdomModule.getInstance().closePanel();
               MainUIContorl.getInstance().openPanel();
               break;
            case 3:
               FashionRoomControl.getInstance().openPanel();
               break;
            case 4:
               openHunterSoul();
               break;
            case 5:
               MainUIContorl.getInstance().openPanel();
               AdventureMapContorl.getInstance().openToPass(205324);
               break;
            case 6:
               PracticeTowerControl.getInstance().onOpenWolong();
         }
      }
      
      private function openHunterSoul() : void
      {
         var _loc1_:PromptMsgCanCallBack = null;
         if(GameData.me.slotID == 0)
         {
            _loc1_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂殿。","提示",3,null);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.HunterSoul]));
         HunterDataModel.getInstance().selectedPalaceID = 0;
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
      }
      
      protected function onCloseClick(param1:MouseEvent) : void
      {
         hideDialog();
      }
   }
}

