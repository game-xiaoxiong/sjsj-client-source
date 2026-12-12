package func.ThirteenHours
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
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class DiscountItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcDiscount:MovieClip;
      
      private var m_txtPrice:F_label;
      
      private var m_txtLimit:F_label;
      
      private var m_btnBuy:F_button;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_rewardMallList:Array;
      
      private var itemId:int;
      
      private var m_isLimit:int;
      
      private var m_limitCount:int;
      
      private var m_buyCount:int;
      
      private var desc:String = "限购:";
      
      public function DiscountItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcDiscount = m_content["fla_mcDiscount"];
         m_mcDiscount.gotoAndStop(m_index);
         m_txtPrice = new F_label(m_content["fla_txtPrice"] as TextField);
         m_txtLimit = new F_label(m_content["fla_txtLimit"] as TextField);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_btnBuy.addEventListener("click",onBuy);
         m_grid1 = new F_absGrid(0,m_content["fla_mcGrid1"] as MovieClip);
         m_grid2 = new F_absGrid(0,m_content["fla_mcGrid2"] as MovieClip);
         if(m_index == 2)
         {
            desc = "每周限购:";
         }
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         if(m_buyCount >= m_limitCount && m_isLimit)
         {
            PromptControl.getInstance().autoDestroyText("购买次数已达上限");
            return;
         }
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(m_rewardMallList[m_index - 1]);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
      }
      
      public function setEvent(param1:*) : void
      {
         var _loc2_:Object = TopButtonControl.getInstance().getActitiyDataByEvent(param1);
         m_rewardMallList = String(_loc2_["Param4"]).split(",");
      }
      
      public function update() : void
      {
         var _loc1_:MallData = null;
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc5_:PropBaseData = null;
         _loc1_ = MallDataControl.getInstance().getMallDataByIndex(m_rewardMallList[m_index - 1]);
         m_buyCount = 0;
         var _loc2_:Array = ZhouYuActivityControl.getInstance().m_discountList;
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_][0] == m_rewardMallList[m_index - 1])
               {
                  m_buyCount = _loc2_[_loc4_][1];
               }
               _loc4_++;
            }
         }
         if(_loc1_ != null)
         {
            _loc6_ = _loc1_.specialParam;
            m_isLimit = _loc6_[2];
            m_limitCount = _loc6_[3];
            m_txtLimit.visible = m_isLimit;
            m_txtLimit.text = this.desc + m_buyCount + "/" + m_limitCount;
            m_txtPrice.text = _loc1_.price;
            _loc3_ = GameData.g_propList.getProp(int(String(PropFitData(_loc1_.prop).descString[0]).split(",")[0]));
            _loc3_.curHeapNum = int(String(PropFitData(_loc1_.prop).descString[0]).split(",")[1]);
            m_grid1.addOrUpdateIcon(_loc3_);
            _loc5_ = GameData.g_propList.getProp(int(String(PropFitData(_loc1_.prop).descString[1]).split(",")[0]));
            _loc5_.curHeapNum = int(String(PropFitData(_loc1_.prop).descString[1]).split(",")[1]);
            m_grid2.addOrUpdateIcon(_loc5_);
         }
         if(m_buyCount >= m_limitCount && m_isLimit)
         {
            m_btnBuy.button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnBuy.button.filters = null;
         }
      }
   }
}

