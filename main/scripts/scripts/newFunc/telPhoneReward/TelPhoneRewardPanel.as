package newFunc.telPhoneReward
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.musicSetting.MusicSettingControl;
   import ui.commonComponent.CommonWindow;
   import ui.customerService.base.QQInputText;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class TelPhoneRewardPanel extends CommonWindow
   {
      
      private var m_inputTel:TextField;
      
      private var m_telTxt:QQInputText;
      
      private var m_btnSave:F_button;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var rewardIdList:Array = [[12058,1],[42,1],[12032,2],[12037,2]];
      
      private var regex:RegExp;
      
      public function TelPhoneRewardPanel()
      {
         super();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_inputTel = m_mainView["fla_textInput"];
         m_inputTel.multiline = false;
         m_telTxt = new QQInputText(m_inputTel);
         m_telTxt.maxChars = 11;
         m_telTxt.text = "";
         m_telTxt.restrict = "0-9";
         regex = /^1[3-9]\d{9}$/;
         m_rewardVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            m_rewardVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_btnSave = new F_button(m_mainView["fla_btnSave"] as SimpleButton);
         m_btnSave.addEventListener("click",onClick);
         this.update();
      }
      
      private function isValidPhoneNumber(param1:String) : Boolean
      {
         var _loc2_:String = param1.replace(/^\s+|\s+$/g,"");
         return regex.test(_loc2_);
      }
      
      public function openInit() : void
      {
         m_inputTel.addEventListener("focusIn",onFocusIn1);
      }
      
      private function onFocusIn1(param1:FocusEvent) : void
      {
         m_inputTel.text = "";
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
         resourceName = "TelPhoneReward";
         mainViewClass = "TelPhoneRewardPanel";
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
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = GameData.g_propList.getProp(rewardIdList[_loc1_][0]);
            _loc2_.curHeapNum = rewardIdList[_loc1_][1];
            m_rewardVec[_loc1_].addOrUpdateIcon(_loc2_);
            _loc1_++;
         }
      }
   }
}

