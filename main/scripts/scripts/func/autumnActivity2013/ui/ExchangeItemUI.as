package func.autumnActivity2013.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.autumnActivity2013.data.ExchangeItemData;
   import func.fashionRoom.FashionDataControl;
   import func.pumpkinCity.PumpkinCityModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class ExchangeItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_mcItemGrid:F_absGrid;
      
      private var m_txtPropName:F_label;
      
      private var m_txtMoonCakeNum:TextField;
      
      private var m_btnExchage:F_button;
      
      private var m_btnFlower:F_button;
      
      private var m_mcOnceFlag:MovieClip;
      
      private var m_mcRaw:F_itemTip;
      
      private var m_mcCooked:F_itemTip;
      
      private var m_cookedType:F_itemType;
      
      private var m_mcExchanged:MovieClip;
      
      private var m_exchangeItemData:ExchangeItemData;
      
      private var m_visible:Boolean;
      
      private var m_tip:F_itemTip;
      
      public function ExchangeItemUI(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_mcItemGrid = new F_absGrid(0,m_content["fla_mcItemGrid"]);
         m_mcOnceFlag = m_content["fla_onceFlag"];
         m_mcExchanged = m_content["fla_mcExchanged"];
         m_mcOnceFlag.mouseEnabled = false;
         m_mcOnceFlag.mouseChildren = false;
         m_txtPropName = new F_label(m_content["fla_txtItemName"] as TextField);
         m_txtPropName.bold = true;
         m_txtMoonCakeNum = m_content["fla_txtMoonCakeNum"];
         m_btnExchage = new F_button(m_content["fla_btnExchange"]);
         if(m_content["fla_btnPresentFlower"] != null)
         {
            m_btnFlower = new F_button(m_content["fla_btnPresentFlower"]);
            m_btnFlower.addEventListener("click",onGetFlower);
         }
         m_cookedType = new F_itemType(m_content["fla_mcCooked"],false);
         m_cookedType.setType(30183);
         m_btnExchage.enabled = false;
         m_btnExchage.addEventListener("click",onExchange);
         m_tip = new F_itemTip(m_content["fla_btnExchange"]);
         m_tip.tipWidth = 100;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         m_content.visible = m_visible;
      }
      
      public function get exchangeItemData() : ExchangeItemData
      {
         return m_exchangeItemData;
      }
      
      public function set exchangeItemData(param1:ExchangeItemData) : void
      {
         var _loc2_:int = 0;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         var _loc3_:Array = PumpkinCityModule.getInstance().exchangeStatusArray;
         m_content.visible = true;
         m_exchangeItemData = param1;
         m_mcOnceFlag.visible = m_exchangeItemData.isOnce;
         if(m_exchangeItemData.prop)
         {
            if(m_exchangeItemData.prop.ItemKind2 == 16)
            {
               m_exchangeItemData.prop.soulBallSkillArr[1] = getSkillId(m_exchangeItemData.prop.itemId);
               m_exchangeItemData.prop.soulBallLv = 1;
            }
            m_txtPropName.text = m_exchangeItemData.prop.name;
         }
         else
         {
            m_txtPropName.text = "";
         }
         m_mcItemGrid.addOrUpdateIcon(m_exchangeItemData.prop);
         m_txtMoonCakeNum.text = m_exchangeItemData.moonCakeNum.toString();
         if(checkResEnable())
         {
            m_txtMoonCakeNum.textColor = 16777215;
         }
         else
         {
            m_txtMoonCakeNum.textColor = 16711680;
         }
         if(_loc3_[m_exchangeItemData.exchangeId])
         {
            _loc2_ = int(_loc3_[m_exchangeItemData.exchangeId]);
         }
         else
         {
            _loc2_ = 0;
         }
         m_tip.tipContent = "限兑：" + _loc2_ + "/" + m_exchangeItemData.limitCnt + "次";
         if(m_exchangeItemData.isExchanged || _loc2_ == m_exchangeItemData.limitCnt)
         {
            m_mcExchanged.visible = true;
            m_btnExchage.enabled = false;
         }
         else
         {
            m_mcExchanged.visible = false;
            m_btnExchage.enabled = true;
         }
      }
      
      private function getSkillId(param1:int) : int
      {
         return int((param1 - 9000) * 10000 + 201);
      }
      
      private function checkResEnable() : Boolean
      {
         if(PumpkinCityModule.getInstance().coinNum < m_exchangeItemData.moonCakeNum)
         {
            return false;
         }
         return true;
      }
      
      private function checkPackEnable() : Boolean
      {
         return true;
      }
      
      private function checkCanExchange() : Boolean
      {
         return checkPackEnable() && checkResEnable();
      }
      
      protected function onExchange(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(FashionDataControl.getInstance().checkHasItem(this.m_exchangeItemData.prop.itemId))
         {
            PromptControl.getInstance().autoDestroyText("你已经拥有时装:" + this.m_exchangeItemData.prop.name + ",无需兑换");
            return;
         }
         if(!checkResEnable())
         {
            _loc3_ = "你的战鬼徽章不足，通过【马戏团】或【南瓜街】或【亡灵之家】可拿到战鬼徽章哦";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",3);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         if(!checkPackEnable())
         {
            PromptControl.getInstance().autoDestroyText("背包已满，清理背包再来兑换吧");
            return;
         }
         PumpkinCityModule.getInstance().requestExchangeReward(m_exchangeItemData.exchangeId);
      }
      
      protected function onGetFlower(param1:MouseEvent) : void
      {
         PumpkinCityModule.getInstance().openFlowerPanel();
      }
   }
}

