package ui.preventIndulge
{
   import cfg.Global;
   import data.LogOnData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class PanelRegister extends F_window
   {
      
      private var m_btnClose:F_button;
      
      private var m_textName:TextField;
      
      private var m_textID:TextField;
      
      private var m_btnConfirm:F_button;
      
      private var m_btnCancel:F_button;
      
      public function PanelRegister()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_preventIndulge_Register") as MovieClip;
         super();
         initName();
         this.hasMask = true;
         this.layer = 9;
         this.m_btnCancel.addEventListener("click",this.onClose);
         this.m_btnConfirm.addEventListener("click",this.onSubmit);
      }
      
      private function initName() : void
      {
         m_textName = m_mainView["fla_textName"] as TextField;
         m_textName.maxChars = 6;
         m_textName.multiline = false;
         m_textID = m_mainView["fla_textID"] as TextField;
         m_textID.multiline = false;
         m_textID.maxChars = 18;
         m_textID.restrict = "0-9 A-Z a-z";
         this.resetText();
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         this.addEventListener("keyDown",onKeyDown);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.m_mainView.width;
         measuredHeight = this.m_mainView.height;
      }
      
      public function setToDefaultPosition() : void
      {
         this.x = 400;
         this.y = 150;
      }
      
      private function onSubmit(param1:MouseEvent) : void
      {
         if(this.m_textID.text == "" && this.m_textName.text == "")
         {
            PreventIndulgeControl.getInstance().showRegisterFailMessage("身份证号和姓名不能为空。");
            return;
         }
         if(this.m_textID.text == "")
         {
            PreventIndulgeControl.getInstance().showRegisterFailMessage("身份证号不能为空。");
            return;
         }
         if(this.m_textName.text == "")
         {
            PreventIndulgeControl.getInstance().showRegisterFailMessage("姓名不能为空。");
            return;
         }
         var _loc2_:Object = {
            "uid":LogOnData.uid,
            "card":m_textID.text,
            "truename":m_textName.text
         };
         trace("发送防沉迷认证信息:uid[",_loc2_.uid,"]card[",_loc2_.card,"]truename[",_loc2_.truename,"]");
         PreventIndulgeControl.getInstance().submitPreventIndulgeInfo(_loc2_);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         PreventIndulgeControl.getInstance().closeRegisterPanel();
      }
      
      public function resetText() : void
      {
         this.m_textID.text = "";
         this.m_textName.text = "";
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.onClose(null);
      }
   }
}

