package func.lanternsFestival.ui
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.lantern.FestiveLanternControl;
   import func.lanternsFestival.data.LanternsExchangeConfigData;
   import func.lanternsFestival.data.LanternsExchangeConfigDataItem;
   import ui.commonComponent.CommonWindow;
   import uiComponent.movieClip.F_itemType;
   
   public class LanternsExchangePanel extends CommonWindow
   {
      
      private var m_txtCoinNum:TextField;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 0;
      
      private var m_exchangeItemVec:Vector.<LanternsExchangeItem> = new Vector.<LanternsExchangeItem>();
      
      private var m_maxPage:int;
      
      private var m_mcRes:F_itemType;
      
      private var m_hasShowPage:Boolean;
      
      public function LanternsExchangePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnNextPage = m_mainView["fla_btnNextPage"];
         m_txtCoinNum = m_mainView["fla_txtCoin"];
         m_btnPrePage = m_mainView["fla_btnPrePage"];
         m_txtPageNum = m_mainView["fla_txtPageNum"];
         m_mcRes = new F_itemType(m_mainView["fla_mcRes"],false);
         m_mcRes.setType(30138);
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_exchangeItemVec.push(new LanternsExchangeItem(m_mainView["fla_mcExchangeItem" + (_loc1_ + 1)],null));
            _loc1_++;
         }
         m_maxPage = Math.ceil(LanternsExchangeConfigData.getInstance().getDicLength() / 6);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LanternsExchange";
         mainViewClass = "LanternsExchange_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_txtCoinNum.text = FestiveLanternControl.getInstance().getPropCountByType(30138).toString();
         updateExchangeItems();
         updateExchangeItemList(m_curPage);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateExchangeItemList(m_curPage);
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onLastPage);
         m_txtCoinNum.text = FestiveLanternControl.getInstance().getPropCountByType(30138).toString();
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
      
      private function initTaskMc() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_exchangeItemVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function updateExchangeItems() : void
      {
         var _loc1_:int = 0;
         if(m_hasShowPage)
         {
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               m_exchangeItemVec[_loc1_].updateItem();
               _loc1_++;
            }
         }
      }
      
      private function updateExchangeItemList(param1:int) : void
      {
         var _loc4_:LanternsExchangeItem = null;
         m_hasShowPage = true;
         var _loc3_:int = 0;
         var _loc6_:int = param1 * 6;
         var _loc2_:int = param1 * 6 + 5;
         initTaskMc();
         for each(var _loc5_:LanternsExchangeConfigDataItem in LanternsExchangeConfigData.getInstance().getDic())
         {
            if(_loc3_ < _loc6_)
            {
               _loc3_++;
            }
            else if(_loc3_ <= _loc2_)
            {
               _loc4_ = m_exchangeItemVec[_loc3_ - _loc6_];
               _loc4_.visible = true;
               _loc4_.exchangeItemData = _loc5_;
               _loc3_++;
            }
         }
         updatePageNum();
         updateExchangeItems();
      }
      
      private function updatePageNum() : void
      {
         m_txtPageNum.text = (m_curPage + 1).toString() + "/" + m_maxPage.toString();
      }
   }
}

