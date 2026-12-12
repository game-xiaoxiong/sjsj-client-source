package func.lanternsFestival
{
   import control.prompt.PromptWindowControl;
   import flash.display.SimpleButton;
   import func.lantern.protocal.LanternSend;
   import func.lanternsFestival.ui.LanternsCity;
   import func.lanternsFestival.ui.LanternsExchangePanel;
   import func.mission.DataMissionControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonExchangeItemData;
   import ui.story.NewStoryModule;
   
   public class LanternsCityExchangeControl
   {
      
      private static const IS_ACTIVITY_OPEN:Boolean = true;
      
      private static var g_instance:LanternsCityExchangeControl;
      
      public static const MISSION_NOTOPEN:int = 1;
      
      public static const MISSION_UNCOMPLETE:int = 2;
      
      public static const MISSION_COMPLETE:int = 3;
      
      private var m_panel:LanternsExchangePanel;
      
      private var m_cityPanel:LanternsCity;
      
      private var m_taskBtnVec:Vector.<SimpleButton> = new Vector.<SimpleButton>();
      
      private var m_exchangeInfoArr:Array = [];
      
      private var m_justExchangeDataItem:CommonExchangeItemData;
      
      private var m_missionStatusArr:Array = [0,2,1,1,1];
      
      public function LanternsCityExchangeControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("单例");
         }
         absInitData();
         absInitProtocal();
         absInitPanel();
      }
      
      public static function getInstance() : LanternsCityExchangeControl
      {
         if(!g_instance)
         {
            g_instance = new LanternsCityExchangeControl();
         }
         return g_instance;
      }
      
      public function get taskBtnVec() : Vector.<SimpleButton>
      {
         return m_taskBtnVec;
      }
      
      private function absInitPanel() : void
      {
         m_panel = new LanternsExchangePanel();
         m_cityPanel = new LanternsCity();
      }
      
      private function absInitProtocal() : void
      {
      }
      
      public function updateTaskItems() : void
      {
         countMissionArr();
         m_cityPanel.readyToUpdateWhenMainData();
      }
      
      public function onTaskComplete(param1:int) : void
      {
         switch(param1 - 516)
         {
            case 0:
               NewStoryModule.getInstance().startStory(500055);
               break;
            case 1:
               NewStoryModule.getInstance().startStory(500057);
               break;
            case 2:
               NewStoryModule.getInstance().startStory(500059);
               break;
            case 3:
               NewStoryModule.getInstance().startStory(500061);
         }
      }
      
      private function absInitData() : void
      {
      }
      
      public function openExchangePanel() : void
      {
         LanternSend.requestLanternData();
         m_panel.show();
      }
      
      public function openCityPanel() : void
      {
         m_cityPanel.show();
      }
      
      public function checkExchanged(param1:int, param2:int) : Boolean
      {
         if(m_exchangeInfoArr[param1] && m_exchangeInfoArr[param1] == param2)
         {
            return true;
         }
         return false;
      }
      
      public function receiveExchangeInfo(param1:Array) : void
      {
         m_exchangeInfoArr = param1;
         m_panel.readyToUpdateWhenMainData();
      }
      
      public function Update() : void
      {
         m_panel.readyToUpdateWhenMainData();
      }
      
      public function get exchangeInfo() : Array
      {
         return m_exchangeInfoArr;
      }
      
      public function afterExchangeSuccess() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_justExchangeDataItem.isOnce)
         {
            _loc2_ = "你获得了以下物品\n时装请在装扮屋中使用";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
            _loc1_.yesLabel = "确认";
            _loc1_.pustProp(m_justExchangeDataItem.prop);
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      public function requestExchange(param1:CommonExchangeItemData) : void
      {
         if(param1)
         {
            m_justExchangeDataItem = param1;
            LanternSend.requestLanternMoneyExchange(param1.id);
         }
      }
      
      public function getMissionIdByIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = 516;
               break;
            case 1:
               _loc2_ = 517;
               break;
            case 2:
               _loc2_ = 518;
               break;
            case 3:
               _loc2_ = 519;
         }
         return _loc2_;
      }
      
      private function countMissionArr() : void
      {
         if(DataMissionControl.getInstance().getTaskIsComp(getMissionIdByIndex(1)))
         {
            m_missionStatusArr[1] = 3;
            if(DataMissionControl.getInstance().getTaskIsComp(getMissionIdByIndex(2)))
            {
               m_missionStatusArr[2] = 3;
               if(DataMissionControl.getInstance().getTaskIsComp(getMissionIdByIndex(3)))
               {
                  m_missionStatusArr[3] = 3;
                  if(DataMissionControl.getInstance().getTaskIsComp(getMissionIdByIndex(4)))
                  {
                     m_missionStatusArr[4] = 3;
                  }
                  else
                  {
                     m_missionStatusArr[4] = 2;
                  }
               }
               else
               {
                  m_missionStatusArr[3] = 2;
                  m_missionStatusArr[4] = 1;
               }
            }
            else
            {
               m_missionStatusArr[2] = 2;
               m_missionStatusArr[3] = 1;
               m_missionStatusArr[4] = 1;
            }
         }
         else
         {
            m_missionStatusArr[1] = 2;
            m_missionStatusArr[2] = 1;
            m_missionStatusArr[3] = 1;
            m_missionStatusArr[4] = 1;
         }
      }
      
      public function getMissionStatus(param1:int) : int
      {
         return m_missionStatusArr[param1];
      }
   }
}

