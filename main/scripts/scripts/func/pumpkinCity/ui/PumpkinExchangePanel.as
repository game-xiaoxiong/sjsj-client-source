package func.pumpkinCity.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.autumnActivity2013.data.ExchangeConfigData;
   import func.autumnActivity2013.data.ExchangeConfigDataItem;
   import func.autumnActivity2013.data.ExchangeItemData;
   import func.autumnActivity2013.ui.ExchangeItemUI;
   import func.pumpkinCity.PumpkinCityModule;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class PumpkinExchangePanel extends F_window
   {
      
      private const ITEM_NUM:int = 8;
      
      private var m_txtCoinNum:F_label;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 0;
      
      private var m_maxPage:int;
      
      private var m_mcRes:F_itemType;
      
      private var m_exchangeDaqiaoItem:ExchangeItemUI;
      
      private var m_btnVote:F_button;
      
      private var m_exchangeItemVec:Vector.<ExchangeItemUI> = new Vector.<ExchangeItemUI>();
      
      private var m_gpRewardIndex:int;
      
      public function PumpkinExchangePanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["PumpkinExchange"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Pumpking_Exchange_Mc") as MovieClip;
         m_mainView.x = 88;
         m_mainView.y = 48;
         m_btnNextPage = m_mainView["fla_btnNextPage"];
         m_txtCoinNum = new F_label(m_mainView["fla_txtCoin"] as TextField);
         m_btnPrePage = m_mainView["fla_btnPrePage"];
         m_txtPageNum = m_mainView["fla_txtPageNum"];
         m_mcRes = new F_itemType(m_mainView["fla_mcRes"],false);
         m_mcRes.setType(30183);
         m_btnVote = new F_button(m_mainView["fla_btnVote"] as SimpleButton);
         m_btnVote.visible = false;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_exchangeItemVec.push(new ExchangeItemUI(m_mainView["fla_mcExchangeItem" + _loc1_]));
            _loc1_++;
         }
         m_maxPage = Math.ceil(ExchangeConfigData.getInstance().m_itemCount / 8);
         this.addInit();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.addInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeInit();
      }
      
      private function addInit() : void
      {
         this.updatePanel();
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onLastPage);
      }
      
      private function removeInit() : void
      {
         m_btnNextPage.removeEventListener("click",onNextPage);
         m_btnPrePage.removeEventListener("click",onLastPage);
      }
      
      private function onVote(param1:MouseEvent) : void
      {
      }
      
      public function updatePanel() : void
      {
         m_txtCoinNum.text = PumpkinCityModule.getInstance().coinNum.toString();
         updateExchangeItemList(m_curPage);
      }
      
      private function updateExchangeItemList(param1:int) : void
      {
         var _loc3_:ExchangeItemData = null;
         var _loc7_:ExchangeConfigDataItem = null;
         var _loc5_:int = 0;
         var _loc6_:ExchangeItemUI = null;
         var _loc8_:int = param1 * 8 + 1;
         var _loc2_:int = (param1 + 1) * 8;
         var _loc9_:Array = PumpkinCityModule.getInstance().exchangeStatusArray;
         var _loc4_:Array = ExchangeConfigData.getInstance().exchangeList;
         _loc7_ = _loc4_[0];
         _loc3_ = new ExchangeItemData();
         _loc3_.exchangeId = _loc7_.exchangeId;
         _loc3_.isOnce = _loc7_.isOnce;
         _loc3_.limitCnt = _loc7_.limitCnt;
         _loc3_.moonCakeNum = _loc7_.moonCakeNum;
         if(_loc7_.rewardPropVec.length > 0)
         {
            _loc3_.prop = _loc7_.rewardPropVec[0];
         }
         if(_loc3_.isOnce)
         {
            _loc3_.isExchanged = _loc9_[_loc3_.exchangeId] >= 1;
         }
         _loc5_ = _loc8_;
         while(_loc5_ <= _loc2_)
         {
            _loc6_ = m_exchangeItemVec[_loc5_ - _loc8_];
            _loc7_ = _loc4_[_loc5_ - 1];
            if(_loc7_)
            {
               _loc3_ = new ExchangeItemData();
               _loc3_.exchangeId = _loc7_.exchangeId;
               _loc3_.isOnce = _loc7_.isOnce;
               _loc3_.limitCnt = _loc7_.limitCnt;
               _loc3_.moonCakeNum = _loc7_.moonCakeNum;
               if(_loc7_.rewardPropVec.length > 0)
               {
                  _loc3_.prop = _loc7_.rewardPropVec[0];
               }
               if(_loc3_.isOnce == true)
               {
                  _loc3_.isExchanged = _loc9_[_loc3_.exchangeId] >= 1;
               }
               _loc6_.exchangeItemData = _loc3_;
            }
            else
            {
               _loc6_.exchangeItemData = null;
            }
            _loc5_++;
         }
         updatePageNum();
      }
      
      private function initTaskMc() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_exchangeItemVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function updatePageNum() : void
      {
         m_txtPageNum.text = (m_curPage + 1).toString() + "/" + m_maxPage.toString();
      }
      
      protected function onNextPage(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage < 0)
         {
            m_curPage = m_maxPage - 1;
         }
         if(m_curPage >= m_maxPage)
         {
            m_curPage = 0;
         }
         updateExchangeItemList(m_curPage);
      }
      
      protected function onLastPage(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 0)
         {
            m_curPage = m_maxPage - 1;
         }
         if(m_curPage >= m_maxPage)
         {
            m_curPage = 0;
         }
         updateExchangeItemList(m_curPage);
      }
   }
}

