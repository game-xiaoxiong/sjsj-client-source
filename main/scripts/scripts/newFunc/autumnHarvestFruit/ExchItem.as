package newFunc.autumnHarvestFruit
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class ExchItem
   {
      
      private var m_gridCost:F_absGrid;
      
      private var m_txtCost:F_label;
      
      private var m_btnExchange:F_button;
      
      private var m_txtLimit:F_label;
      
      private var m_gridRewardArr:Vector.<F_absGrid>;
      
      private var m_gridCostArr:Vector.<F_absGrid>;
      
      private var m_txtCostArr:Vector.<F_label>;
      
      private var m_content:MovieClip;
      
      private var m_exchangeId:int;
      
      private var m_index:int;
      
      private var msg:String;
      
      public var tipNum:int;
      
      private var m_nowNum:int;
      
      private var m_costArr:Array;
      
      private var m_rewardArr:Array;
      
      private var m_limit:int;
      
      private var m_limitAll:int;
      
      public function ExchItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridRewardArr = new Vector.<F_absGrid>();
         m_gridCostArr = new Vector.<F_absGrid>();
         m_txtCostArr = new Vector.<F_label>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_content["fla_mcReward" + _loc1_] as MovieClip));
            m_gridCostArr.push(new F_absGrid(_loc1_,m_content["fla_mcCost" + _loc1_] as MovieClip));
            m_txtCostArr.push(new F_label(m_content["fla_txtCost" + _loc1_] as TextField));
            _loc1_++;
         }
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnExchange.addEventListener("click",onExchange);
         m_txtLimit = new F_label(m_content["fla_txtLimit"] as TextField);
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_index == 1)
         {
            _loc2_ = new PromptMsgCanCallBack(msg,"提示",2,onOk);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else if(m_limitAll > 1)
         {
            AutumnHarvestFruitControl.getInstance().openFruitExchangeItemPanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll);
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADD_EXCHANGENUM",1));
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_EXCHANGE",m_exchangeId));
         }
      }
      
      private function onOk() : void
      {
         if(m_limitAll > 1)
         {
            AutumnHarvestFruitControl.getInstance().openFruitExchangeItemPanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll);
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADD_EXCHANGENUM",1));
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_EXCHANGE",m_exchangeId));
         }
      }
      
      public function update(param1:Object, param2:int, param3:int, param4:Array, param5:Array) : void
      {
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc12_:Array = null;
         var _loc6_:PropBaseData = null;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         var _loc10_:Boolean = true;
         m_index = param2;
         m_content.visible = true;
         msg = "你确定兑换";
         m_exchangeId = int(param1["ExchangeId"]);
         var _loc11_:Array;
         m_costArr = _loc11_ = StringUtil.extractStringToNumberInArray(param1["Cost"]);
         var _loc13_:Array;
         m_rewardArr = _loc13_ = StringUtil.extractStringToNumberInArray(param1["RewardList"]);
         _loc7_ = 0;
         while(_loc7_ < 2)
         {
            _loc8_ = _loc11_[_loc7_];
            if(_loc8_)
            {
               m_gridCostArr[_loc7_].visible = true;
               m_gridCostArr[_loc7_].addOrUpdateIconByPropId(_loc8_[0]);
               m_txtCostArr[_loc7_].visible = true;
               if(param5[_loc7_] < _loc8_[1])
               {
                  m_txtCostArr[_loc7_].htmlText = "(<font color=\'#FF0000\'>" + param5[_loc7_] + "</font>/" + _loc8_[1] + ")";
                  _loc10_ = false;
               }
               else
               {
                  m_txtCostArr[_loc7_].htmlText = "(<font color=\'#00FF00\'>" + param5[_loc7_] + "</font>/" + _loc8_[1] + ")";
               }
               m_nowNum = param5[_loc7_];
            }
            else
            {
               m_gridCostArr[_loc7_].visible = false;
               m_txtCostArr[_loc7_].visible = false;
            }
            _loc12_ = _loc13_[_loc7_];
            if(_loc12_)
            {
               m_gridRewardArr[_loc7_].visible = true;
               _loc6_ = GameData.g_propList.getProp(_loc12_[0]);
               _loc6_.curHeapNum = _loc12_[1];
               msg += _loc6_.name;
               if(_loc13_.length == 2 && _loc7_ == 0)
               {
                  msg += "和";
               }
               if(_loc12_.length > 2)
               {
                  if(_loc12_[2] == 1)
                  {
                     _loc6_.quality = 4;
                  }
                  else
                  {
                     _loc6_.quality = 3;
                  }
               }
               m_gridRewardArr[_loc7_].addOrUpdateIcon(_loc6_);
            }
            else
            {
               m_gridRewardArr[_loc7_].visible = false;
            }
            _loc7_++;
         }
         msg += "吗？";
         var _loc9_:int = int(param1["Limit"]);
         m_limit = param3;
         m_limitAll = _loc9_;
         if(_loc9_)
         {
            if(m_limit == _loc9_)
            {
               _loc10_ = false;
            }
            m_txtLimit.htmlText = "限购：" + m_limit + "/" + _loc9_;
            m_txtLimit.visible = true;
         }
         else
         {
            m_txtLimit.visible = false;
         }
         m_btnExchange.enabled = _loc10_;
      }
   }
}

