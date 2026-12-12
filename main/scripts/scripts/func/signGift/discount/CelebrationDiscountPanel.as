package func.signGift.discount
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.signGift.SignGiftControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class CelebrationDiscountPanel extends CommonWindow
   {
      
      private var m_discountVec:Vector.<CelebrationDiscountItem>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_txtPrice:TextField;
      
      private var m_txtLimit:TextField;
      
      private var m_mallData:MallData;
      
      private var m_buyCount:int;
      
      private var m_tip:F_itemTip;
      
      public function CelebrationDiscountPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         super.abs_initChildrenName();
         m_discountVec = new Vector.<CelebrationDiscountItem>();
         m_gridVec = new Vector.<F_absGrid>();
         var _loc1_:Array = SignGiftControl.getInstance().g_signGiftArr;
         var _loc2_:Object = _loc1_[6];
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(int(_loc2_["MallId"]));
         while(_loc3_ < 6)
         {
            m_discountVec.push(new CelebrationDiscountItem(m_mainView["fla_mcDiscount" + (_loc3_ + 1)] as MovieClip,_loc3_ + 1));
            if(_loc3_ < 3)
            {
               _loc4_ = GameData.g_propList.getProp(int(String(PropFitData(m_mallData.prop).descString[_loc3_]).split(",")[0]));
               _loc4_.curHeapNum = int(String(PropFitData(m_mallData.prop).descString[_loc3_]).split(",")[1]);
               m_gridVec.push(new F_absGrid(_loc3_,m_mainView["fla_mcGrid" + (_loc3_ + 1)] as MovieClip));
               m_gridVec[_loc3_].addOrUpdateIcon(_loc4_);
            }
            _loc3_++;
         }
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuy);
         m_txtPrice = m_mainView["fla_txtCost"];
         m_txtPrice.text = m_mallData.price;
         m_txtLimit = m_mainView["fla_txtLimit"];
         m_txtLimit.text = "";
         m_txtPrice.mouseEnabled = false;
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>好运铺子折扣规则：</font>\n<font color=\'#00FF00\'>1.</font>每次购买好运礼包都会在礼包对应的折扣范围内随机生成一个折扣，按折扣后的价格支付购买所需元宝。\n<font color=\'#00FF00\'>2.</font>好运礼包仅支持单次购买，每次操作最多只能购买1个礼包。\n<font color=\'#00FF00\'>3.</font>“十四韶华礼包”不参与本次折扣活动，需按原价购买。";
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         if(m_buyCount >= 1)
         {
            PromptControl.getInstance().autoDestroyText("购买次数已达上限");
            return;
         }
         ShopControl.getInstance().openBuyWindow(m_mallData.prop,2,0,m_mallData,true);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         if(!m_mainView)
         {
            return;
         }
         while(_loc2_ < 6)
         {
            m_discountVec[_loc2_].update();
            _loc2_++;
         }
         var _loc1_:Array = ZhouYuActivityControl.getInstance().m_discountList;
         if(_loc1_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_][0] == m_mallData.index)
               {
                  m_buyCount = _loc1_[_loc2_][1];
               }
               _loc2_++;
            }
         }
         if(m_buyCount)
         {
            m_btnBuy.filters = ColorTool.FILTER_GREY_COLOR;
            m_txtPrice.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnBuy.filters = null;
            m_txtPrice.filters = null;
         }
         m_txtLimit.text = m_buyCount + "/1";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SignGiftPanel";
         mainViewClass = "SJ_CelebrationShop_Main";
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
   }
}

