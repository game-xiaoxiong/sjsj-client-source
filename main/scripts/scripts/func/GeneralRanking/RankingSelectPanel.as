package func.GeneralRanking
{
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class RankingSelectPanel extends CommonWindow
   {
      
      private static const ITEM_NUM:int = 42;
      
      private var m_countryBar:F_tabBar;
      
      private var m_btnOnSure:F_button;
      
      private var m_curPage:int;
      
      private var m_nation:int;
      
      private var m_maxPage:int;
      
      private var m_soulSlotVec:Vector.<RankingSoulSlot>;
      
      private var m_dataControl:HandBookCollectControl;
      
      private var m_mcPage:MovieClip;
      
      private var m_textGainNum:F_label;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_sortType:int;
      
      private var m_currentSlot:RankingSoulSlot;
      
      public function RankingSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         m_dataControl = HandBookCollectControl.getInstance();
         super.abs_initChildrenName();
         m_countryBar = new F_tabBar();
         m_countryBar.pushSimpleBtn(m_mainView["fla_btnAll"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_mainView["fla_btnCountry1"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_mainView["fla_btnCountry2"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_mainView["fla_btnCountry3"] as SimpleButton);
         m_countryBar.pushSimpleBtn(m_mainView["fla_btnCountry4"] as SimpleButton);
         m_countryBar.selectIndex = 1;
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_btnOnSure = new F_button(m_mainView["fla_btnOnSure"] as SimpleButton);
         m_btnOnSure.addEventListener("click",onSure);
         m_soulSlotVec = new Vector.<RankingSoulSlot>();
         _loc1_ = 0;
         while(_loc1_ < 42)
         {
            m_soulSlotVec.push(new RankingSoulSlot(m_mainView["fla_mcSoulSot" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_curPage = 1;
         this.addAllListener();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(GeneralRankingControl.getInstance().m_selectTage > 0)
         {
            GeneralRankingControl.getInstance().selectSoulId = GeneralRankingControl.getInstance().m_selectTage;
            switch(GeneralRankingControl.getInstance().m_page - 2)
            {
               case 0:
                  _loc2_ = "SOUL_GURU";
                  break;
               case 2:
                  _loc2_ = "SOUL_FIGHT";
            }
            GeneralRankingSend.requestRank(_loc2_,GeneralRankingControl.getInstance().selectSoulId);
            GeneralRankingControl.getInstance().update();
            this.hide();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未选择想要查看的武魂");
         }
      }
      
      public function addAllListener() : void
      {
         m_countryBar.addEventListener("itemClick",onCountryItemClick);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         if(m_currentSlot)
         {
            m_currentSlot.setSelect(false);
         }
         m_currentSlot = param1.target as RankingSoulSlot;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GeneralRanking";
         mainViewClass = "RankingSelectPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refreshPage();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refreshPage();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refreshPage();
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
      
      private function onCountryItemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 42)
         {
            m_soulSlotVec[_loc2_].cleanSelect();
            _loc2_++;
         }
         this.switchTab(param1.index);
      }
      
      public function switchTab(param1:int) : void
      {
         if(param1 != m_countryBar.selectIndex)
         {
            this.m_countryBar.setSelectIndexWithoutDispatchEvent(param1);
         }
         m_nation = param1 - 1;
         refreshPage();
      }
      
      public function refreshPage() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = m_dataControl.getLengthByNation(m_nation);
         m_maxPage = (_loc2_ + 42 - 1) / 42;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < 42)
         {
            m_soulSlotVec[_loc1_].upDate(m_dataControl.getHallChooseDataByNationAndIndex(m_nation,(m_curPage - 1) * 42 + _loc1_));
            _loc1_++;
         }
      }
      
      public function refreshState() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SoulSlotData = null;
         _loc1_ = 0;
         while(_loc1_ < 42)
         {
            _loc2_ = m_dataControl.getHallChooseDataByNationAndIndex(m_nation,(m_curPage - 1) * 42 + _loc1_);
            if(_loc2_)
            {
               if(_loc2_.itemId == GeneralRankingControl.getInstance().m_selectTage)
               {
                  m_soulSlotVec[_loc1_].setSelect(true);
               }
               else
               {
                  m_soulSlotVec[_loc1_].setSelect(false);
               }
            }
            _loc1_++;
         }
      }
   }
}

