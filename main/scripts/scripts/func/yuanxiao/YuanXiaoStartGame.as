package func.yuanxiao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   
   public class YuanXiaoStartGame
   {
      
      private var m_mcView:MovieClip;
      
      private var m_btnStart:SimpleButton;
      
      private var m_txtLeaveTime:TextField;
      
      private var m_btnClose:SimpleButton;
      
      public function YuanXiaoStartGame(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initPanle();
      }
      
      private function initPanle() : void
      {
         m_mcView.visible = false;
         m_btnStart = m_mcView["fla_btnStart"];
         m_btnClose = m_mcView["fla_btnClose"];
         m_txtLeaveTime = m_mcView["fla_txtLeaveTime"];
         m_btnStart.addEventListener("click",onStart);
         m_btnClose.addEventListener("click",onClose);
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         m_mcView.visible = false;
         YuanXiaoData.getInstance().iCurPass = 1;
         YuanXiaoControl.getInstance().onOpenNextPass();
      }
      
      public function onClose(param1:MouseEvent) : void
      {
         m_mcView.visible = false;
         YuanXiaoControl.getInstance().onClosePanel();
      }
      
      public function onShowStartGame() : void
      {
         m_mcView.visible = true;
         m_txtLeaveTime.text = "" + YuanXiaoData.getInstance().iLeaveTime + "/3";
         if(YuanXiaoData.getInstance().iLeaveTime > 0)
         {
            m_btnStart.mouseEnabled = true;
            m_btnStart.filters = null;
         }
         else
         {
            m_btnStart.mouseEnabled = false;
            m_btnStart.filters = F_button.FILTER_GREY_COLOR;
         }
      }
   }
}

