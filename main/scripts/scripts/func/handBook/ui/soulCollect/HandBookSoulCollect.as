package func.handBook.ui.soulCollect
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class HandBookSoulCollect
   {
      
      private static const ITEM_NUM:int = 10;
      
      private var m_content:MovieClip;
      
      private var m_countryBar:F_tabBar;
      
      private var m_sortBar:F_tabBar;
      
      private var m_mcSoulList:MovieClip;
      
      private var m_mcPage:MovieClip;
      
      private var m_textGainNum:F_label;
      
      private var m_soulSlotVec:Vector.<HandBookSoulSlot>;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_dataControl:HandBookCollectControl;
      
      private var m_nation:int;
      
      private var m_sortType:int;
      
      private var m_currentSlot:HandBookSoulSlot;
      
      public function HandBookSoulCollect(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_dataControl = HandBookCollectControl.getInstance();
         m_countryBar = new F_tabBar();
         m_countryBar.pushSimpleBtn(m_content["fla_btnAll"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_content["fla_btnCountry2"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_content["fla_btnCountry1"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_content["fla_btnCountry3"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_content["fla_btnCountry4"] as SimpleButton);
         m_countryBar.selectIndex = 1;
         m_sortBar = new F_tabBar();
         m_sortBar.pushSimpleBtn(m_content["fla_btnSortKind1"] as SimpleButton);
         m_sortBar.pushSimpleBtn(m_content["fla_btnSortKind2"] as SimpleButton);
         m_sortBar.selectIndex = 1;
         m_mcSoulList = m_content["fla_mcSoulList"] as MovieClip;
         m_btnPageUp = m_content["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_content["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_content["fla_mcPage"]["fla_textPage"] as TextField);
         m_textGainNum = new F_label(m_content["Fla_textGainNum"] as TextField);
         m_soulSlotVec = new Vector.<HandBookSoulSlot>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_soulSlotVec.push(new HandBookSoulSlot(m_content["fla_mcSoulList"]["fla_mcSoulSlot" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_curPage = 1;
         m_sortType = 1;
      }
      
      public function refresh() : void
      {
         var _loc1_:int = m_dataControl.getOwnByNation(m_nation);
         var _loc2_:int = m_dataControl.getLengthByNation(m_nation);
         m_textGainNum.htmlText = "<font color=\'#FF0000\'>" + _loc1_ + "</font>/" + _loc2_;
         m_maxPage = (_loc2_ + 10 - 1) / 10;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         changeSort();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         m_textPage.text = m_curPage + "/" + m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_soulSlotVec[_loc1_].update(m_dataControl.getHallChooseDataByNationAndIndex(m_nation,(m_curPage - 1) * 10 + _loc1_));
            _loc1_++;
         }
      }
      
      public function addAllListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_soulSlotVec[_loc1_].addEventListener("click",onClickHandler);
            _loc1_++;
         }
         m_countryBar.addEventListener("itemClick",onCountryItemClick);
         m_sortBar.addEventListener("itemClick",onSortItemClick);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      public function removeAllListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_soulSlotVec[_loc1_].removeEventListener("click",onClickHandler);
            _loc1_++;
         }
         m_countryBar.removeEventListener("itemClick",onCountryItemClick);
         m_sortBar.removeEventListener("itemClick",onSortItemClick);
         m_btnPageUp.removeEventListener("click",onPageUp);
         m_btnPageDown.removeEventListener("click",onPageDown);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         if(m_currentSlot)
         {
            m_currentSlot.selected = false;
         }
         m_currentSlot = param1.target as HandBookSoulSlot;
         m_currentSlot.selected = true;
         HandBookCollectControl.getInstance().chooseSoul(m_currentSlot.getData().itemId);
         HandBookModule.getInstance().openSoulInfoPanel();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(param1 != m_countryBar.selectIndex)
         {
            this.m_countryBar.setSelectIndexWithoutDispatchEvent(param1);
         }
         m_nation = param1 - 1;
         refresh();
      }
      
      private function onCountryItemClick(param1:ItemClickEvent) : void
      {
         this.switchTab(param1.index);
      }
      
      private function changeSort() : void
      {
         switch(m_sortType - 1)
         {
            case 0:
               m_dataControl.sortHallChooseData();
               break;
            case 1:
               m_dataControl.sortHallChooseData2();
         }
         this.refreshPage();
      }
      
      private function onSortItemClick(param1:ItemClickEvent) : void
      {
         m_sortType = param1.index;
         this.changeSort();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

