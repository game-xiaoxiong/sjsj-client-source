package soulCatch
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.IProxyMsg;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.soul.CatchData;
   import event.GameEvent;
   import event.SoulPalaceEvent;
   import flash.events.Event;
   import module.ModuleManager;
   import module.ModuleWithProgressBar;
   import module.StaticModule;
   import net.LearnSkillSend;
   import ui.activity.PromptMsgCanCallBack;
   
   public class CatchControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:CatchControl;
      
      private var m_catchSelect:CatchSelect;
      
      private var m_catchPanel:CatchPanel;
      
      private var m_noWine:WindowNoWine;
      
      private var m_noToken:WindowNoToken;
      
      public function CatchControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : CatchControl
      {
         if(!m_instance)
         {
            m_instance = new CatchControl();
            ModuleManager.getInstance().pushModule(StaticModule.name_SoulCatch,m_instance);
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         CatchDataModel.getInstance();
         loadSwf("CatchSoulSelect_Res");
      }
      
      public function openWindowNoWine(param1:int, param2:int, param3:int) : void
      {
         if(!this.m_noWine.isPopUp)
         {
            this.m_noWine.show();
            this.m_noWine.updateData(param1,param2,param3);
            this.m_noWine.move(360,182);
         }
      }
      
      public function closeWindowNoWine() : void
      {
         if(this.m_noWine.isPopUp)
         {
            this.m_noWine.hide();
         }
      }
      
      public function updateEvents() : void
      {
         this.m_catchPanel.updateEvents();
      }
      
      public function removeEvents() : void
      {
         this.m_catchPanel.removeEvents();
      }
      
      public function openWindowNoToken(param1:int, param2:String, param3:int) : void
      {
         this.m_noToken.show();
         this.m_noToken.move(360,182);
         this.m_noToken.updateData(param1,param2,param3);
      }
      
      public function closeWindowNoToken() : void
      {
         this.m_noToken.hide();
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         super.resetResource(param1);
         this.m_catchSelect = new CatchSelect();
         this.m_catchPanel = new CatchPanel();
         this.m_noWine = new WindowNoWine();
         this.m_noToken = new WindowNoToken();
         this.openPanel();
      }
      
      override public function openPanel() : void
      {
         var _loc1_:PromptMsgCanCallBack = null;
         super.openPanel();
         if(!m_isComplete)
         {
            return;
         }
         if(GameData.me.slotID == 0)
         {
            _loc1_ = new PromptMsgCanCallBack("需要有武魂出战方能猎魂。","提示",PromptWindowControl.PROMPT_TYPE_OK,null);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         if(!this.m_catchSelect.isPopUp)
         {
            this.m_catchSelect.openInit();
            this.m_catchSelect.show();
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_OPEN_CATCH_SOUL));
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_catchSelect.isPopUp)
         {
            this.m_catchSelect.hide();
         }
      }
      
      public function openCatchPanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!this.m_catchPanel.isPopUp)
         {
            staticCFG.is_catching = true;
            this.m_catchPanel.openInit();
            this.m_catchPanel.show();
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_OPEN_GIVE_WINE));
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_OPEN_CATCH_SOUL));
         }
      }
      
      public function buyWineResult(param1:int, param2:int) : void
      {
         var _loc3_:CatchData = CatchSelect.m_soulSlotData;
         if(param2 == 0)
         {
            LearnSkillSend.sendCatchSoul(_loc3_.itemId,param1);
         }
         else
         {
            CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.BuyWineResult));
         }
      }
      
      public function closeCatchPanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_catchPanel.isPopUp)
         {
            staticCFG.is_catching = false;
            this.m_catchPanel.hide();
         }
      }
      
      override public function openOrClosePanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!this.m_catchSelect.isPopUp)
         {
            this.openPanel();
         }
         else
         {
            this.closePanel();
         }
      }
   }
}

