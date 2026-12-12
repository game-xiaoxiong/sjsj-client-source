package newFunc.signalCharge
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class SignalChargeItem
   {
      
      private static var ITEM_COUNT:int = 4;
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_btnExchange:F_button;
      
      private var m_txtLimit:TextField;
      
      private var m_mcPrice:MovieClip;
      
      private var m_gridRewardArr:Array;
      
      private var m_reward:Object;
      
      private var m_limit:int;
      
      private var m_godNum:int;
      
      private var m_rewardList:Array;
      
      public function SignalChargeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridRewardArr = [];
         _loc1_ = 0;
         while(_loc1_ < ITEM_COUNT)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_content["fla_grid" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnExchange.addEventListener("click",onExchange);
         m_btnExchange.addGrey(true);
         m_txtLimit = m_content["fla_txtLimit"];
         m_mcPrice = m_content["fla_mcPrice"];
         m_mcPrice.gotoAndStop(m_index);
         this.updateView();
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         signalChargeSend.requestExchangeReward(m_index);
      }
      
      private function updateView() : void
      {
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         m_reward = signalChargeControl.getInstance().getRewardCFG(m_index);
         if(m_reward != null)
         {
            _loc3_ = CommonUtils.readRewardArrFromXML(m_reward["Reward"]);
            m_limit = m_reward["RewardNum"];
            m_godNum = m_reward["YuanBao"];
            _loc1_ = 0;
            while(_loc1_ < ITEM_COUNT)
            {
               _loc2_ = _loc3_[_loc1_];
               if(_loc2_ != null)
               {
                  m_gridRewardArr[_loc1_].addOrUpdateIcon(_loc2_);
                  m_gridRewardArr[_loc1_].visible = true;
               }
               else
               {
                  m_gridRewardArr[_loc1_].visible = false;
               }
               _loc1_++;
            }
            m_txtLimit.htmlText = "<font>限兑：0/" + m_limit + "</font>";
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         m_rewardList = signalChargeControl.getInstance().m_rewardArr;
         if(m_rewardList.length != 0)
         {
            _loc1_ = 0;
            while(_loc1_ < m_rewardList.length)
            {
               if(m_godNum == m_rewardList[_loc1_][0])
               {
                  m_txtLimit.htmlText = "<font>限兑：" + m_rewardList[_loc1_][2] + "/" + m_limit + "</font>";
                  m_btnExchange.visible = m_rewardList[_loc1_][2] < m_limit;
                  m_btnExchange.addGrey(m_rewardList[_loc1_][1] <= 0);
               }
               _loc1_++;
            }
         }
      }
   }
}

