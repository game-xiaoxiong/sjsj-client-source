package func.sportGameThird.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public final class SportGameCountryBuffPanel extends CommonWindow
   {
      
      private var m_txtBuff:F_label;
      
      private var m_progress:MovieClip;
      
      private var m_txtProgress:F_label;
      
      public function SportGameCountryBuffPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initUI();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameThirdSelf";
         mainViewClass = "SportGameScoreBuff_Mc";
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
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      protected function initUI() : void
      {
         m_mainView.x = 98;
         m_mainView.y = 55;
         m_txtBuff = new F_label(m_mainView["fla_txtBuff"]);
         m_txtProgress = new F_label(m_mainView["fla_txtProgress"]);
         m_txtProgress.text = "";
         m_progress = m_mainView["fla_mcBar"];
         m_progress.gotoAndStop(0);
      }
      
      public function updateData(param1:int, param2:int) : void
      {
         this.m_txtBuff.text = param2 + "%";
         this.m_progress.gotoAndStop(param1);
         this.m_txtProgress.text = param1 + "%";
      }
      
      override protected function measure() : void
      {
         super.measure();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

