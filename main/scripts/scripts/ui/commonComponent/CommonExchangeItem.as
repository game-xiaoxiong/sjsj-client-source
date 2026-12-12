package ui.commonComponent
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.mallActivity.tryFashion.MallTryFashionRoleView;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class CommonExchangeItem
   {
      
      protected var m_content:MovieClip;
      
      protected var m_mcItemGrid:F_absGrid;
      
      protected var m_txtPropName:TextField;
      
      protected var m_txtMoonCakeNum:TextField;
      
      protected var m_btnExchage:F_button;
      
      protected var m_mcOnceFlag:MovieClip;
      
      protected var m_mcRaw:F_itemTip;
      
      protected var m_mcCooked:F_itemTip;
      
      protected var m_cookedType:F_itemType;
      
      protected var m_mcExchanged:MovieClip;
      
      protected var m_btnTryUse:SimpleButton;
      
      protected var m_tryFashionRoleView:MallTryFashionRoleView;
      
      protected var m_isCanTryFashion:Boolean = false;
      
      protected var m_txtLimitCnt:TextField;
      
      protected var m_exchangeItemData:CommonExchangeItemData;
      
      protected var m_visible:Boolean;
      
      private var _exchanged:int;
      
      public function CommonExchangeItem(param1:MovieClip, param2:MallTryFashionRoleView = null)
      {
         super();
         this.m_content = param1;
         if(param2 == null)
         {
            m_isCanTryFashion = false;
         }
         else
         {
            m_isCanTryFashion = true;
         }
         this.m_tryFashionRoleView = param2;
         m_mcItemGrid = new F_absGrid(0,m_content["fla_mcItemGrid"]);
         m_mcOnceFlag = m_content["fla_onceFlag"];
         m_mcExchanged = m_content["fla_mcExchanged"];
         m_mcOnceFlag.mouseEnabled = false;
         m_mcOnceFlag.mouseChildren = false;
         m_txtPropName = m_content["fla_txtItemName"];
         m_txtMoonCakeNum = m_content["fla_txtMoonCakeNum"];
         m_btnExchage = new F_button(m_content["fla_btnExchange"]);
         m_btnTryUse = m_content["fla_btnTryUse"];
         if(m_content["fla_limitCnt"])
         {
            m_txtLimitCnt = m_content["fla_limitCnt"];
            m_txtLimitCnt.mouseEnabled = false;
         }
         if(m_isCanTryFashion)
         {
            m_btnTryUse.addEventListener("click",onClickTryUse);
         }
         if(m_btnTryUse)
         {
            m_btnTryUse.visible = false;
         }
         m_cookedType = new F_itemType(m_content["fla_mcCoin"],false,true);
         m_btnExchage.enabled = false;
         m_btnExchage.addEventListener("click",onExchange);
      }
      
      protected function onClickTryUse(param1:MouseEvent) : void
      {
         if(m_isCanTryFashion == false)
         {
            throw new Error("没有定义试穿面板");
         }
         m_tryFashionRoleView.addItem(m_exchangeItemData.prop.itemId);
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         m_content.visible = m_visible;
      }
      
      public function get exchangeItemData() : CommonExchangeItemData
      {
         return m_exchangeItemData;
      }
      
      public function set exchangeItemData(param1:CommonExchangeItemData) : void
      {
         m_exchangeItemData = param1;
         if(m_isCanTryFashion && m_exchangeItemData.prop.ItemKind1 == 1 && m_exchangeItemData.prop.ItemKind2 != 16)
         {
            m_btnTryUse.visible = true;
            m_btnTryUse.addEventListener("click",onClickTryUse);
            m_mcItemGrid.addEventListener("click",onClickTryUse);
         }
         else
         {
            if(m_btnTryUse)
            {
               m_btnTryUse.visible = false;
               m_btnTryUse.removeEventListener("click",onClickTryUse);
            }
            m_mcItemGrid.removeEventListener("click",onClickTryUse);
         }
         m_mcOnceFlag.visible = m_exchangeItemData.isOnce;
         if(m_content["fla_limitCnt"])
         {
            if(m_exchangeItemData.isOnce)
            {
               m_txtLimitCnt.text = StringUtil.format("");
               m_txtLimitCnt.visible = false;
            }
            else
            {
               _exchanged = 0;
               if(LanternsCityExchangeControl.getInstance().exchangeInfo[m_exchangeItemData.id])
               {
                  _exchanged = LanternsCityExchangeControl.getInstance().exchangeInfo[m_exchangeItemData.id];
               }
               m_txtLimitCnt.text = StringUtil.format("{0}/{1}",_exchanged,m_exchangeItemData.exchMax);
               m_txtLimitCnt.visible = true;
            }
         }
         if(m_exchangeItemData.prop.ItemKind2 == 16)
         {
            m_exchangeItemData.prop.soulBallSkillArr[1] = getSkillId(m_exchangeItemData.prop.itemId);
            m_exchangeItemData.prop.soulBallLv = 1;
         }
         m_mcItemGrid.addOrUpdateIcon(m_exchangeItemData.prop);
         m_txtPropName.text = m_exchangeItemData.itemName;
         m_txtMoonCakeNum.text = m_exchangeItemData.resNum.toString();
         m_cookedType.setType(m_exchangeItemData.resType);
      }
      
      public function abs_checkExchanged() : Boolean
      {
         return false;
      }
      
      public function updateItem() : void
      {
         if(abs_checkExchanged())
         {
            m_mcExchanged.visible = true;
            m_btnExchage.enabled = false;
         }
         else
         {
            m_mcExchanged.visible = false;
            m_btnExchage.enabled = true;
         }
         if(m_content["fla_limitCnt"])
         {
            if(_exchanged >= m_exchangeItemData.exchMax)
            {
               m_mcExchanged.visible = true;
               m_btnExchage.enabled = false;
            }
         }
         if(abs_checkResEnable())
         {
            m_txtMoonCakeNum.textColor = 16777215;
         }
         else
         {
            m_txtMoonCakeNum.textColor = 16711680;
         }
      }
      
      private function getSkillId(param1:int) : int
      {
         return int((param1 - 9000) * 10000 + 201);
      }
      
      public function abs_checkResEnable() : Boolean
      {
         return false;
      }
      
      public function abs_checkPackEnable() : Boolean
      {
         if(m_exchangeItemData.prop.ItemKind1 == 1 && m_exchangeItemData.prop.ItemKind2 != 16 || m_exchangeItemData.prop.ItemKind1 == 18)
         {
            return true;
         }
         return CommonUtils.checkBagEnoughWithNum(1,0);
      }
      
      protected function checkCanExchange() : Boolean
      {
         return abs_checkPackEnable() && abs_checkResEnable();
      }
      
      protected function onExchange(param1:Event) : void
      {
         if(FashionDataControl.getInstance().checkHasItem(this.m_exchangeItemData.prop.itemId))
         {
            PromptControl.getInstance().autoDestroyText("你已经拥有时装:" + this.m_exchangeItemData.itemName + ",无需兑换");
            return;
         }
         if(checkCanExchange())
         {
            abs_exchange();
         }
         else if(!abs_checkResEnable())
         {
            abs_lackOfRes();
         }
         else if(!abs_checkPackEnable())
         {
            PromptControl.getInstance().autoDestroyText("背包已满，清理背包再来兑换吧");
         }
      }
      
      public function abs_lackOfRes() : void
      {
      }
      
      public function abs_exchange() : void
      {
      }
   }
}

