package newFunc.treasureBowl
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.customerService.base.InputText;
   import ui.customerService.base.QQInputText;
   import ui.messageWindow.chat.PanelInputTreasureBowlMsg;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.tip.F_itemTip;
   import utils.SWFUtils;
   
   public class TreasureBowl extends CommonWindow
   {
      
      private var m_nameInput:TextField;
      
      private var m_telInput:TextField;
      
      private var m_addressInput:TextField;
      
      private var m_nameTxt:InputText;
      
      private var m_telTxt:QQInputText;
      
      private var m_nameNumTxt:TextField;
      
      private var m_btnCommit:F_button;
      
      private var m_help:F_itemTip;
      
      private var m_mcReward:MovieClip;
      
      private var m_rewardType:int;
      
      protected var m_inputFrm:MovieClip;
      
      protected var m_input:PanelInputTreasureBowlMsg;
      
      private var m_mcBox:MovieClip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int = 0;
      
      private var sizeString:String = "";
      
      public function TreasureBowl()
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
         m_mainView.x = -170;
         m_mainView.y = 30;
         m_nameInput = m_mainView["fla_textName"];
         m_nameInput.multiline = false;
         m_nameTxt = new InputText(m_nameInput);
         m_nameTxt.limitChars = 10;
         m_nameTxt.text = "请输入您的姓名";
         m_nameTxt.restrict = "_|[]\\-{}｛｝《》＝＋——×＆<>=+()（）‘“”’;:\'\"<>/？、！@＠＃％－【】#￥%……&*，。!.,０-９ａ-ｚＡ-Ｚa-z0-9A-Z一-龥";
         m_nameNumTxt = m_mainView["fla_textNameLeft"];
         m_nameNumTxt.mouseEnabled = false;
         m_nameNumTxt.text = "5";
         m_nameTxt.leaveWordTxt = m_nameNumTxt;
         m_telInput = m_mainView["fla_textTel"];
         m_telInput.multiline = false;
         m_telTxt = new QQInputText(m_telInput);
         m_telTxt.maxChars = 11;
         m_telTxt.text = "请输入您的电话号码";
         m_telTxt.restrict = "0-9";
         m_btnCommit = new F_button(m_mainView["fla_btnCommit"] as SimpleButton);
         m_btnCommit.addEventListener("click",onClick);
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 300;
         m_help.tipContent = "<font color=\'#00FF00\'>周边中奖规则说明：</font>\n1、请在2025年12月25日22点截止前填写并提交您的收件信息；\n2、请确保您填写的信息真实有效,在截止时间前可反复修改提交；\n3、该奖品由神将世界官方统一发货包邮送出,不会以任何方式收取费用,请注意甄别查收；\n4、如若提交超时，该奖品作失效处理。\n<font color=\'#00FF00\'>衣服尺码说明：</font>\n1、M 身高165左右\n2、L 身高170左右\n3、XL 身高175左右\n4、2XL 身高180左右\n5、3XL 身高185左右";
         m_inputFrm = m_mainView["fla_mcAddressInput"] as MovieClip;
         this.m_input = new PanelInputTreasureBowlMsg(m_inputFrm.width,m_inputFrm.height);
         SWFUtils.replaceDisplayObject(this.m_inputFrm["fla_textInput"],m_input);
         addChild(m_mainView);
         m_mcReward = m_mainView["fla_mcReward"] as MovieClip;
         m_mcBox = m_mainView["fla_mcCheckBox"];
         m_mcBox.visible = false;
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcBox["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         openInit();
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectBoxIndex != _loc2_)
         {
            m_selectBoxIndex = _loc2_;
         }
         switch(m_selectBoxIndex - 1)
         {
            case 0:
               sizeString = "M";
               break;
            case 1:
               sizeString = "L";
               break;
            case 2:
               sizeString = "XL";
               break;
            case 3:
               sizeString = "2XL";
               break;
            case 4:
               sizeString = "3XL";
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TreasureBowl";
         mainViewClass = "TreasureBowlPanel";
      }
      
      public function openInit() : void
      {
         m_nameInput.addEventListener("focusIn",onFocusIn);
         m_telInput.addEventListener("focusIn",onFocusIn1);
         if(TreasureBowlControl.getInstance().m_name != null && TreasureBowlControl.getInstance().m_name.length > 0)
         {
            updateText();
            update();
         }
      }
      
      private function onFocusIn(param1:FocusEvent) : void
      {
         m_nameInput.text = "";
         m_nameNumTxt.text = "5";
      }
      
      private function onFocusIn1(param1:FocusEvent) : void
      {
         m_telInput.text = "";
      }
      
      private function onFocusIn2(param1:FocusEvent) : void
      {
         m_addressInput.text = "";
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         if(param1)
         {
            Global.g_Stage.focus = m_input.m_text;
         }
         else
         {
            Global.g_Stage.focus = null;
         }
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         Global.g_Stage.focus = null;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_nameTxt.text.length <= 0)
         {
            prompt("小武将,你还没填写收件人姓名呢");
            return;
         }
         if(m_telTxt.text.length <= 0)
         {
            prompt("小武将,你还没填写联系号码呢");
            return;
         }
         if(m_telTxt.text.length < 11)
         {
            prompt("请填写正确有效格式的电话号码哦");
            return;
         }
         if(m_input.m_text.text.length <= 0)
         {
            prompt("小武将,你还没填写收件地址呢");
            return;
         }
         if(m_input.m_text.text.length <= 10)
         {
            prompt("请填写正确有效格式的具体地址哦");
            return;
         }
         if(this.m_selectBoxIndex == 0 && TreasureBowlControl.getInstance().rewardId == 23059)
         {
            prompt("请勾选衣服尺码");
            return;
         }
         TreasureBowlSend.requestSetAllData(m_rewardType,m_nameTxt.text,m_telTxt.text,m_input.m_text.text,sizeString);
         m_nameTxt.text = "";
         m_telTxt.text = "";
         m_nameNumTxt.text = "5";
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
         if(!m_mainView)
         {
            return;
         }
         m_rewardType = TreasureBowlControl.getInstance().m_id;
         switch(m_rewardType - 23059)
         {
            case 0:
               _loc1_ = 3;
               break;
            case 1:
               _loc1_ = 4;
               break;
            case 2:
               _loc1_ = 1;
               break;
            case 3:
               _loc1_ = 2;
         }
         m_mcReward.gotoAndStop(_loc1_);
         switch(TreasureBowlControl.getInstance().m_size)
         {
            case "M":
               m_checkboxGroup.selectItem(1);
               break;
            case "L":
               m_checkboxGroup.selectItem(2);
               break;
            case "XL":
               m_checkboxGroup.selectItem(3);
               break;
            case "2XL":
               m_checkboxGroup.selectItem(4);
               break;
            case "3XL":
               m_checkboxGroup.selectItem(5);
         }
         m_mcBox.visible = m_rewardType == 23059;
      }
      
      public function updateText() : void
      {
         if(m_nameTxt == null)
         {
            return;
         }
         m_nameTxt.text = TreasureBowlControl.getInstance().m_name;
         m_telTxt.text = TreasureBowlControl.getInstance().m_tel;
         m_input.m_text.text = TreasureBowlControl.getInstance().m_address;
      }
   }
}

