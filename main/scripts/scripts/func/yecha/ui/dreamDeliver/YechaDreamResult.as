package func.yecha.ui.dreamDeliver
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.other.OtherKingdomModule;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaData;
   import ui.commonComponent.CommonWindow;
   
   public class YechaDreamResult extends CommonWindow
   {
      
      private var m_txtName:TextField;
      
      private var m_btnBack:SimpleButton;
      
      private var m_btnCheckBed:SimpleButton;
      
      public function YechaDreamResult(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtName = m_mainView["fla_txtName"];
         m_btnBack = m_mainView["fla_btnMy"];
         m_btnCheckBed = m_mainView["fla_btnOther"];
         m_btnBack.addEventListener("click",onBackClick);
         m_btnCheckBed.addEventListener("click",onCheckBedClick);
      }
      
      private function onCheckBedClick(param1:MouseEvent) : void
      {
         YechaControl.getInstance().showFuncPanel(5);
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         OtherKingdomModule.getInstance().closeView();
         this.hide();
         KingdomModule.getInstance().openPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaDreamDeliver";
         mainViewClass = "YechaDreamDeliver_AfterPut_Mc";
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
         var _loc1_:YechaData = YechaControl.getInstance().funcData;
         m_txtName.text = _loc1_.currentShowKingdomData.playerData.name;
         YechaControl.getInstance().hideFuncPanel(4);
      }
   }
}

