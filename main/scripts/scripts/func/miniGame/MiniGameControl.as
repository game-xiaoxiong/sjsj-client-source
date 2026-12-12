package func.miniGame
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import func.mission.MissionModule;
   import module.ModuleWithProgressBar;
   import ui.uiLoad.UILoadControl;
   import uiComponent.window.F_window;
   
   public class MiniGameControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:MiniGameControl;
      
      private var m_kafuCookie:F_window;
      
      private var m_exchangePanel:ScoreExchangePanel;
      
      private var m_moduleProgress:Number;
      
      private var m_controlProgress:Number;
      
      private var m_moduleCompleted:Boolean;
      
      private var m_controlCompleted:Boolean;
      
      public function MiniGameControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_barType = 2;
      }
      
      public static function getInstance() : MiniGameControl
      {
         if(!m_instance)
         {
            m_instance = new MiniGameControl();
         }
         return m_instance;
      }
      
      override public function openPanel() : void
      {
         MiniGameModule.getInstance().openGame();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_PANEL_OPEN",[ButtonLogCfg.MiniGame]));
         MissionModule.getInstance().taskListVisible = false;
      }
      
      public function openKafuPanel() : void
      {
         var _loc1_:MovieClip = null;
         if(!m_kafuCookie)
         {
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_Kafuwangzi_BingGan") as MovieClip;
            m_kafuCookie = new F_window(_loc1_);
            m_kafuCookie.hasMask = true;
         }
         if(!m_kafuCookie.isPopUp)
         {
            m_kafuCookie.show();
         }
      }
      
      public function closeKafuPanel() : void
      {
         if(m_kafuCookie && m_kafuCookie.isPopUp)
         {
            m_kafuCookie.hide();
         }
      }
      
      public function openExchangePanel() : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new ScoreExchangePanel();
         }
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
      }
      
      public function closeExchangePanel() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.hide();
            m_kafuCookie.show();
         }
      }
      
      public function refreshExchangePanel() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.refresh();
         }
      }
      
      public function onProgressWithModule(param1:Number) : void
      {
         m_moduleProgress = param1;
         this.onProgressAll();
      }
      
      override public function onProgress(param1:Number) : void
      {
         m_controlProgress = param1;
         this.onProgressAll();
      }
      
      private function onProgressAll() : void
      {
         m_progress = (m_controlProgress + m_moduleProgress) / 2;
         UILoadControl.getInstance().onProgress(m_progress,this);
      }
      
      public function loadSwfWithModule(param1:Boolean = false) : void
      {
         loadSwf("Kafuwangzibinggan",true);
         m_moduleCompleted = param1;
      }
      
      public function onloadingCompletedWithModule() : void
      {
         m_moduleCompleted = true;
         this.onAllCompleted();
      }
      
      override public function onloadingCompleted() : void
      {
         m_controlCompleted = true;
         this.onAllCompleted();
      }
      
      private function onAllCompleted() : void
      {
         if(m_moduleCompleted && m_controlCompleted)
         {
            UILoadControl.getInstance().onComplete(this);
            MiniGameModule.getInstance().allLoadingCompleted();
         }
      }
   }
}

