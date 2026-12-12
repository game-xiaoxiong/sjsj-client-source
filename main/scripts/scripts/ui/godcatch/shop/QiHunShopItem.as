package ui.godcatch.shop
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
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class QiHunShopItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridReward:F_absGrid;
      
      private var m_txtName:TextField;
      
      private var m_txtPrice:TextField;
      
      private var m_txtLimit:TextField;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_quality:MovieClip;
      
      private var m_data:MallData;
      
      private var m_exchangeList:Array;
      
      private var m_isLimit:int;
      
      private var m_buyCount:int;
      
      private var m_limitCount:int;
      
      public function QiHunShopItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_gridReward = new F_absGrid(0,m_content["fla_mcGrid"] as MovieClip);
         m_txtName = m_content["fla_txtName"];
         m_txtPrice = m_content["fla_txtPrice"];
         m_txtPrice.mouseEnabled = false;
         m_txtLimit = m_content["fla_txtLimit"];
         m_btnExchange = m_content["fla_btnBuy"];
         m_btnExchange.addEventListener("click",onBuy);
         m_quality = m_content["fla_mcQuality"];
         m_quality.gotoAndStop(1);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         if(m_buyCount >= m_limitCount && m_isLimit)
         {
            PromptControl.getInstance().autoDestroyText("购买次数已达上限");
            return;
         }
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(m_data.prop.id);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
      }
      
      public function update(param1:MallData, param2:int) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc8_:int = 0;
         m_data = param1;
         if(m_data != null)
         {
            _loc3_ = ZhouYuActivityControl.getInstance().m_discountList;
            m_buyCount = 0;
            if(_loc3_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  if(_loc3_[_loc4_][0] == m_data.index)
                  {
                     m_buyCount = _loc3_[_loc4_][1];
                  }
                  _loc4_++;
               }
            }
            _loc7_ = m_data.specialParam;
            _loc5_ = (m_data.prop as PropFitData).descString[0].split(",");
            _loc6_ = GameData.g_propList.getProp(_loc5_[0]);
            _loc6_.curHeapNum = _loc5_[1];
            _loc8_ = int(m_data.prop ? int(m_data.prop.actId / 100) : 0);
            m_txtName.text = m_data.prop.name;
            m_txtPrice.text = m_data.price;
            m_isLimit = 1;
            m_limitCount = _loc7_[1];
            m_txtLimit.text = "限兑:" + m_buyCount + "/" + m_limitCount;
            if(_loc8_ == 100105)
            {
               m_quality.gotoAndStop(1);
            }
            else if(_loc8_ == 100104)
            {
               m_quality.gotoAndStop(2);
            }
            else
            {
               m_quality.gotoAndStop(1);
            }
            m_gridReward.addOrUpdateIcon(_loc6_);
            if(m_buyCount >= m_limitCount)
            {
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_btnExchange.filters = null;
            }
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      public function render(param1:int) : void
      {
         if(m_gridReward)
         {
            m_gridReward.render(param1);
         }
      }
   }
}

