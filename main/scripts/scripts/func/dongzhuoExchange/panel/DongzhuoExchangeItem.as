package func.dongzhuoExchange.panel
{
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.dongzhuoExchange.DongzhuoExchangeControl;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.protocal.DongzhuoCallback;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class DongzhuoExchangeItem
   {
      
      private static const COST_ITEM_NUM:int = 2;
      
      private var m_content:MovieClip;
      
      private var m_exchangeData:DongzhuoExchangeData;
      
      private var m_gridCostArr:Array;
      
      private var m_txtCostArr:Array;
      
      private var m_btnExchange:F_button;
      
      private var m_gridReward:F_absGrid;
      
      private var m_Limit:F_label;
      
      private var _isOverTime:Boolean = false;
      
      public function DongzhuoExchangeItem(param1:MovieClip, param2:DongzhuoExchangeData)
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
      
      public function setData(param1:DongzhuoExchangeData) : void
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
         m_btnExchange.button.filters = null;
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
            if(m_exchangeData.limit)
            {
               m_Limit.htmlText = "限兑:" + DongzhuoCallback.getExchangeNumber(m_exchangeData.exchangeId) + "/" + m_exchangeData.limit;
            }
            else
            {
               m_Limit.visible = false;
            }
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
            ZhouYuActivityControl.getInstance().openExchangeZhouYuPanel(m_exchangeData);
         }
      }
      
      public function updateStatus() : void
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         if(!m_exchangeData)
         {
            return;
         }
         var _loc3_:Boolean = true;
         if(DongzhuoCallback.getExchangeNumber(m_exchangeData.exchangeId) == m_exchangeData.limit)
         {
            _loc3_ = false;
         }
         if(m_exchangeData.limit == 0)
         {
            _loc3_ = true;
         }
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc5_ = m_exchangeData.costArr[_loc4_];
            if(_loc5_)
            {
               _loc1_ = int(_loc5_[0]);
               _loc2_ = int(_loc5_[1]);
               _loc6_ = DongzhuoExchangeControl.getInstance().getResNum(_loc1_);
               if(_loc6_ < _loc2_)
               {
                  m_txtCostArr[_loc4_].htmlText = "<font color=\'#FF0000\'>" + _loc6_ + "</font>/" + _loc2_;
                  _loc3_ = false;
               }
               else
               {
                  m_txtCostArr[_loc4_].htmlText = "<font color=\'#00FF00\'>" + _loc6_ + "</font>/" + _loc2_;
               }
            }
            _loc4_++;
         }
         m_btnExchange.enabled = _loc3_;
         if(!_loc3_)
         {
            m_btnExchange.button.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

