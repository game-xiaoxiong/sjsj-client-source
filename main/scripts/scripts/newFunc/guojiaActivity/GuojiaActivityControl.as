package newFunc.guojiaActivity
{
   import cfg.Global;
   import cookie.CacheData;
   import event.GameEvent;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import func.driveYearBeast.DriveYearBeastExchangePanel;
   import func.driveYearBeast.DriveYearBeastSend;
   import newFunc.lvBuActivity.LvBuActivityControl;
   import ui.story.NewStoryModule;
   
   public class GuojiaActivityControl
   {
      
      private static var m_instance:GuojiaActivityControl;
      
      private var m_panel:GuojiaActivityPanel;
      
      private var m_exchPanel:DriveYearBeastExchangePanel;
      
      public function GuojiaActivityControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : GuojiaActivityControl
      {
         if(!m_instance)
         {
            m_instance = new GuojiaActivityControl();
         }
         return m_instance;
      }
      
      private function onGameEventCase(param1:GameEvent) : void
      {
         openPanel();
      }
      
      private function onGameEvent(param1:GameEvent) : void
      {
         close();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new GuojiaActivityPanel();
            Global.g_LocalEvents.addEventListener("OPEN_ACTIVITY",onGameEventCase);
            Global.g_LocalEvents.addEventListener("CLOSE_ACTIVITY",onGameEvent);
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            if(LvBuActivityControl.getInstance().checkShowNewStory(180171))
            {
               NewStoryModule.getInstance().startStory(180171);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",180171);
            }
         }
         DongzhuoSend.requestData();
      }
      
      public function update() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function close() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function hideBox() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hideBox();
         }
      }
      
      public function openExchPanel() : void
      {
         if(!m_exchPanel)
         {
            m_exchPanel = new DriveYearBeastExchangePanel();
         }
         if(!m_exchPanel.isPopUp)
         {
            m_exchPanel.show();
         }
         DriveYearBeastSend.requestAllData();
      }
      
      public function updateExchPanel() : void
      {
         if(m_exchPanel && m_exchPanel.isPopUp)
         {
            m_exchPanel.update();
         }
      }
      
      public function closeExchPanel() : void
      {
         if(m_exchPanel && m_exchPanel.isPopUp)
         {
            m_exchPanel.hide();
         }
      }
   }
}

