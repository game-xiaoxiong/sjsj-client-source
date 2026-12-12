package Empowerment
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import event.GameEvent;
   import event.LocalEvent;
   import module.ModuleManager;
   import module.ModuleWithProgressBar;
   import module.StaticModule;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   
   public class EmpowermentControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:EmpowermentControl;
      
      private var m_panel:EmpowermentPanel;
      
      public var curSoulSlot:int = 0;
      
      public var curSoulLockState:Boolean;
      
      public function EmpowermentControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         this.init();
         Global.g_LocalEvents.addEventListener(GameEvent.CHANGE_SOULLOCK,this.updateSoulLockState);
         Global.g_LocalEvents.addEventListener(GameEvent.CHANGE_SOULLOCK_STATE,this.updatePanel);
      }
      
      public static function getInstance() : EmpowermentControl
      {
         if(!m_instance)
         {
            m_instance = new EmpowermentControl();
            ModuleManager.getInstance().pushModule(StaticModule.name_SoulLevelUp,m_instance);
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         loadSwf("SoulEmpowerment");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         this.m_panel = new EmpowermentPanel();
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
            _loc1_ = new PromptMsgCanCallBack("需要有武魂出战方能升级武魂。","提示",PromptWindowControl.PROMPT_TYPE_OK,null);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         if(!this.m_panel.isPopUp)
         {
            this.m_panel.show();
            this.m_panel.openInit();
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.SYS_MARK_BUTTON_CLICK,[ButtonLogCfg.SoulUp]));
         }
      }
      
      public function updateSoulLockState(param1:GameEvent) : void
      {
         this.curSoulSlot = param1.Parameter;
      }
      
      public function updatePanel(param1:GameEvent) : void
      {
         if(this.m_panel)
         {
            this.curSoulLockState = param1.Parameter;
            this.m_panel.onSoulInfoLockChange();
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_panel.isPopUp)
         {
            PopUpControl.removePopUp(this.m_panel);
         }
      }
   }
}

