package func.horoscope
{
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class HoroscopeExchangeItem
   {
      
      private static const COST_ITEM_NUM:int = 2;
      
      private var m_content:MovieClip;
      
      private var m_exchangeData:HoroscopeExchangeData;
      
      private var m_gridCostArr:Array;
      
      private var m_txtCostArr:Array;
      
      private var m_btnExchange:F_button;
      
      private var m_gridReward:F_absGrid;
      
      private var m_Limit:F_label;
      
      private var m_exchangeList:Array;
      
      private var m_itemId:int;
      
      public function HoroscopeExchangeItem(param1:MovieClip, param2:HoroscopeExchangeData)
      {
         super();
         m_content = param1;
         m_exchangeData = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridCostArr = [];
         m_txtCostArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            if(m_content["fla_mcCost" + _loc1_])
            {
               m_gridCostArr.push(new F_absGrid(_loc1_,m_content["fla_mcCost" + _loc1_] as MovieClip));
            }
            if(m_content["fla_txtCost" + _loc1_])
            {
               m_txtCostArr.push(new F_label(m_content["fla_txtCost" + _loc1_] as TextField));
            }
            _loc1_++;
         }
         m_gridReward = new F_absGrid(0,m_content["fla_mcReward"] as MovieClip);
         m_btnExchange = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnExchange.addEventListener("click",onExchange);
         m_Limit = new F_label(m_content["fla_txtLimit"] as TextField);
         this.initData();
      }
      
      public function setShow(param1:Boolean = true) : void
      {
         m_content.visible = param1;
      }
      
      public function setData(param1:HoroscopeExchangeData) : void
      {
         m_exchangeData = param1;
         initData();
      }
      
      private function initData() : void
      {
         var _loc2_:int = 0;
         var _loc4_:F_absGrid = null;
         var _loc5_:F_label = null;
         var _loc3_:Array = null;
         var _loc1_:PackRewardConfigDataItem = null;
         if(m_exchangeData)
         {
            _loc2_ = 0;
            while(_loc2_ < 2)
            {
               _loc4_ = m_gridCostArr[_loc2_];
               _loc5_ = m_txtCostArr[_loc2_];
               _loc3_ = m_exchangeData.costArr[_loc2_];
               if(_loc4_)
               {
                  if(_loc3_)
                  {
                     _loc4_.visible = true;
                     _loc4_.addOrUpdateIcon(GameData.g_propList.getProp(_loc3_[0]));
                  }
                  else
                  {
                     _loc4_.visible = false;
                     _loc5_.htmlText = "";
                  }
               }
               _loc2_++;
            }
            m_Limit.visible = true;
            updateStatus();
            _loc1_ = PackRewardConfigData.getInstance().getItem(m_exchangeData.rewardId);
            if(_loc1_.rawList.length > 0)
            {
               m_gridReward.addOrUpdateIcon(_loc1_.rawList[0]);
            }
            this.m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         if(m_exchangeData)
         {
            if(m_itemId == 30509 && HoroscopeControl.getInstance().m_lotteryCount < 1000)
            {
               PromptControl.getInstance().autoDestroyText("翻牌一千次及以上才可兑换");
               return;
            }
            HoroscopeSend.requestExchange(m_exchangeData.exchangeId);
         }
      }
      
      public function updateStatus() : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         if(!m_exchangeData)
         {
            return;
         }
         var _loc3_:Boolean = true;
         m_exchangeList = HoroscopeControl.getInstance().m_exchangeList;
         if(m_exchangeList.length > 0)
         {
            _loc7_ = int(m_exchangeList[m_exchangeData.exchangeId]);
         }
         if(_loc7_ >= m_exchangeData.limit)
         {
            _loc3_ = false;
         }
         if(m_exchangeData.limit == 0)
         {
            _loc3_ = true;
         }
         m_Limit.htmlText = "限兑：" + _loc7_ + "/" + m_exchangeData.limit;
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc5_ = m_exchangeData.costArr[_loc4_];
            if(_loc5_)
            {
               _loc1_ = int(_loc5_[0]);
               _loc2_ = int(_loc5_[1]);
               m_itemId = _loc1_;
               if(_loc1_ == 30509)
               {
                  _loc6_ = HoroscopeControl.getInstance().m_sandGlassNum;
               }
               else
               {
                  _loc6_ = HoroscopeControl.getInstance().m_eyeNum;
               }
               if(_loc6_ < _loc2_)
               {
                  m_txtCostArr[_loc4_].htmlText = "<font color=\'#FF0000\'>" + _loc6_ + "</font>/" + _loc2_ + "</font>";
                  _loc3_ = false;
               }
               else
               {
                  m_txtCostArr[_loc4_].htmlText = "<font color=\'#00FF00\'>" + _loc6_ + "</font>/" + _loc2_ + "</font>";
               }
            }
            _loc4_++;
         }
         m_btnExchange.enabled = _loc3_;
      }
   }
}

