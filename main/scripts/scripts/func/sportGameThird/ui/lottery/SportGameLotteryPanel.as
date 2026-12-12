package func.sportGameThird.ui.lottery
{
   import flash.display.MovieClip;
   import func.dragonVally.ui.dragonValley.dragonMedal.MedalCondition;
   import func.dragonVally.ui.dragonValley.dragonMedal.MedalControl;
   import func.dragonVally.ui.dragonValley.dragonMedal.MedalLottery;
   import net.protocol.activity.laborday.LabordaySend;
   import ui.commonComponent.CommonWindow;
   import utils.MissionCalculateControl;
   
   public class SportGameLotteryPanel extends CommonWindow
   {
      
      private var m_condition:MedalCondition;
      
      private var m_lottery:MedalLottery;
      
      public function SportGameLotteryPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 50;
         m_mainView.y = 30;
         m_condition = new MedalCondition(m_mainView["fla_mcCondition"] as MovieClip);
         m_lottery = new MedalLottery(m_mainView["fla_mcLottery"] as MovieClip);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameLottery";
         mainViewClass = "SportGameLottery_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         m_condition.refresh();
         m_lottery.refresh();
         MedalControl.getInstance().checkAndChangeMissionStatus();
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         MissionCalculateControl.getInstance().foreachSoul();
         LabordaySend.requestBadgeInfo();
         MedalControl.getInstance().checkAndChangeMissionStatus();
         super.updateWhenShow();
      }
   }
}

