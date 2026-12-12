package func.chuochuowo.newChuoChuo.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigData;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class ChuoExchangePage extends CommonSubUI
   {
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var m_pageSize:int = 8;
      
      private var m_exchangeItemVec:Vector.<ExchangeItemUI> = new Vector.<ExchangeItemUI>();
      
      public function ChuoExchangePage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         var _loc2_:int = ChuoChuoConfigData.getInstance().length;
         var _loc1_:int = 1;
         while(m_content["fla_mcChuoExchange" + _loc1_])
         {
            m_exchangeItemVec.push(new ExchangeItemUI(m_content["fla_mcChuoExchange" + _loc1_]));
            _loc1_++;
         }
         m_btnPrePage = m_content["fla_mcPage"]["fla_btnPageUp"];
         m_btnNextPage = m_content["fla_mcPage"]["fla_btnPageDown"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_content["fla_mcPage"]["fla_textPageNum"];
         m_curPage = 1;
         updateItems();
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            updateItems();
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            updateItems();
         }
      }
      
      public function updateItems() : void
      {
         var _loc1_:int = 0;
         m_maxPage = (ChuoChuoConfigData.getInstance().ChuoChuoExchangeLength() + m_pageSize - 1) / m_pageSize;
         _loc1_ = 1;
         while(_loc1_ <= m_pageSize)
         {
            m_exchangeItemVec[_loc1_ - 1].update((m_curPage - 1) * m_pageSize + _loc1_);
            _loc1_++;
         }
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
      }
   }
}

