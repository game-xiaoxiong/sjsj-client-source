package func.VeteranReturn
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class VeteranReturnOpenPanel extends CommonWindow
   {
      
      private static var SOUL_ID:Array = [10060,10209,10046,10176];
      
      private var m_btnSure:SimpleButton;
      
      private var m_vecSoulBtn:Vector.<F_button>;
      
      private var m_soulId:int = 0;
      
      public function VeteranReturnOpenPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_vecSoulBtn = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecSoulBtn.push(new F_button(m_mainView["fla_btnSoul" + _loc1_]));
            m_vecSoulBtn[_loc1_].index = _loc1_;
            m_vecSoulBtn[_loc1_].addEventListener("click",OnBtnSoulClicked);
            _loc1_++;
         }
      }
      
      private function OnBtnSoulClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         for each(var _loc3_:F_button in m_vecSoulBtn)
         {
            _loc3_.selected = false;
         }
         m_vecSoulBtn[_loc2_.index].selected = true;
         this.m_soulId = SOUL_ID[_loc2_.index];
      }
      
      public function switchSoulSelect(param1:int) : void
      {
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(this.m_soulId == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前还没有选择武魂");
            return;
         }
         VeteranReturnSend.requestVeteranReturnSoulReward(this.m_soulId);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "VeteranReturn";
         mainViewClass = "VeteranReturn_Open";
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
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
   }
}

