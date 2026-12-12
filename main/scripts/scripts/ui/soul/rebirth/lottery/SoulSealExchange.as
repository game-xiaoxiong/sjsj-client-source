package ui.soul.rebirth.lottery
{
   import control.data.DataSoulControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class SoulSealExchange
   {
      
      private static const PAGE_NUM:int = 6;
      
      private var m_content:MovieClip;
      
      private var m_nationBar:F_tabBar;
      
      private var m_exchanges:Vector.<SoulSealExchangeItem>;
      
      private var m_txtPage:F_label;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_iPage:int = 1;
      
      private var m_iMaxPage:int;
      
      private var m_nation:int;
      
      private var m_exchangeList:Array = [];
      
      public function SoulSealExchange(param1:MovieClip)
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
            _loc1_ = new SoulSealExchangeItem(m_content["fla_mcExchange" + _loc2_],1);
            m_exchanges.push(_loc1_);
            _loc2_++;
         }
         m_txtPage = new F_label(m_content["fla_textPage"]);
         m_btnNextPage = m_content["fla_btnNextPage"];
         m_btnPrePage = m_content["fla_btnPrePage"];
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
         m_nationBar = new F_tabBar();
         m_nationBar.pushSimpleBtn(m_content["fla_btnAll"] as SimpleButton);
         m_nationBar.pushSimpleBtn(m_content["fla_btnShu"] as SimpleButton);
         m_nationBar.pushSimpleBtn(m_content["fla_btnWu"] as SimpleButton);
         m_nationBar.pushSimpleBtn(m_content["fla_btnWei"] as SimpleButton);
         m_nationBar.pushSimpleBtn(m_content["fla_btnQun"] as SimpleButton);
         m_nationBar.addEventListener("itemClick",onNationClick);
         this.m_nationBar.setSelectIndexWithoutDispatchEvent(1);
      }
      
      private function onNationClick(param1:ItemClickEvent) : void
      {
         this.m_nation = this.m_nationBar.selectIndex - 1;
         m_iPage = 1;
         Update();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage > 1)
         {
            m_iPage = m_iPage - 1;
         }
         refreshPage();
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage < m_iMaxPage)
         {
            m_iPage = m_iPage + 1;
         }
         refreshPage();
      }
      
      public function Update() : void
      {
         updateExchangeList();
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
      
      private function updateExchangeList() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         m_exchangeList = [];
         var _loc1_:Array = DataSoulControl.getInstance().getSealExchangeList(1);
         if(m_nation > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_];
               if(int(_loc2_["Nation"] == m_nation))
               {
                  m_exchangeList.push(_loc2_);
               }
               _loc3_++;
            }
         }
         else
         {
            m_exchangeList = _loc1_;
         }
         if(m_exchangeList.length % 6 == 0)
         {
            m_iMaxPage = m_exchangeList.length / 6;
         }
         else
         {
            m_iMaxPage = Math.floor(m_exchangeList.length / 6) + 1;
         }
         m_exchangeList.sort(compare);
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         var _loc4_:int = int(param1["ShowIndex"]);
         var _loc3_:int = int(param2["ShowIndex"]);
         if(_loc4_ == _loc3_)
         {
            return int(param1["ExchangeId"]) - int(param2["ExchangeId"]);
         }
         return _loc4_ - _loc3_;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

