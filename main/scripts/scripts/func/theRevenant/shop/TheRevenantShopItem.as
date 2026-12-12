package func.theRevenant.shop
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.theRevenant.TheRevenantControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class TheRevenantShopItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridReward:F_absGrid;
      
      private var m_txtPrice:TextField;
      
      private var m_txtLimit:TextField;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_data:Object;
      
      private var m_exchangeList:Array;
      
      private var m_limit:int;
      
      private var m_event:String;
      
      public function TheRevenantShopItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_txtPrice = m_content["fla_txtPrice"];
         m_txtPrice.mouseEnabled = false;
         m_txtLimit = m_content["fla_txtLimit"];
         m_btnExchange = m_content["fla_btnExchange"];
         m_btnExchange.addEventListener("click",onBuy);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().openExchangeTheRevenantPanel(m_event,m_data,m_limit);
      }
      
      public function update(param1:String, param2:Object, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Vector.<PropBaseData> = undefined;
         m_limit = 0;
         m_event = param1;
         m_exchangeList = TheRevenantControl.getInstance().getEventExchangeList(param1);
         if(m_exchangeList.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < m_exchangeList.length)
            {
               if(m_exchangeList[_loc5_][0] == param3)
               {
                  m_limit = m_exchangeList[_loc5_][1];
               }
               _loc5_++;
            }
         }
         if(param2 != null)
         {
            m_data = param2;
            m_txtLimit.text = "限兑:" + m_limit + "/" + param2["Limit"];
            m_txtPrice.text = param2["Cost"];
            _loc4_ = StringUtil.readRewardVecFromXML(param2["RewardList"]);
            m_gridReward.addOrUpdateIcon(_loc4_[0]);
            if(m_limit >= int(param2["Limit"]))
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
   }
}

