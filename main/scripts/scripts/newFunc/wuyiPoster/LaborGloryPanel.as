package newFunc.wuyiPoster
{
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.tip.F_itemTip;
   
   public class LaborGloryPanel extends CommonWindow
   {
      
      private var m_tipHelp:F_itemTip;
      
      public function LaborGloryPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.y = -20;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(56);
         m_tipHelp = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_tipHelp.tipWidth = 300;
         m_tipHelp.tipContent = _loc1_["Param1"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WuYiPoster";
         mainViewClass = "WuYiPosterPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

