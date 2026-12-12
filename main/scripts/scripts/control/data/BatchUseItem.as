package control.data
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.mall.MallData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import net.protocol.goods.Send;
   import ui.base.LimitNumberInput;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.SWFUtils;
   
   public class BatchUseItem extends F_window
   {
      
      private var m_textTitle:F_label;
      
      private var m_input:LimitNumberInput;
      
      private var m_money:F_label;
      
      private var m_moneyText:F_label;
      
      private var m_okButton:F_button;
      
      private var m_cancelButton:F_button;
      
      private var m_addOneButton:F_button;
      
      private var m_minusOneButton:F_button;
      
      private var m_prop:PropBaseData;
      
      private var m_sum:int;
      
      private var m_shopId:int;
      
      private var m_npcId:int;
      
      private var m_limit:int;
      
      private var m_isMall:Boolean;
      
      private var m_mallData:MallData;
      
      private var m_buyLimit:MovieClip;
      
      private var m_buyUnLimit:MovieClip;
      
      private var m_sellType:int;
      
      private var m_mcMonyTypeHolder:MovieClip;
      
      private var m_btnBuyAndUse:F_button;
      
      private var m_textTip:F_label;
      
      public function BatchUseItem()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("NewInterface_WindowShopBuy_mc") as MovieClip;
         this.hasMask = true;
         this.layer = 9;
         super();
      }
      
      override protected function createChildren() : void
      {
         m_textTitle = new F_label(m_mainView["fla_textTitle"] as TextField);
         m_minusOneButton = new F_button(m_mainView["fla_btnMinus"] as SimpleButton);
         m_addOneButton = new F_button(m_mainView["fla_btnAdd"] as SimpleButton);
         var _loc1_:TextField = m_mainView["fla_textItemNum"] as TextField;
         m_mcMonyTypeHolder = m_mainView["fla_mcMonyTypeHolder"] as MovieClip;
         m_mcMonyTypeHolder.gotoAndStop(1);
         m_mcMonyTypeHolder.visible = false;
         m_textTip = new F_label(m_mainView["fla_textTip"] as TextField);
         m_textTip.visible = false;
         m_moneyText = new F_label(m_mainView["fla_textMoneyType"] as TextField);
         m_money = new F_label(m_mainView["fla_textMoney"] as TextField);
         m_moneyText.visible = false;
         m_money.visible = false;
         m_buyLimit = m_mainView["fla_mcBuyLimit"] as MovieClip;
         m_buyUnLimit = m_mainView["fla_mcBuyUnLimit"] as MovieClip;
         m_buyLimit.visible = false;
         m_buyUnLimit.visible = false;
         (m_mainView["fla_btnBuy"] as SimpleButton).visible = false;
         m_mainView.addChild(m_mainView["fla_btnUse"] as SimpleButton);
         m_okButton = new F_button(m_mainView["fla_btnUse"] as SimpleButton);
         m_btnBuyAndUse = new F_button(m_mainView["fla_btnBuyAndUse"] as SimpleButton);
         m_cancelButton = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         this.m_textTitle.text = "批量使用物品";
         this.m_input = new LimitNumberInput();
         this.m_input.textAlign = "center";
         this.m_input.fontColor = 16776960;
         this.m_input.fontSize = 20;
         this.m_input.filters = [new GlowFilter(0,1)];
         this.m_input.setActualSize(_loc1_.width,_loc1_.height);
         this.m_input.addEventListener("change",this.onInputChangeHandler);
         SWFUtils.replaceDisplayObject(_loc1_,m_input);
         this.m_addOneButton.addEventListener("click",this.onNumberButtonClick);
         this.m_minusOneButton.addEventListener("click",this.onNumberButtonClick);
         addAllListener();
         updateBuyProp(m_prop);
         super.createChildren();
      }
      
      private function addAllListener() : void
      {
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_okButton.addEventListener("click",this.onButtonClickHandler);
         m_btnBuyAndUse.addEventListener("click",this.onButtonClickHandler);
         m_cancelButton.addEventListener("click",this.onButtonClickHandler);
         KeyControl.addKeyDownListener(onKeyDown);
      }
      
      private function removeAllListener() : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_okButton.removeEventListener("click",this.onButtonClickHandler);
         m_btnBuyAndUse.removeEventListener("click",this.onButtonClickHandler);
         m_cancelButton.removeEventListener("click",this.onButtonClickHandler);
         KeyControl.removeKeyDownListener(onKeyDown);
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
         m_btnBuyAndUse.visible = false;
         m_okButton.visible = true;
         addAllListener();
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         if(param1.target == this.m_okButton || param1.target == this.m_btnBuyAndUse)
         {
            if(m_prop == null)
            {
               return;
            }
            Send.useRenew(m_prop.index);
         }
         this.hide();
      }
      
      private function onInputChangeHandler(param1:Event) : void
      {
         if(this.m_prop == null)
         {
            return;
         }
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
         switch(param1.target)
         {
            case this.m_addOneButton:
               _loc2_ += 1;
               break;
            case this.m_minusOneButton:
               _loc2_--;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ > m_prop.curHeapNum)
         {
            _loc2_ = int(m_prop.curHeapNum);
         }
         this.m_input.setTextWithDispatch(String(_loc2_));
      }
      
      private function onKeyDown(param1:int) : void
      {
      }
      
      public function updateBuyProp(param1:PropBaseData) : void
      {
         if(!param1)
         {
            PromptControl.getInstance().debugText("使用物品不存在");
            return;
         }
         this.m_prop = param1;
         if(m_input == null)
         {
            return;
         }
         if(m_limit > 0 && m_prop.curHeapNum > m_limit)
         {
            m_input.limitMaxNum = m_limit;
         }
         else
         {
            this.m_input.limitMaxNum = m_prop.curHeapNum;
         }
         this.m_input.setTextWithDispatch("1");
         this.m_textTitle.text = "批量使用" + this.m_prop.name;
      }
   }
}

