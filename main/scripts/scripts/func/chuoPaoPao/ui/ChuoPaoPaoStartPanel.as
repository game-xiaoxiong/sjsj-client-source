package func.chuoPaoPao.ui
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import ui.commonComponent.CommonWindow;
   import utils.CommonUtils;
   
   public class ChuoPaoPaoStartPanel extends CommonWindow
   {
      
      private var m_btnStart:SimpleButton;
      
      private var m_txtLeaveTime:TextField;
      
      private var m_txtNextTime:TextField;
      
      public function ChuoPaoPaoStartPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 40;
         m_mainView.y = 20;
         m_btnStart = m_mainView["fla_btnStart"];
         m_txtLeaveTime = m_mainView["fla_txtLeaveTime"];
         m_txtNextTime = m_mainView["fla_txtNextTime"];
         m_btnStart.addEventListener("click",onStartClick);
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         ChuoPaoPaoControl.getInstance().openPaoPaoPanel();
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChuoPaoPaoStart";
         mainViewClass = "ChuoPaoPaoStart_Mainview_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_txtNextTime.text = CommonUtils.getChangeTimeFormat(ChuoPaoPaoControl.getInstance().getLeaveSec());
         m_txtLeaveTime.text = (ChuoPaoPaoControl.getInstance().GAME_CISHU - ChuoPaoPaoControl.getInstance().funcData.playedTime).toString();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         TimeManage.getInstance().add(1000,updateTxt);
      }
      
      private function updateTxt() : void
      {
         if(ChuoPaoPaoControl.getInstance().checkPlayed())
         {
            m_txtNextTime.text = "请明天再来";
         }
         else
         {
            m_txtNextTime.text = CommonUtils.getChangeTimeFormat(ChuoPaoPaoControl.getInstance().getLeaveSec());
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         TimeManage.getInstance().remove(updateTxt);
      }
   }
}

