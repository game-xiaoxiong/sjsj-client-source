package func.chuoPaoPao.ui
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import ui.commonComponent.CommonWindow;
   
   public class TickCountPaoPaoPanel extends CommonWindow
   {
      
      private var m_mc:MovieClip;
      
      private var m_txt:TextField;
      
      public function TickCountPaoPaoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mc = m_mainView["fla_mcCount"]["fla_mcSubCount"];
         m_txt = m_mc["fla_txtCount"];
         m_mc = m_mainView["fla_mcCount"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChuoPaoPao";
         mainViewClass = "ChuoPaoPao_TickCount_mc";
         hasMask = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateTickCount();
         TimeManage.getInstance().add(1000,updateTickCount);
      }
      
      private function updateTickCount() : void
      {
         if(ChuoPaoPaoControl.getInstance().getLeaveSec() < 0)
         {
            this.hide();
         }
         m_txt.text = ChuoPaoPaoControl.getInstance().getLeaveSec().toString();
         m_mc.gotoAndPlay(1);
      }
   }
}

