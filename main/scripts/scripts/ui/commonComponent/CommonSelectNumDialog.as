package ui.commonComponent
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import ui.base.LimitNumberInput;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.SWFUtils;
   
   public class CommonSelectNumDialog extends F_window
   {
      
      private var m_txtTitle:F_label;
      
      private var m_input:LimitNumberInput;
      
      private var m_txtResNum:F_label;
      
      private var m_btnOk:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_btnAddOne:F_button;
      
      private var m_btnMinusOne:F_button;
      
      private var m_btnClose:F_button;
      
      private var m_resType:int;
      
      private var m_mainType:int;
      
      private var m_isCheckOk:Boolean;
      
      private var m_sum:int;
      
      private var m_txtContent:F_label;
      
      private var m_txtNeed:F_label;
      
      private var m_sellType:int;
      
      private var m_mcResHolder:F_itemType;
      
      private var m_txtTip:F_label;
      
      private var m_limit:int;
      
      private var m_okCallback:Function;
      
      private var m_perNum:Number;
      
      private var m_mcNeedMC:MovieClip;
      
      private var m_selectDialogParam:SelectNumDialogParam;
      
      public function CommonSelectNumDialog()
      {
         this.hasMask = true;
         this.layer = 9;
         super();
      }
      
      public function set selectDialogParam(param1:SelectNumDialogParam) : void
      {
         m_selectDialogParam = param1;
      }
      
      override protected function createChildren() : void
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("InstanceView_ChooseCount_mc") as MovieClip;
         m_btnClose = new F_button(m_mainView["fla_btnClose"]);
         m_btnClose.addEventListener("click",onCloseClick);
         m_txtTitle = new F_label(m_mainView["fla_textTitle"] as TextField);
         m_btnMinusOne = new F_button(m_mainView["fla_btnMinus"] as SimpleButton);
         m_btnAddOne = new F_button(m_mainView["fla_btnAdd"] as SimpleButton);
         m_txtContent = new F_label(m_mainView["fla_textContent"] as TextField);
         var _loc1_:TextField = m_mainView["fla_textItemNum"] as TextField;
         m_txtNeed = new F_label(m_mainView["fla_txtNeed"] as TextField);
         m_txtNeed.text = "共需要:";
         m_mcNeedMC = m_mainView["fla_mcResHolder"] as MovieClip;
         m_mcResHolder = new F_itemType(m_mcNeedMC);
         m_txtTip = new F_label(m_mainView["fla_textTip"] as TextField);
         m_txtResNum = new F_label(m_mainView["fla_textResNum"] as TextField);
         m_btnOk = new F_button(m_mainView["fla_btnOK"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         this.m_input = new LimitNumberInput();
         this.m_input.textAlign = "center";
         this.m_input.fontColor = 16776960;
         this.m_input.fontSize = 20;
         this.m_input.filters = [new GlowFilter(0,1)];
         this.m_input.setActualSize(_loc1_.width,_loc1_.height);
         this.m_input.addEventListener("change",this.onInputChangeHandler);
         m_input.setTextWithDispatch("1");
         SWFUtils.replaceDisplayObject(_loc1_,m_input);
         this.m_btnAddOne.addEventListener("click",this.onNumberButtonClick);
         this.m_btnMinusOne.addEventListener("click",this.onNumberButtonClick);
         addAllListener();
         resetParam();
         super.createChildren();
      }
      
      protected function onCloseClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function addAllListener() : void
      {
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_btnOk.addEventListener("click",onOkClick);
         m_btnCancel.addEventListener("click",this.onCancelClick);
      }
      
      protected function onCancelClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      protected function onOkClick(param1:MouseEvent) : void
      {
         if(checkCanOk())
         {
            m_okCallback(int(this.m_input.text));
            this.hide();
         }
      }
      
      private function checkCanOk() : Boolean
      {
         if(int(this.m_input.text) == 0)
         {
            if(m_selectDialogParam.strIsNotNum != "")
            {
               PromptControl.getInstance().autoDestroyText(m_selectDialogParam.strIsNotNum);
               return false;
            }
            PromptControl.getInstance().autoDestroyText("不能为0");
            return false;
         }
         var _loc1_:int = Math.ceil(int(this.m_input.text) / 99);
         if(m_selectDialogParam.isCheckBag)
         {
            if(DataBackpackControl.getInstance().getEmptyStationCount() < _loc1_)
            {
               PromptControl.getInstance().autoDestroyText("选择的数量超出了背包空余格子");
               return false;
            }
         }
         if(m_isCheckOk && m_sum > getResNumByType(m_resType,m_mainType))
         {
            if(m_mainType != 0)
            {
               switch(m_mainType - 16)
               {
                  case 0:
                     if(m_resType == 138)
                     {
                        PromptControl.getInstance().autoDestroyText("数量不足");
                        return false;
                     }
               }
            }
            switch(m_resType)
            {
               case 102:
                  PromptControl.getInstance().autoDestroyText("所需肉块不足");
               case 101:
                  PromptControl.getInstance().autoDestroyText("所需石料不足");
                  break;
               case 30:
                  PromptControl.getInstance().autoDestroyText("铜币不足，过关斩将可获");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyText("铜币不足，过关斩将可获");
            }
            return false;
         }
         return true;
      }
      
      private function removeAllListener() : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_btnOk.removeEventListener("click",this.onOkClick);
         m_btnCancel.removeEventListener("click",this.onCancelClick);
      }
      
      public function onSwitchMap(param1:MouseEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            hide();
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         removeAllListener();
      }
      
      override public function show() : void
      {
         super.show();
         m_sellType = 0;
         m_btnOk.visible = true;
         addAllListener();
         if(m_loadCompleted && Boolean(isPopUp))
         {
            resetParam();
         }
      }
      
      public function showBuyAndUse() : void
      {
         super.show();
         m_sellType = 1;
         m_btnOk.visible = false;
         addAllListener();
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc3_:int = int(this.m_input.text);
         var _loc2_:int = m_input.limitMaxNum;
         switch(param1.target)
         {
            case this.m_btnAddOne:
               _loc3_ += 1;
               break;
            case this.m_btnMinusOne:
               _loc3_--;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         if(_loc2_ > -1 && _loc3_ > _loc2_)
         {
            _loc3_ = _loc2_;
         }
         this.m_input.setTextWithDispatch(String(_loc3_));
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         this.m_input.setFocus(param1);
         this.m_input.setSelection(this.m_input.text.length,this.m_input.text.length);
      }
      
      private function getResNumByType(param1:int, param2:int = 0) : int
      {
         if(param2 != 0)
         {
            param2;
         }
         switch(param1)
         {
            case 102:
               return KingdomDataControl.getInstance().getRealResNumByType(34);
            case 101:
               return KingdomDataControl.getInstance().getRealResNumByType(33);
            case 30:
               return MoneyControl.getInstance().copper;
            default:
               return -1;
         }
      }
      
      private function onInputChangeHandler(param1:Event) : void
      {
         this.m_sum = m_perNum * int(this.m_input.text);
         if(m_isCheckOk && this.m_sum > getResNumByType(m_resType,m_mainType))
         {
            this.m_txtResNum.htmlText = "<font color=\'#FF0000\'>" + this.m_sum + "</font>";
         }
         else
         {
            this.m_txtResNum.htmlText = "<font color=\'#000000\'>" + this.m_sum + "</font>";
         }
         m_txtNeed.text = m_selectDialogParam.strNeed;
         onChangeBtn();
      }
      
      private function onChangeBtn() : void
      {
         var _loc2_:int = int(this.m_input.text);
         var _loc1_:int = m_input.limitMaxNum;
         if(_loc2_ <= 0)
         {
            m_btnMinusOne.enabled = false;
         }
         else
         {
            m_btnMinusOne.enabled = true;
         }
         if(_loc1_ > -1 && _loc2_ >= _loc1_)
         {
            m_btnAddOne.enabled = false;
         }
         else
         {
            m_btnAddOne.enabled = true;
         }
      }
      
      override public function windowClose() : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      private function getItemId(param1:int, param2:int = 0) : int
      {
         if(param2 != 0)
         {
            switch(param2 - 16)
            {
               case 0:
                  if(param1 == 138)
                  {
                     return 0;
                  }
            }
         }
         switch(param1)
         {
            case 102:
               return 34;
            case 101:
               return 33;
            case 30:
               return 1;
            default:
               return 3;
         }
      }
      
      private function resetParam() : void
      {
         var _loc2_:SelectNumDialogParam = m_selectDialogParam;
         m_txtTitle.text = _loc2_.title;
         m_txtTip.text = _loc2_.tip;
         m_okCallback = _loc2_.okCallback;
         m_txtContent.htmlText = _loc2_.content;
         m_txtContent.bold = true;
         m_input.limitMaxNum = _loc2_.maxLimit;
         m_resType = _loc2_.resType;
         m_mainType = _loc2_.mainType;
         m_isCheckOk = _loc2_.isCheck;
         var _loc1_:int = getItemId(m_resType,m_mainType);
         m_mcResHolder.setType(_loc1_);
         if(_loc1_ == 0)
         {
            m_mcResHolder.setVisible(false);
         }
         else
         {
            m_mcResHolder.setVisible(true);
         }
         m_perNum = _loc2_.perNum;
         if(m_input.limitMaxNum <= 0)
         {
            m_input.setTextWithDispatch("0");
            m_txtResNum.text = "0";
         }
         else
         {
            m_input.setTextWithDispatch("1");
            m_txtResNum.text = m_perNum.toString();
         }
         if(this.stage && m_input)
         {
            this.stage.focus = m_input.textField;
         }
      }
   }
}

