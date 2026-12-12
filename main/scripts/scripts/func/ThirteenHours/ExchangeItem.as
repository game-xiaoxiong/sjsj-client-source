package func.ThirteenHours
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class ExchangeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_cost:F_absGrid;
      
      private var m_txtCost:F_label;
      
      private var m_txtLimit:F_label;
      
      private var m_btnExchange:SimpleButton;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_needCount:int;
      
      private var m_haveCount:int;
      
      private var m_obj:Object;
      
      private var m_exchangedCount:int;
      
      public function ExchangeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcReward"]);
         m_cost = new F_absGrid(0,m_content["fla_mcCost"]);
         m_txtCost = new F_label(m_content["fla_txtCost"]);
         m_txtLimit = new F_label(m_content["fla_txtLimit"]);
         m_btnExchange = m_content["fla_btnExchange"] as SimpleButton;
         this.m_btnExchange.addEventListener("click",clickExchange);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function clickExchange(param1:MouseEvent) : void
      {
         ThirteenHoursControl.getInstance().openThirteenHoursExchangePanel(m_obj);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc2_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         m_exchangedCount = 0;
         var _loc5_:Array = ThirteenHoursControl.getInstance().m_exchangeList;
         m_obj = param1;
         if(param1)
         {
            _loc6_ = StringUtil.extractStringToArray(param1["Cost"]);
            _loc3_ = GameData.g_propList.getProp(_loc6_[0]);
            m_cost.addOrUpdateIcon(_loc3_);
            _loc2_ = StringUtil.extractStringToArray(param1["RewardList"]);
            _loc4_ = GameData.g_propList.getProp(_loc2_[0]);
            _loc4_.curHeapNum = _loc2_[1];
            m_grid.addOrUpdateIcon(_loc4_);
            _loc7_ = ThirteenHoursControl.getInstance().m_materialArr;
            if(_loc7_.length > 0)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  if(_loc3_.id == _loc7_[_loc8_][0])
                  {
                     m_haveCount = _loc7_[_loc8_][1];
                  }
                  _loc8_++;
               }
            }
            m_needCount = _loc6_[1];
            if(_loc5_ != null)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  if(_loc5_[_loc9_][0] == int(param1["ExchangeId"]))
                  {
                     m_exchangedCount = _loc5_[_loc9_][1];
                  }
                  _loc9_++;
               }
            }
            m_txtLimit.text = "限兑:" + m_exchangedCount + "/" + param1["Limit"];
            if(m_haveCount < m_needCount)
            {
               m_txtCost.htmlText = "<font color=\'#FF0000\'>" + m_haveCount + "</font>/" + m_needCount;
            }
            else
            {
               m_txtCost.htmlText = "<font color=\'#00FF00\'>" + m_haveCount + "</font>/" + m_needCount;
            }
            if(m_exchangedCount >= int(param1["Limit"]))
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
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
   }
}

