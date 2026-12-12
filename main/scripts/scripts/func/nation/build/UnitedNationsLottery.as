package func.nation.build
{
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.nation.UnitedNationsModule;
   import func.nation.UnitedNationsRewards;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class UnitedNationsLottery
   {
      
      private var m_content:MovieClip;
      
      private var m_rewards:UnitedNationsRewards;
      
      private var m_btnStart:F_button;
      
      private var m_txtLottery:F_label;
      
      private var m_txtCommit:F_label;
      
      private var m_numLottery:int;
      
      private var m_numCommit:int;
      
      public function UnitedNationsLottery(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_rewards = new UnitedNationsRewards(m_content["fla_mcRewards"] as MovieClip);
         m_btnStart = new F_button(m_content["fla_btnStart"] as SimpleButton);
         m_btnStart.addEventListener("click",onStart);
         m_txtCommit = new F_label(m_content["fla_txtMissionCount"] as TextField);
         m_txtLottery = new F_label(m_content["fla_txtLotteryCount"] as TextField);
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(m_numLottery > 0)
         {
            if(DataBackpackControl.getInstance().getEmptyStationCount() < 1)
            {
               if(GPControl.getInstance().myGPData.vipLevel >= 5)
               {
                  HintTextControl.getInstance().showMsgById(2506);
               }
               else
               {
                  HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
               }
               return;
            }
            if(m_numCommit < 5)
            {
               HintTextControl.getInstance().showMsgById(3302,startRotate);
               return;
            }
            startRotate();
         }
         else if(UnitedNationsModule.getInstance().restDonateCount > 0)
         {
            PromptControl.getInstance().autoDestroyText("完成富国贡献可以增加抽奖次数");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("今天所有的抽奖次数已经用完了，请明天再来吧");
         }
      }
      
      private function startRotate() : void
      {
         m_rewards.moveStart();
         m_rewards.addEventListener("complete",onMovieComplete);
         m_btnStart.enabled = false;
         Send.requestLottery();
      }
      
      private function onMovieComplete(param1:Event) : void
      {
         m_btnStart.enabled = true;
      }
      
      private function stopRotate() : void
      {
         var _loc1_:int = UnitedNationsModule.getInstance().lotteryResult;
         m_rewards.moveStop(_loc1_);
      }
      
      public function refresh(param1:int) : void
      {
         if(param1 == 7)
         {
            stopRotate();
            return;
         }
         m_numLottery = UnitedNationsModule.getInstance().priData[5];
         m_numCommit = UnitedNationsModule.getInstance().priData[6];
         m_txtLottery.text = String(m_numLottery);
         m_txtCommit.text = String(m_numCommit);
         m_rewards.refreshPanel(m_numCommit);
      }
   }
}

