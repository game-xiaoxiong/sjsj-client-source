package control.SoulChoice
{
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class ItemGmTxtPanel extends CommonWindow
   {
      
      private var m_btnClose:F_button;
      
      private var m_btnUpChange:F_button;
      
      private var m_btnSure:F_button;
      
      private var m_textGm:CommonInputText;
      
      private var m_textRe:F_label;
      
      private var m_prop:PropBaseData;
      
      private var _slotData:SoulSlotData;
      
      public function ItemGmTxtPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = new F_button(m_mainView["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_textGm = new CommonInputText(m_mainView["fla_textGm"],this,0);
         m_textGm.maxChar = 200;
         m_textRe = new F_label(m_mainView["fla_textRe"]);
         m_btnSure = new F_button(m_mainView["fla_btnSure"] as SimpleButton);
         m_btnSure.addEventListener("click",onSure);
         refresh();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulChoicePanel";
         mainViewClass = "SJ_ItemGmTxtPanel";
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:String = m_textGm.getContentStr();
         if(_loc2_ == "")
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("命令不能为空");
            return;
         }
         Send.useGmItem(SoulChoiceControl.getInstance().item,_loc2_);
         m_btnSure.enabled = false;
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
      }
      
      private function closeClickOK() : void
      {
         super.windowClose();
      }
      
      private function onOk() : void
      {
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      public function onResult() : void
      {
      }
      
      public function onOpen() : void
      {
         if(m_btnSure)
         {
            m_btnSure.enabled = true;
            (m_textGm as CommonInputText).setText("");
            m_textRe.text = "";
         }
      }
      
      public function onBtnEnabled() : void
      {
         if(m_btnSure)
         {
            m_btnSure.enabled = true;
         }
      }
      
      public function refresh() : void
      {
      }
   }
}

