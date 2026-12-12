package newFunc.musicSetting
{
   import cfg.Global;
   import flash.display.SimpleButton;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.customerService.base.QQInputText;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class MusicSettingPhonePanel extends CommonWindow
   {
      
      private var m_currentTel:TextField;
      
      private var m_changeTel:TextField;
      
      private var m_telTxt:QQInputText;
      
      private var m_btnCommit:F_button;
      
      private var m_btnCancle:F_button;
      
      private var regex:RegExp;
      
      public function MusicSettingPhonePanel()
      {
         super();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_currentTel = m_mainView["fla_inputCurrentNumber"];
         m_changeTel = m_mainView["fla_inputNewNumber"];
         m_changeTel.multiline = false;
         m_telTxt = new QQInputText(m_changeTel);
         m_telTxt.maxChars = 11;
         m_telTxt.text = "请输入您的电话号码";
         m_telTxt.restrict = "0-9";
         regex = /^1[3-9]\d{9}$/;
         m_btnCommit = new F_button(m_mainView["fla_btnCommit"] as SimpleButton);
         m_btnCommit.addEventListener("click",onClick);
         m_btnCancle = new F_button(m_mainView["fla_btnCancle"] as SimpleButton);
         m_btnCancle.addEventListener("click",onCancle);
      }
      
      private function isValidPhoneNumber(param1:String) : Boolean
      {
         var _loc2_:String = param1.replace(/^\s+|\s+$/g,"");
         return regex.test(_loc2_);
      }
      
      public function openInit() : void
      {
         m_changeTel.addEventListener("focusIn",onFocusIn1);
      }
      
      private function onFocusIn1(param1:FocusEvent) : void
      {
         m_changeTel.text = "";
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         Global.g_Stage.focus = null;
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_telTxt.text.length < 11 || !this.isValidPhoneNumber(m_telTxt.text))
         {
            prompt("输入的号码格式不正确");
            return;
         }
         MusicSettingControl.getInstance().requestPhoneNumber(m_telTxt.text);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MusicSetting";
         mainViewClass = "phone_setting";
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
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_currentTel.text = MusicSettingControl.getInstance().currentPhone;
         m_telTxt.text = "";
      }
   }
}

