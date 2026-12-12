package
{
   import Empowerment.EmpowermentControl;
   import Palace.SoulPalacePanel;
   import cfg.Global;
   import control.data.DataSoulPalace;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.hunterSoul.HunterDataModel;
   import event.GameEvent;
   import event.MainUseEvent;
   import module.ModuleManager;
   import module.ModuleWithProgressBar;
   import module.StaticModule;
   import net.LearnSkillCallBack;
   import soulCatch.CatchControl;
   import ui.activity.PromptMsgCanCallBack;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class sj_soulPalace extends ModuleWithProgressBar
   {
      
      private static var m_instance:sj_soulPalace;
      
      private static var m_view:SoulPalacePanel;
      
      public function sj_soulPalace()
      {
         super();
      }
      
      public static function getInstance() : sj_soulPalace
      {
         return m_instance;
      }
      
      public static function openSubPanel(param1:int) : void
      {
         switch(param1)
         {
            case DataSoulPalace.PANEL_CATCH_SOUL:
               CatchControl.getInstance().openPanel();
               break;
            case DataSoulPalace.PANEL_SKILL:
               ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
               break;
            case DataSoulPalace.PANEL_LEVEL_UP:
               EmpowermentControl.getInstance().openPanel();
               break;
            case DataSoulPalace.PANEL_SOUL_FORCE:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_SOULLIST_SOULFORCE));
               break;
            case DataSoulPalace.PANEL_ORBMENT:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_ORBMENT));
               break;
            case DataSoulPalace.PANEL_WEAPON_GHOST:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_SOULLIST_WEAPONGHOST));
               break;
            case DataSoulPalace.PANEL_MENTAL_METHOD:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_MENTAL_METHOD));
               break;
            case DataSoulPalace.PANEL_QIHUN:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_WEAPONGHOST));
         }
      }
      
      public static function openHunterSoul() : void
      {
         var _loc1_:PromptMsgCanCallBack = null;
         if(GameData.me.slotID == 0)
         {
            _loc1_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂殿","系统提示",PromptWindowControl.PROMPT_TYPE_OK);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         sj_soulPalace.getInstance().closePanel();
         HunterDataModel.getInstance().setPalaceAndType(HunterDataModel.HUNTER_SOUL_NORMAL);
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
      }
      
      override public function init() : void
      {
         m_instance = this;
         m_barType = 2;
         LearnSkillCallBack.initRegesters();
         loadSwf("SoulPalace_Res");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_view = new SoulPalacePanel();
         this.openPanel();
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_view.isPopUp)
         {
            m_view.show();
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_OPEN_PALACE));
         }
         openSubPanel(DataSoulPalace.getInstance().currentOpenPanel);
         DataSoulPalace.getInstance().resetOpenPanel();
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(m_view.isPopUp)
         {
            m_view.hide();
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_ClOSE_PALACE));
         }
      }
      
      override public function openOrClosePanel() : void
      {
         super.openOrClosePanel();
         if(!m_view)
         {
            return;
         }
         if(m_view.isPopUp)
         {
            this.closePanel();
         }
         else
         {
            this.openPanel();
         }
      }
   }
}

