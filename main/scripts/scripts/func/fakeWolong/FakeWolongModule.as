package func.fakeWolong
{
   import cfg.Global;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import event.GameEvent;
   import func.fakeWolong.protocal.FakeWolongCallback;
   import func.fakeWolong.protocal.FakeWolongSend;
   import func.kingdom.KingdomModule;
   import func.mission.MissionModule;
   import ui.activity.PromptMsgCanCallBack;
   
   public final class FakeWolongModule
   {
      
      private static var g_instance:FakeWolongModule;
      
      private var m_panel:FakeWolongPanel;
      
      private var m_data:FakeWolongData;
      
      public function FakeWolongModule()
      {
         super();
         m_data = new FakeWolongData();
         MissionModule.getInstance().addUnshowMission(FakeWolongCfg.TASK_ARR);
         FakeWolongCallback.initRegesters();
         FakeWolongSend.requestFakeWolongData();
         initListener();
      }
      
      public static function getInstance() : FakeWolongModule
      {
         if(!g_instance)
         {
            g_instance = new FakeWolongModule();
         }
         return g_instance;
      }
      
      public function openPanel() : void
      {
         if(!FakeWolongCfg.checkPretaskOver())
         {
            this.showHintPanel();
            return;
         }
         if(!m_panel)
         {
            m_panel = new FakeWolongPanel();
         }
         m_panel.show();
      }
      
      private function showHintPanel() : void
      {
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack("卧龙塔被封锁了，请前往城池了解。","系统提示",4,jumpToKingdom);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function jumpToKingdom() : void
      {
         CacheData.getInstance().activityStart = 0;
         PracticeTowerControl.getInstance().closePanel();
         KingdomModule.getInstance().openPanel();
      }
      
      private function initListener() : void
      {
         Global.g_LocalEvents.addEventListener("MISSION_CHANGE",onMissionChange);
      }
      
      private function removeListener() : void
      {
         Global.g_LocalEvents.removeEventListener("MISSION_CHANGE",onMissionChange);
      }
      
      private function onMissionChange(param1:GameEvent) : void
      {
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
      
      public function getData() : FakeWolongData
      {
         return this.m_data;
      }
      
      public function receiveNewData(param1:int) : void
      {
         switch(param1)
         {
            case 0:
            case 1:
               this.m_data.hasGetReward = false;
               break;
            case 2:
               this.m_data.hasGetReward = true;
         }
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
   }
}

