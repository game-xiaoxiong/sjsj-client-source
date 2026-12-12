package func.anniversary.blessingWall
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.anniversary.AnniversaryModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class AnniversaryOneEvaluate
   {
      
      private var m_content:MovieClip;
      
      private var m_btnEvaluate:F_button;
      
      private var m_mcEvaluateBar:MovieClip;
      
      private var m_textCount:F_label;
      
      private var m_index:int;
      
      private var m_currentMonth:int;
      
      public function AnniversaryOneEvaluate(param1:MovieClip, param2:int)
      {
         super();
         m_index = param2;
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_btnEvaluate = new F_button(m_content["fla_btnEvaluate"] as SimpleButton);
         m_mcEvaluateBar = m_content["fla_mcEvaluateBar"] as MovieClip;
         m_mcEvaluateBar.stop();
         m_btnEvaluate.addEventListener("click",onVote);
      }
      
      public function onVote(param1:MouseEvent) : void
      {
         var _loc2_:int = int(AnniversaryModule.getInstance().blessingData.voteTime[this.m_currentMonth]);
         if(DateManage.getInstance().checkPassedTime(_loc2_,0))
         {
            AnniversaryModule.getInstance().requestVote(this.m_currentMonth,this.m_index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你今天已经投过票了");
         }
      }
      
      public function setCurrentMonth(param1:int) : void
      {
         m_currentMonth = param1;
         var _loc2_:AnniversaryVoteData = AnniversaryModule.getInstance().blessingData.voteDataArr[param1];
         if(_loc2_)
         {
            this.setCountAndMaxCount(_loc2_.voteArr[this.m_index + 1],_loc2_.maxCount);
         }
         else
         {
            this.setCountAndMaxCount(0,0);
         }
      }
      
      private function setCountAndMaxCount(param1:int, param2:int) : void
      {
         if(param2 == 0)
         {
            this.m_mcEvaluateBar.gotoAndStop(1);
         }
         else
         {
            this.m_mcEvaluateBar.gotoAndStop(int(param1 * 100 / param2));
         }
         m_textCount = new F_label(m_mcEvaluateBar["fla_textCount"] as TextField);
         m_textCount.text = param1.toString();
      }
   }
}

