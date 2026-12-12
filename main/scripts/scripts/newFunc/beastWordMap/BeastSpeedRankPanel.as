package newFunc.beastWordMap
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class BeastSpeedRankPanel extends F_window
   {
      
      private static var PASS_ID:Array = [0,290042,290092,290142,290192,290242,290292,290342];
      
      private var m_btnPrePage:F_button;
      
      private var m_btnNextPage:F_button;
      
      private var m_textCurPage:F_label;
      
      private var m_mcRankTitle:MovieClip;
      
      private var m_mcHistoryTitle:MovieClip;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 4;
      
      private var m_teamInfo:Vector.<BeastSpeedTeamItem>;
      
      private var m_vecRankBtn:Vector.<F_button>;
      
      private var m_index:int = 0;
      
      public function BeastSpeedRankPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["BeastSpeedRank"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         addAllListener();
      }
      
      override public function hide() : void
      {
         m_index = 0;
         removeAllListener();
         super.hide();
         this.m_curPage = 1;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:BeastSpeedTeamItem = null;
         _loc1_ = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Beast_SpeedRank_Mc") as MovieClip;
         m_mcRankTitle = m_mainView["fla_mcRankTitle"] as MovieClip;
         m_mcRankTitle.mouseEnabled = false;
         m_mcRankTitle.mouseChildren = false;
         m_btnPrePage = new F_button(m_mainView["fla_btnPrePage"] as SimpleButton);
         m_btnNextPage = new F_button(m_mainView["fla_btnNextPage"] as SimpleButton);
         m_textCurPage = new F_label(m_mainView["fla_textPageNum"] as TextField);
         addAllListener();
         m_teamInfo = new Vector.<BeastSpeedTeamItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = new BeastSpeedTeamItem(m_mainView["fla_mcRankItem" + _loc1_],_loc1_);
            m_teamInfo.push(_loc2_);
            _loc1_++;
         }
         m_vecRankBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 8)
         {
            m_vecRankBtn.push(new F_button(m_mainView["fla_btnRank" + _loc1_]));
            m_vecRankBtn[_loc1_ - 1].index = _loc1_;
            m_vecRankBtn[_loc1_ - 1].addEventListener("click",OnBtnRankClicked);
            _loc1_++;
         }
         switchRank(1);
         super.createChildren();
      }
      
      private function OnBtnRankClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchRank(_loc2_.index);
      }
      
      public function switchRank(param1:int) : void
      {
         if(!m_vecRankBtn)
         {
            return;
         }
         if(m_index == param1)
         {
            return;
         }
         for each(var _loc2_:F_button in m_vecRankBtn)
         {
            _loc2_.selected = false;
         }
         m_index = param1;
         this.m_curPage = 1;
         m_vecRankBtn[m_index - 1].selected = true;
         this.refreshData();
      }
      
      private function refreshData() : void
      {
         BeastWorldSend.requestBeastSpeedRank(PASS_ID[this.m_index]);
      }
      
      private function addAllListener() : void
      {
         m_btnPrePage.addEventListener("click",onClickPageUp);
         m_btnNextPage.addEventListener("click",onClickPageDown);
      }
      
      private function removeAllListener() : void
      {
         m_btnPrePage.removeEventListener("click",onClickPageUp);
         m_btnNextPage.removeEventListener("click",onClickPageDown);
      }
      
      private function onClickPageUp(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 1)
         {
            m_curPage = 1;
         }
         refresh();
      }
      
      private function onClickPageDown(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         refresh();
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 0;
         var _loc1_:Array = BeastWorldControl.getInstance().beastSpeedRankList;
         var _loc3_:int = int(_loc1_.length);
         if(_loc3_ % 5 == 0)
         {
            m_maxPage = _loc1_.length / 5;
         }
         else
         {
            m_maxPage = int(_loc1_.length / 5) + 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textCurPage.text = m_curPage + "/" + m_maxPage;
         _loc4_ = (m_curPage - 1) * 5;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc4_ = (m_curPage - 1) * 5 + _loc2_;
            m_teamInfo[_loc2_].setData(_loc1_[_loc4_]);
            _loc2_++;
         }
      }
   }
}

