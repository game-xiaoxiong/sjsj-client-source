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
   
   public class RecoveryItem extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtNumVec:Vector.<F_label>;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_gridReward:F_absGrid;
      
      private var m_dataItem:ExchangeConfigDataItem;
      
      private var m_canExchange:Boolean = true;
      
      private var m_cannotExchangeReason:Boolean = true;
      
      private var m_mcIsOnce:F_label;
      
      private var m_haveLimit:String;
      
      private var m_Limit:String;
      
      public function RecoveryItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_gridVec = new Vector.<F_absGrid>();
         m_txtNumVec = new Vector.<F_label>();
         m_mcIsOnce = new F_label(m_content["fla_mcIsOnce"]);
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
            else if(m_cannotExchangeReason)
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
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         var _loc9_:Array = ExchangeConfigData.getInstance().getTypeArr(2);
         var _loc10_:ExchangeConfigDataItem = _loc9_[m_uiIndex - 1] as ExchangeConfigDataItem;
         if(_loc10_)
         {
            m_dataItem = _loc10_;
            _loc6_ = 0;
            while(_loc6_ < 2)
            {
               m_gridVec[_loc6_].visible = false;
               m_txtNumVec[_loc6_].visible = false;
               _loc6_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc10_.costVec.length)
            {
               _loc1_ = _loc10_.costVec[_loc5_].index;
               _loc7_ = GameData.g_propList.getProp(_loc1_);
               m_gridVec[_loc5_].addOrUpdateIcon(_loc7_);
               m_gridVec[_loc5_].visible = true;
               m_txtNumVec[_loc5_].visible = true;
               _loc3_ = _loc2_.getAvatarNum(_loc10_.costVec[_loc5_].index);
               if(_loc3_ == 0)
               {
                  _loc3_ = int(GameData.g_goodsList.getCountByItemId(_loc1_));
               }
               _loc4_ = _loc10_.costVec[_loc5_].num;
               if(_loc3_ >= _loc4_)
               {
                  m_txtNumVec[_loc5_].htmlText = _loc3_ + "/" + _loc4_;
                  m_canExchange = true;
               }
               else
               {
                  m_canExchange = false;
                  m_txtNumVec[_loc5_].htmlText = _loc3_ + "/" + _loc4_;
               }
               _loc5_++;
            }
            _loc8_ = int(_loc2_.checkExchangeTimeEnable1(_loc10_.exchangeId));
            m_haveLimit = _loc2_.m_exchangeNum.toString();
            m_Limit = _loc10_.isOnce.toString();
            if(m_canExchange)
            {
               m_canExchange = _loc10_.isOnce > _loc2_.m_exchangeNum;
               if(!m_canExchange)
               {
                  m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
                  m_cannotExchangeReason = false;
               }
               else
               {
                  m_btnExchange.filters = [];
                  m_cannotExchangeReason = true;
               }
            }
            m_mcIsOnce.htmlText = "限兑:" + m_haveLimit + "/" + m_Limit;
            m_content.visible = true;
            m_gridReward.addOrUpdateIcon(_loc10_.rewardVec[0]);
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

