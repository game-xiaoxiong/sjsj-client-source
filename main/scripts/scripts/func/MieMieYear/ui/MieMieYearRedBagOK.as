package func.MieMieYear.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import func.kingdom.KingdomModule;
   import func.kingdom.other.OtherKingdomModule;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.DisplayObjectUtils;
   
   public class MieMieYearRedBagOK extends CommonWindow
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_btnGoHome:SimpleButton;
      
      private var m_btnRecord:SimpleButton;
      
      public function MieMieYearRedBagOK(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_mainView["fla_btnClose"];
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_btnGoHome = m_mainView["fla_btnGoHome"];
         m_btnRecord = m_mainView["fla_btnRecord"];
         RegisterEvent();
      }
      
      private function RegisterEvent() : void
      {
         m_btnGoHome.addEventListener("click",OnBtnGoHomeClicked);
         m_btnRecord.addEventListener("click",OnBtnRecordClicked);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MieMieYearRedBag";
         mainViewClass = "MieMieYearRegBagOK";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         DisplayObjectUtils.stopMovieClip(m_mainView);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         Update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 300;
         m_mainView.y = 50;
         Update();
      }
      
      public function Update() : void
      {
         m_txtName.text = MieMieYearControl.getInstance().otherKingdomData.playerData.name;
      }
      
      private function OnBtnGoHomeClicked(param1:MouseEvent) : void
      {
         MieMieYearControl.getInstance().closePanel(21);
         MieMieYearControl.getInstance().closePanel(22);
         OtherKingdomModule.getInstance().closeView();
         KingdomModule.getInstance().openPanel();
      }
      
      private function OnBtnRecordClicked(param1:MouseEvent) : void
      {
         MieMieYearControl.getInstance().openPanel(23);
      }
   }
}

