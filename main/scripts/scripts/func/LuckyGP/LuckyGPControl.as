package func.LuckyGP
{
   import cfg.Global;
   import flash.display.SimpleButton;
   import func.LuckyGP.data.LuckyGPData;
   import func.LuckyGP.protocal.LuckyGPSend;
   import func.LuckyGP.ui.LuckyGPPanel;
   import func.springSoulBack.QuestionBtnControl;
   
   public class LuckyGPControl
   {
      
      private static var g_instance:LuckyGPControl;
      
      private var m_funcData:LuckyGPData;
      
      private var m_panel:LuckyGPPanel;
      
      private var m_btnMessage:SimpleButton;
      
      public function LuckyGPControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initUI();
         initData();
      }
      
      public static function getInstance() : LuckyGPControl
      {
         if(!g_instance)
         {
            g_instance = new LuckyGPControl();
         }
         return g_instance;
      }
      
      public function checkShowEnable() : Boolean
      {
         return m_funcData.checkCanShow();
      }
      
      public function get funcData() : LuckyGPData
      {
         return m_funcData;
      }
      
      private function initData() : void
      {
         m_funcData = new LuckyGPData();
      }
      
      private function initUI() : void
      {
         m_panel = new LuckyGPPanel();
      }
      
      public function requestMainData() : void
      {
         LuckyGPSend.requestMainData();
      }
      
      public function showButton() : void
      {
         if(!m_btnMessage)
         {
            m_btnMessage = Global.g_ResourcesManager.getResForDisObj("NewInterface_MessageGP_Btn") as SimpleButton;
            QuestionBtnControl.getInstance().pushBtn(m_btnMessage,openPanel,true);
         }
      }
      
      public function openPanel() : void
      {
         m_panel.show();
      }
      
      public function checkAndShow() : void
      {
      }
      
      public function requestStartTick() : void
      {
         LuckyGPSend.requestStartTickCount();
      }
      
      public function requestReward() : void
      {
         LuckyGPSend.requestReward();
      }
      
      public function receiveMainData(param1:Boolean, param2:int, param3:int, param4:Number) : void
      {
         m_funcData.isLuckyDog = param1;
         m_funcData.leaveDay = param2;
         m_funcData.rewardStatus = param3;
         m_funcData.endTime = param4;
         m_panel.readyToUpdateWhenMainData();
         checkAndShow();
      }
      
      public function rewardSuccess() : void
      {
         m_panel.addRewardBubble();
      }
   }
}

