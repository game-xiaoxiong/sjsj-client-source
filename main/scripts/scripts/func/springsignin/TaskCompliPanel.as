package func.springsignin
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.springsignin.SpringSignInSend;
   
   public class TaskCompliPanel
   {
      
      private var m_mcView:MovieClip;
      
      public function TaskCompliPanel(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         m_mcView.mouseChildren = false;
         m_mcView.mouseEnabled = false;
         initPanle();
      }
      
      private function initPanle() : void
      {
         m_mcView.visible = false;
         m_mcView["fla_txtNext"].mouseEnabled = false;
         (m_mcView["fla_btnStarNext"] as SimpleButton).addEventListener("click",onClick);
      }
      
      public function updateComp(param1:Boolean) : void
      {
         m_mcView.visible = param1;
         if(!param1)
         {
            return;
         }
         if(m_mcView.hasOwnProperty("fla_txtNowDes"))
         {
            m_mcView["fla_txtNowDes"].text = "第" + SpringSignInData.instance.iRound + "轮消费目标达成";
         }
         if(SpringSignInData.instance.iRound == 1)
         {
            m_mcView["fla_mcShow2"].visible = true;
         }
         else
         {
            m_mcView["fla_mcShow2"].visible = false;
         }
         m_mcView["fla_txtNext"].text = "" + (SpringSignInData.instance.iRound + 1);
         m_mcView["fla_txtNext"].text = SpringSignInData.instance.getHasGetRewardNum();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         SpringSignInSend.requestNextRound();
      }
   }
}

