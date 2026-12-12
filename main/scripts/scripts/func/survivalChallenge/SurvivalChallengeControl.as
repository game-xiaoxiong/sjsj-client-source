package func.survivalChallenge
{
   import control.HintTextControl;
   import func.delayMsg.DelayMsgControl;
   import ui.prompt.PromptControl;
   
   public class SurvivalChallengeControl
   {
      
      private static var g_instance:SurvivalChallengeControl;
      
      private var m_panel:SurvivalChallengeResultPanel;
      
      private var m_survivalData:SurvivalData;
      
      public function SurvivalChallengeControl()
      {
         super();
         m_survivalData = new SurvivalData();
      }
      
      public static function getInstance() : SurvivalChallengeControl
      {
         if(!g_instance)
         {
            g_instance = new SurvivalChallengeControl();
         }
         return g_instance;
      }
      
      public function get survivalData() : SurvivalData
      {
         return m_survivalData;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SurvivalChallengeResultPanel();
         }
         m_panel.readyToUpdateWhenMainData();
         m_panel.show();
         if(m_survivalData.rewardRes != 0)
         {
            PromptControl.getInstance().autoDestroyText("背包已满，无法获得奖励");
            HintTextControl.getInstance().showBagFullMsg();
         }
      }
      
      public function receiveSurvivalData(param1:Array, param2:int, param3:int, param4:int, param5:int) : void
      {
         m_survivalData.rewardList = param1;
         m_survivalData.monCount = param3;
         m_survivalData.time = param4;
         m_survivalData.index = param2;
         m_survivalData.rewardRes = param5;
         DelayMsgControl.getInstance().pushOutSceneCallback(openPanel);
      }
   }
}

