package newFunc.weekActivityLimit
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class LimitBuyItem extends CommonSubUI
   {
      
      private var m_uiIndex:int;
      
      private var m_reawardType:int;
      
      private var m_gridReward:F_absGrid;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_mcCostType:MovieClip;
      
      private var m_mcLeftCount:MovieClip;
      
      private var m_leftCounts:TextField;
      
      private var m_limitNums:TextField;
      
      private var m_price:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_mallIndex:int;
      
      private var m_limitCount:int;
      
      private var m_hadBuyCount:int;
      
      private var m_leftCount:int;
      
      public function LimitBuyItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int, param4:int)
      {
         super(param1,param2,param3);
         m_uiIndex = param3;
         m_reawardType = param4;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      private function initName() : void
      {
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_mcCostType = m_content["fla_mcCostType"];
         m_mcCostType.gotoAndStop(1);
         m_mcCostType.enabled = false;
         m_mcCostType.mouseEnabled = false;
         m_mcLeftCount = m_content["fla_mcLeftCount"];
         m_leftCounts = m_content["fla_mcLeftCount"]["fla_txtLeftCount"];
         m_leftCounts.text = "0";
         m_limitNums = m_content["fla_txtLimit"];
         m_limitNums.text = "限购:00/00";
         m_price = new F_label(m_content["fla_txtPrice"]);
         m_price.text = "0";
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGet.addEventListener("click",onClick);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_mallIndex == 0)
         {
            WeekActivityLimitSend.requestAllData();
         }
         else
         {
            if(m_reawardType == 1)
            {
               if(m_leftCount <= 0)
               {
                  PromptControl.getInstance().autoDestroyText("礼包卖完了");
                  return;
               }
               WeekActivityLimitSend.requestBuyLimit(m_uiIndex,m_mallIndex,-1);
            }
            if(m_reawardType == 0)
            {
               if(m_limitCount - m_hadBuyCount <= 0)
               {
                  PromptControl.getInstance().autoDestroyText("礼包卖完了");
                  return;
               }
               WeekActivityLimitControl.getInstance().openExchangePanel(m_mallIndex,m_uiIndex,m_limitCount,m_hadBuyCount);
            }
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = [];
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc12_:int = 0;
         var _loc17_:int = 0;
         var _loc4_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Array = null;
         var _loc14_:Array = null;
         var _loc11_:Object = null;
         var _loc9_:int = 0;
         var _loc15_:Array = null;
         var _loc16_:Array = null;
         _loc11_ = null;
         var _loc3_:MallData = null;
         var _loc10_:PropBaseData = null;
         if(!m_content)
         {
            return;
         }
         var _loc2_:Array = WeekActivityLimitControl.getInstance().m_selfLimitArr;
         if(m_reawardType == 0)
         {
            m_content.visible = _loc2_.length != 0;
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc7_ = _loc2_[_loc8_][0];
               if(_loc7_[0] == m_uiIndex)
               {
                  _loc5_ = int(_loc7_[1]);
                  _loc14_ = WeekActivityLimitControl.getInstance().getLimitNumsByItemId(_loc5_);
                  _loc11_ = _loc14_[0];
                  _loc4_ = int(_loc11_["MaxCount"]);
                  _loc12_ = int(_loc11_["IsServerLimit"]);
                  if(_loc12_ == m_reawardType)
                  {
                     _loc17_ = int(_loc7_[3]);
                  }
               }
               _loc8_++;
            }
            m_btnGet.addGrey(_loc4_ - _loc17_ <= 0);
         }
         var _loc6_:Array = WeekActivityLimitControl.getInstance().m_allLimitArr;
         if(m_reawardType == 1)
         {
            m_content.visible = _loc6_.length != 0;
            _loc9_ = 0;
            while(_loc9_ < _loc6_.length)
            {
               _loc15_ = _loc6_[_loc9_][0];
               if(_loc15_[0] == m_uiIndex)
               {
                  _loc5_ = int(_loc15_[1]);
                  _loc16_ = WeekActivityLimitControl.getInstance().getLimitNumsByItemId(_loc5_);
                  _loc11_ = _loc16_[0];
                  _loc4_ = int(_loc11_["MaxCount"]);
                  _loc12_ = int(_loc11_["IsServerLimit"]);
                  if(_loc12_ == m_reawardType)
                  {
                     _loc1_ = int(_loc15_[2]);
                     _loc17_ = int(_loc15_[3]);
                  }
               }
               _loc9_++;
            }
            m_btnGet.addGrey(_loc4_ - _loc17_ <= 0 || _loc1_ <= 0);
         }
         if(_loc12_ == m_reawardType)
         {
            _loc3_ = MallDataControl.getInstance().getMallDataByIndex(_loc5_);
            _loc10_ = _loc3_.prop;
            m_gridReward.addOrUpdateIcon(_loc10_);
            if(_loc4_ - _loc17_ <= 0)
            {
               m_price.htmlText = "<font color=\'#666666\'>" + _loc3_.price + "</font>";
            }
            else
            {
               m_price.htmlText = _loc3_.price;
            }
            if(_loc3_.sellState == 3)
            {
               m_mcCostType.gotoAndStop(1);
            }
            if(_loc3_.sellState == 10)
            {
               m_mcCostType.gotoAndStop(2);
            }
            m_mcLeftCount.visible = m_reawardType == 1;
            m_leftCounts.text = _loc1_;
            m_limitNums.text = "限购:" + _loc17_ + "/" + _loc4_;
            m_mallIndex = _loc5_;
            m_limitCount = _loc4_;
            m_hadBuyCount = _loc17_;
            m_leftCount = _loc1_;
         }
      }
   }
}

