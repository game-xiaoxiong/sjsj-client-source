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
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class CelebrationDiscountItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:TextField;
      
      private var m_txtPrice:TextField;
      
      private var m_txtLimit:TextField;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnFree:SimpleButton;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_rewardMallList:Array = [];
      
      private var itemId:int;
      
      private var m_isLimit:int;
      
      private var m_limitCount:int;
      
      private var m_buyCount:int;
      
      private var m_mallData:MallData;
      
      private var m_mcDiscount:MovieClip;
      
      public function CelebrationDiscountItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtName = m_content["fla_txtName"] as TextField;
         m_txtPrice = m_content["fla_txtPrice"] as TextField;
         m_txtPrice.mouseEnabled = false;
         m_txtLimit = m_content["fla_txtLimit"] as TextField;
         m_btnBuy = m_content["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuy);
         m_btnFree = m_content["fla_btnFree"];
         m_btnFree.visible = false;
         m_btnFree.mouseEnabled = true;
         m_btnFree.addEventListener("click",onBuyFree);
         m_grid1 = new F_absGrid(0,m_content["fla_mcGrid1"] as MovieClip);
         m_grid2 = new F_absGrid(0,m_content["fla_mcGrid2"] as MovieClip);
         m_grid2.visible = false;
         m_mcDiscount = m_content["fla_mcDiscount"];
         m_mcDiscount.gotoAndStop(1);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         if(m_buyCount >= m_limitCount && m_isLimit)
         {
            PromptControl.getInstance().autoDestroyText("购买次数已达上限");
            return;
         }
         SignGiftControl.getInstance().openCelebrationAlertPanel(m_mallData,m_index);
      }
      
      private function onBuyFree(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         if(m_buyCount >= m_limitCount && m_isLimit)
         {
            PromptControl.getInstance().autoDestroyText("购买次数已达上限");
            return;
         }
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(m_rewardMallList[0]);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
      }
      
      public function update() : void
      {
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         var _loc3_:MallData = null;
         var _loc6_:int = 0;
         var _loc9_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc2_:Array = SignGiftControl.getInstance().g_signGiftArr;
         m_rewardMallList = [];
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc8_ = _loc2_[_loc7_];
            m_rewardMallList.push(int(_loc8_["MallId"]));
            _loc7_++;
         }
         var _loc1_:Object = _loc2_[m_index - 1];
         m_mcDiscount.gotoAndStop(int(_loc1_["Tag"]));
         _loc3_ = MallDataControl.getInstance().getMallDataByIndex(m_rewardMallList[m_index - 1]);
         m_mallData = _loc3_;
         m_txtName.text = _loc3_.prop.name;
         m_buyCount = 0;
         var _loc4_:Array = ZhouYuActivityControl.getInstance().m_discountList;
         if(_loc4_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               if(_loc4_[_loc6_][0] == m_rewardMallList[m_index - 1])
               {
                  m_buyCount = _loc4_[_loc6_][1];
               }
               _loc6_++;
            }
         }
         if(_loc3_ != null)
         {
            _loc9_ = _loc3_.specialParam;
            m_isLimit = _loc9_[2];
            m_limitCount = _loc9_[3];
            m_txtLimit.visible = m_isLimit;
            m_txtLimit.text = m_buyCount + "/" + m_limitCount;
            m_txtPrice.text = _loc3_.price;
            _loc5_ = GameData.g_propList.getProp(int(String(PropFitData(_loc3_.prop).descString[0]).split(",")[0]));
            _loc5_.curHeapNum = int(String(PropFitData(_loc3_.prop).descString[0]).split(",")[1]);
            m_grid1.addOrUpdateIcon(_loc5_);
         }
         if(m_buyCount >= m_limitCount && m_isLimit)
         {
            m_btnBuy.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnFree.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnBuy.filters = null;
            m_btnFree.filters = null;
         }
      }
   }
}

