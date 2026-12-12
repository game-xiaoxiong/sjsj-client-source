package func.tenguCity
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import func.kingdom.killGhost.RunningAnimation;
   import func.tenguCity.data.AchievementConfigData;
   import func.tenguCity.data.AchievementConfigDataItem;
   import func.tenguCity.data.TenguAchievementData;
   import func.tenguCity.data.TenguCityData;
   import func.tenguCity.ui.TenguAwardPanel;
   import func.tenguCity.ui.TenguCityTestView;
   import func.tenguCity.ui.TenguCityView;
   import net.protocol.chat.Send;
   import net.protocol.moonWar.MoonWarSend;
   import ui.activity.PromptMsgCanCallBack;
   
   public class TenguCityModule
   {
      
      private static var g_instance:TenguCityModule;
      
      private var m_panel:TenguCityView;
      
      private var m_awardPanel:TenguAwardPanel;
      
      private var m_testPanel:TenguCityTestView;
      
      private var m_tenguCityData:TenguCityData;
      
      public var prop:PropBaseData;
      
      private var m_tenguAchieveData:TenguAchievementData;
      
      public function TenguCityModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_tenguCityData = new TenguCityData();
         m_tenguAchieveData = new TenguAchievementData();
      }
      
      public static function getInstance() : TenguCityModule
      {
         if(!g_instance)
         {
            g_instance = new TenguCityModule();
         }
         return g_instance;
      }
      
      public function get tenguAchieveData() : TenguAchievementData
      {
         return m_tenguAchieveData;
      }
      
      public function get tenguCityData() : TenguCityData
      {
         return m_tenguCityData;
      }
      
      public function openTenguCityTestPanel() : void
      {
         if(!m_testPanel)
         {
            m_testPanel = new TenguCityTestView();
         }
         m_testPanel.show();
      }
      
      public function openTenguCityPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TenguCityView();
         }
         if(!m_panel.isPopUp)
         {
            RunningAnimation.start(m_panel.show);
         }
      }
      
      public function openAwardPanel() : void
      {
         var _loc1_:int = this.m_tenguAchieveData.tenguCurAwardIndex;
         if(_loc1_ != 0)
         {
            if(!m_awardPanel)
            {
               m_awardPanel = new TenguAwardPanel();
            }
            m_awardPanel.show();
         }
         var _loc2_:String = "  在你的帮助下，天狗城池已恢复正常。<br></br>  应广大小武将强烈要求，圣魔晶兑换与祸斗喂食延期至10月17日截止。";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      public function receiveMoonWarData(param1:int, param2:int, param3:int, param4:Number, param5:int) : void
      {
         m_tenguAchieveData.allAchieve = param3;
         m_tenguAchieveData.todayAchieve = param1;
         m_tenguAchieveData.receiveYesterdayAchieve(param2);
         m_tenguAchieveData.rewardTimeStamp = param4;
         m_tenguAchieveData.isFinalRewarded = param5 == 1;
      }
      
      public function updateAwardPanelByProtocal() : void
      {
         if(m_awardPanel)
         {
            m_awardPanel.updateWhenProtocal();
         }
      }
      
      public function receiveNotifyData(param1:int) : void
      {
         m_tenguAchieveData.addAchieve = param1;
      }
      
      public function requestMoonWarData() : void
      {
         MoonWarSend.requestAchievementData();
      }
      
      public function requestExploitReward(param1:int) : void
      {
         MoonWarSend.requestExploitReward(param1);
      }
      
      public function requestFinalReward(param1:int) : void
      {
         MoonWarSend.requestFinalReward(param1);
      }
      
      public function updateTenguCityMain() : void
      {
         if(m_panel)
         {
            m_panel.updateWhenProtocal();
         }
      }
      
      public function setDebugTime(param1:Number) : void
      {
         m_tenguCityData.setDebugTime(param1);
         trace(new Date(param1).toString());
      }
      
      public function exploitRewardSuccess() : void
      {
         if(TenguCityModule.getInstance().m_tenguAchieveData.curAwardIndex >= 8)
         {
            tellTheWorld();
         }
      }
      
      public function finalRewardSuccess() : void
      {
         throw new Error("这个奖不能领的，出错啦");
      }
      
      public function tellTheWorld() : void
      {
         sendTestInfo();
      }
      
      private function sendTestInfo() : void
      {
         var _loc1_:ChatGoods = new ChatGoods();
         _loc1_.putPlayer(1,GameData.me);
         _loc1_.putStr(2,m_tenguAchieveData.title);
         Send.sendTextMsgItems(9,4001,_loc1_);
      }
   }
}

