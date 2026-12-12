package func.catchAGhost.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import func.catchAGhost.data.ExchangeConfigData;
   import func.catchAGhost.data.ExchangeConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class ExchangeItem extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtNumVec:Vector.<F_label>;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_gridReward:F_absGrid;
      
      private var m_dataItem:ExchangeConfigDataItem;
      
      private var m_canExchange:Boolean = true;
      
      private var m_mcIsOnce:F_label;
      
      private var m_haveLimit:String;
      
      private var m_Limit:String;
      
      public function ExchangeItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_gridVec = new Vector.<F_absGrid>();
         m_txtNumVec = new Vector.<F_label>();
         m_mcIsOnce = new F_label(m_content["fla_mcIsOnce"]);
         m_content["fla_mcGot"].visible = false;
         _loc4_ = 1;
         while(_loc4_ <= 2)
         {
            m_gridVec.push(new F_absGrid(_loc4_,m_content["fla_grid" + _loc4_]));
            m_txtNumVec.push(new F_label(m_content["fla_txtNum" + _loc4_]));
            _loc4_++;
         }
         m_btnExchange = m_content["fla_btnExchange"];
         m_btnExchange.addEventListener("click",onExchange);
         m_gridReward = new F_absGrid(0,m_content["fla_gridReward"]);
      }
      
      protected function onExchange(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(m_dataItem)
         {
            if(m_canExchange)
            {
               if(CommonUtils.checkBagEnoughWithId([[m_dataItem.rewardVec[0].itemId,m_dataItem.rewardVec[0].curHeapNum]]))
               {
                  CatchAGhostControl.getInstance().requestExchangeReward(m_dataItem.exchangeId);
                  _loc2_ = m_content.localToGlobal(new Point(m_gridReward.x,m_gridReward.y));
                  CatchAGhostControl.getInstance().funcData.exchangePoint = _loc2_;
               }
            }
            else if(CatchAGhostControl.getInstance().funcData.checkExchangeTimeEnable(m_dataItem.exchangeId))
            {
               PromptControl.getInstance().autoDestroyText("材料数量不够，无法兑换");
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("此奖励仅限兑换" + m_Limit + "次");
            }
         }
         this.update();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         update();
      }
      
      private function update() : void
      {
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         var _loc3_:int = _loc2_.curArea;
         var _loc10_:Array = ExchangeConfigData.getInstance().getAreaArr(1);
         var _loc11_:ExchangeConfigDataItem = _loc10_[m_uiIndex - 1] as ExchangeConfigDataItem;
         if(_loc11_)
         {
            m_dataItem = _loc11_;
            _loc6_ = 0;
            while(_loc6_ < _loc11_.costVec.length)
            {
               _loc1_ = _loc11_.costVec[_loc6_].index;
               _loc8_ = GameData.g_propList.getProp(_loc1_);
               m_gridVec[_loc6_].addOrUpdateIcon(_loc8_);
               m_gridVec[_loc6_].visible = true;
               m_txtNumVec[_loc6_].visible = true;
               _loc4_ = _loc2_.getAvatarNum(_loc11_.costVec[_loc6_].index);
               if(_loc4_ == 0)
               {
                  _loc4_ = int(GameData.g_goodsList.getCountByItemId(_loc1_));
               }
               _loc5_ = _loc11_.costVec[_loc6_].num;
               if(_loc4_ >= _loc5_ && _loc2_.checkExchangeTimeEnable(_loc11_.exchangeId))
               {
                  m_txtNumVec[_loc6_].htmlText = "<font color=\'#00ff00\'>" + _loc4_ + "/" + _loc5_ + "</font>";
               }
               else
               {
                  m_canExchange = false;
                  m_txtNumVec[_loc6_].htmlText = "<font color=\'#ffffff\'>" + _loc4_ + "/" + _loc5_ + "</font>";
               }
               _loc6_++;
            }
            _loc7_ = int(_loc11_.costVec.length);
            while(_loc7_ < 2)
            {
               m_gridVec[_loc6_].visible = false;
               m_txtNumVec[_loc6_].visible = false;
               _loc7_++;
            }
            _loc9_ = int(_loc2_.checkExchangeTimeEnable1(_loc11_.exchangeId));
            m_haveLimit = _loc2_.m_exchangeNum.toString();
            m_Limit = _loc11_.isOnce.toString();
            if(_loc11_.isOnce > _loc2_.m_exchangeNum)
            {
               m_canExchange = true;
            }
            else
            {
               m_canExchange = false;
            }
            m_mcIsOnce.htmlText = "限兑:" + m_haveLimit + "/" + m_Limit;
            if(!m_canExchange)
            {
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_btnExchange.filters = [];
            }
            m_content.visible = true;
            m_gridReward.addOrUpdateIcon(_loc11_.rewardVec[0]);
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

