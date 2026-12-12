package newFunc.fubao
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import newFunc.ActivitySend;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   
   public class FubaoPosterPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_checkBox:CheckBoxProxy;
      
      private var m_mcDay:MovieClip;
      
      private var m_btnSee:F_button;
      
      private var m_mcGet:MovieClip;
      
      public function FubaoPosterPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = -220;
         m_mainView.y = -52;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(54);
         m_checkBox = new CheckBoxProxy(m_mainView["fla_checkBox"]);
         m_checkBox.select = false;
         m_checkBox.visible = false;
         m_checkBox.addEventListener("click",onClick);
         m_tip = new F_itemTip(m_mainView["fla_help"]);
         m_tip.tipWidth = 300;
         m_tip.tipContent = _loc1_["Param1"];
         m_mcDay = m_mainView["fla_mcDay"];
         var _loc2_:int = 11 - DateManage.getInstance().getCheckedNowTime().date;
         if(_loc2_ > 7 || _loc2_ < 1)
         {
            _loc2_ = 7;
         }
         m_mcDay.gotoAndStop(_loc2_);
         m_mcDay.visible = false;
         m_btnSee = new F_button(m_mainView["fla_btnSee"]);
         m_btnSee.addEventListener("click",onClick1);
         m_btnSee.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_checkBox.select)
         {
            ActivitySend.requestExchange(0,54);
         }
         else
         {
            ActivitySend.requestExchange(0,54,0);
         }
      }
      
      private function onClick1(param1:MouseEvent) : void
      {
         FubaoPosterSend.requestBuffData();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FubaoPoster";
         mainViewClass = "FubaoPosterPanel";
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
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         ActivitySend.requestExchange(100,0);
         update();
      }
      
      public function update() : void
      {
      }
   }
}

