package ui.soul.rebirth.lottery
{
   import control.data.DataSoulControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.text.F_label;
   
   public class SoulSealScoreExchange
   {
      
      private static const PAGE_NUM:int = 6;
      
      private var m_content:MovieClip;
      
      private var m_exchanges:Vector.<SoulSealExchangeItem>;
      
      private var m_txtPage:F_label;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_iPage:int = 1;
      
      private var m_iMaxPage:int;
      
      private var m_exchangeList:Array;
      
      public function SoulSealScoreExchange(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:SoulSealExchangeItem = null;
         var _loc2_:int = 0;
         m_exchanges = new Vector.<SoulSealExchangeItem>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = new SoulSealExchangeItem(m_content["fla_mcExchange" + _loc2_],3);
            m_exchanges.push(_loc1_);
            _loc2_++;
         }
         m_txtPage = new F_label(m_content["fla_textPage"]);
         m_btnNextPage = m_content["fla_btnNextPage"];
         m_btnPrePage = m_content["fla_btnPrePage"];
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
         initExchangeList();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage > 1)
         {
            m_iPage = m_iPage - 1;
         }
         Update();
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage < m_iMaxPage)
         {
            m_iPage = m_iPage + 1;
         }
         Update();
      }
      
      public function Update() : void
      {
         refreshPage();
      }
      
      public function refreshPage() : void
      {
         var _loc1_:SoulSealExchangeItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc3_ = (m_iPage - 1) * 6 + _loc2_ - 1;
            _loc1_ = m_exchanges[_loc2_ - 1];
            _loc1_.update(m_exchangeList[_loc3_]);
            _loc2_++;
         }
         m_txtPage.text = m_iPage + "/" + m_iMaxPage;
      }
      
      private function initExchangeList() : void
      {
         m_exchangeList = DataSoulControl.getInstance().getSealExchangeList(3);
         if(m_exchangeList.length % 6 == 0)
         {
            m_iMaxPage = m_exchangeList.length / 6;
         }
         else
         {
            m_iMaxPage = Math.floor(m_exchangeList.length / 6) + 1;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

