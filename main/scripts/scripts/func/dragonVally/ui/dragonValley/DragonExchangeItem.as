package func.dragonVally.ui.dragonValley
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dragonVally.DragonVallyModule;
   import net.protocol.activity.laborday.LabordaySend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class DragonExchangeItem
   {
      
      private var m_gridCost:F_absGrid;
      
      private var m_txtCost:F_label;
      
      private var m_btnExchange:F_button;
      
      private var m_txtLimit:F_label;
      
      private var m_gridRewardArr:Array;
      
      private var m_content:MovieClip;
      
      private var m_exchangeId:int;
      
      private var m_index:int;
      
      private var msg:String;
      
      public var tipNum:int;
      
      private var m_costArr:Array;
      
      private var m_reward:Array;
      
      private var m_nowNum:int;
      
      private var m_rewardArr:Array;
      
      private var m_limit:int;
      
      private var m_limitAll:int;
      
      public function DragonExchangeItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridCost = new F_absGrid(0,m_content["fla_mcCost"] as MovieClip);
         m_txtCost = new F_label(m_content["fla_txtCost"] as TextField);
         m_gridRewardArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_content["fla_mcReward" + _loc1_] as MovieClip));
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
            DragonVallyModule.getInstance().openExchangePanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll);
         }
         else
         {
            LabordaySend.requestManWangExchangeReward(m_exchangeId,1);
         }
      }
      
      private function onOk() : void
      {
         if(m_limitAll > 1)
         {
            DragonVallyModule.getInstance().openExchangePanel(m_exchangeId,m_nowNum,m_costArr,m_rewardArr,m_limit,m_limitAll);
         }
         else
         {
            LabordaySend.requestManWangExchangeReward(m_exchangeId,1);
         }
      }
      
      public function update(param1:Object, param2:int, param3:int, param4:Array, param5:Array, param6:int = 0) : void
      {
         var _loc9_:int = 0;
         var _loc12_:F_absGrid = null;
         var _loc11_:Array = null;
         var _loc10_:Array = null;
         var _loc7_:PropBaseData = null;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_index = param2;
         m_content.visible = true;
         msg = "你确定兑换";
         m_exchangeId = int(param1["ExchangeId"]);
         m_gridCost.addOrUpdateIconByPropId(param4[0]);
         m_costArr = StringUtil.extractStringToNumberInArray(param1["Cost"]);
         m_reward = param5;
         m_nowNum = param6;
         if(m_nowNum < param4[1])
         {
            m_txtCost.htmlText = "(<font color=\'#6666FF\'>" + m_nowNum + "</font>/" + param4[1] + ")";
            m_btnExchange.enabled = false;
         }
         else
         {
            m_txtCost.htmlText = "(<font color=\'#00ff00\'>" + m_nowNum + "</font>/" + param4[1] + ")";
            m_btnExchange.enabled = true;
         }
         _loc9_ = 0;
         while(_loc9_ < 2)
         {
            _loc12_ = m_gridRewardArr[_loc9_];
            m_rewardArr = _loc11_ = StringUtil.extractStringToNumberInArray(param1["RewardList"]);
            _loc10_ = _loc11_[_loc9_];
            if(_loc10_)
            {
               _loc12_.visible = true;
               _loc7_ = GameData.g_propList.getProp(_loc10_[0]);
               _loc7_.curHeapNum = _loc10_[1];
               msg += _loc7_.name;
               if(_loc11_.length == 2 && _loc9_ == 0)
               {
                  msg += "和";
               }
               if(_loc10_.length > 2)
               {
                  if(_loc10_[2] == 1)
                  {
                     _loc7_.quality = 4;
                  }
                  else
                  {
                     _loc7_.quality = 3;
                  }
               }
               if(_loc7_.ItemKind2 == 211)
               {
                  _loc7_.quality = 5;
               }
               _loc12_.addOrUpdateIcon(_loc7_);
            }
            else
            {
               _loc12_.visible = false;
            }
            _loc9_++;
         }
         msg += "吗？";
         var _loc8_:int = int(param1["Limit"]);
         m_limit = param3;
         m_limitAll = _loc8_;
         if(_loc8_)
         {
            if(m_limit == _loc8_)
            {
               m_btnExchange.enabled = false;
            }
            m_txtLimit.htmlText = "限购：" + m_limit + "/" + _loc8_;
            m_txtLimit.visible = true;
         }
         else
         {
            m_txtLimit.visible = false;
         }
      }
   }
}

