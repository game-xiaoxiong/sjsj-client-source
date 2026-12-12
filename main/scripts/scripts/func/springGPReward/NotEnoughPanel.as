package func.springGPReward
{
   import control.gp.GPControl;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class NotEnoughPanel extends CommonWindow
   {
      
      private var m_type:int;
      
      private var m_btnGoMall:F_button;
      
      private var m_btnGetGP:F_button;
      
      private var m_textMonth:F_label;
      
      public function NotEnoughPanel()
      {
         super();
      }
      
      public function setType(param1:int) : void
      {
         m_type = param1;
         this.readyToUpdateWhenMainData();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnGoMall = new F_button(m_mainView["fla_btnGoMall"] as SimpleButton);
         m_btnGetGP = new F_button(m_mainView["fla_btnGetGP"] as SimpleButton);
         m_textMonth = new F_label(m_mainView["fla_textMonth"] as TextField);
         m_btnGoMall.addEventListener("click",onGOMall);
         m_btnGetGP.addEventListener("click",onGetGP);
      }
      
      private function onGOMall(param1:MouseEvent) : void
      {
         this.hide();
         SpringGPRewardControl.getInstance().openToMall();
      }
      
      private function onGetGP(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SpringGPReward";
         mainViewClass = "SpringGPPanel_NotEnough_Mc";
         this.hasMask = true;
         moveable = true;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
      
      private function update() : void
      {
         m_textMonth.text = (SpringGPRewardControl.getInstance().getCfgById(m_type).gpMonth - SpringGPRewardControl.getInstance().rewardData.month).toString();
      }
      
      override public function show() : void
      {
         super.show();
         this.x = 300;
         this.y = 170;
      }
   }
}

