package func.GeneralRanking
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.GeneralRanking.subPage.RankingAnswerPage;
   import func.GeneralRanking.subPage.RankingPKRacePage;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class GeneralRankingPanel extends CommonWindow
   {
      
      private static const RANK_NUM:int = 10;
      
      private var m_mcRank:MovieClip;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_rankItemVec:Vector.<GeneralRankingItem>;
      
      private var m_showList:Array = [];
      
      private var m_index:int = 1;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_mcSelsct:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcSoul:F_absGrid;
      
      private var str:String;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_mcCommonPage:MovieClip;
      
      private var m_mcAnswerPage:MovieClip;
      
      private var m_mcPKRacePage:MovieClip;
      
      private var m_answerPage:RankingAnswerPage;
      
      private var m_pkRacePage:RankingPKRacePage;
      
      public function GeneralRankingPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc5_:GeneralRankingItem = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.abs_initChildrenName();
         m_mcCommonPage = m_mainView["fla_mcCommonPage"];
         m_mcAnswerPage = m_mainView["fla_mcAnswerPage"];
         m_mcPKRacePage = m_mainView["fla_mcPkRacePage"];
         m_answerPage = new RankingAnswerPage(m_mcAnswerPage);
         m_answerPage.showVisible(false);
         m_pkRacePage = new RankingPKRacePage(m_mcPKRacePage);
         m_pkRacePage.showVisible(false);
         m_mcRank = m_mcCommonPage["fla_mcRank"] as MovieClip;
         m_mcRank.gotoAndStop(1);
         m_vecChannelBtn = new Vector.<F_button>();
         m_rankItemVec = new Vector.<GeneralRankingItem>();
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            _loc5_ = new GeneralRankingItem(m_mcCommonPage["fla_mcRankItem" + _loc2_]);
            m_rankItemVec.push(_loc5_);
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnRankItem" + _loc3_]));
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < m_vecChannelBtn.length)
         {
            m_vecChannelBtn[_loc4_].index = _loc4_ + 1;
            m_vecChannelBtn[_loc4_].addEventListener("click",OnBtnChannelClicked);
            _loc4_++;
         }
         m_mcSelsct = m_mcCommonPage["fla_mcSelsect"];
         m_txtName = new F_label(m_mcCommonPage["fla_mcSelsect"]["fla_txtName"]);
         m_mcSoul = new F_absGrid(0,m_mcCommonPage["fla_mcSelsect"]["fla_mcSoul"]);
         m_btnSelect = m_mcCommonPage["fla_mcSelsect"]["fla_btnExchange"];
         m_btnSelect.addEventListener("click",onSelectBtn);
         m_btnPageUp = m_mcCommonPage["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mcCommonPage["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mcCommonPage["fla_mcPage"]["fla_textPage"] as TextField);
         m_curPage = 1;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         var _loc1_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc6_:SoulSlotData = SoulModel.getInstance().getSoul(_loc1_);
         GeneralRankingControl.getInstance().selectSoulId = _loc6_.itemId;
         m_mcSelsct.visible = false;
         m_vecChannelBtn[0].selected = true;
         switchChannel(m_index);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GeneralRanking";
         mainViewClass = "GeneralRanking_MainView";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenHide() : void
      {
         switchChannel(1);
         m_curPage = 1;
         m_index = 1;
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         switchChannel(m_index);
      }
      
      private function onSelectBtn(param1:MouseEvent) : void
      {
         GeneralRankingControl.getInstance().openSelectPanel();
         m_curPage = 1;
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         m_curPage = 1;
         switchChannel(_loc2_.index);
      }
      
      public function setChannel(param1:int) : void
      {
         m_index = param1;
      }
      
      public function switchChannel(param1:int) : void
      {
         m_mcSelsct.visible = false;
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(GeneralRankingControl.getInstance().checkRankingOpen(param1))
         {
            m_index = param1;
            GeneralRankingControl.getInstance().m_page = m_index;
            m_mcRank.gotoAndStop(param1);
            if(param1 == 5)
            {
               GeneralRankingSend.requestPKRaceRank();
            }
            else
            {
               switch(m_index - 1)
               {
                  case 0:
                     str = "SOUL_100_COUNT";
                     break;
                  case 1:
                     m_mcSelsct.visible = true;
                     str = "SOUL_GURU";
                     break;
                  case 2:
                     str = "PK_KING_MONTH";
                     break;
                  case 3:
                     m_mcSelsct.visible = true;
                     str = "SOUL_FIGHT";
               }
               GeneralRankingSend.requestRank(str,GeneralRankingControl.getInstance().selectSoulId);
               update();
            }
            this.m_mcCommonPage.visible = param1 != 5;
            this.m_pkRacePage.showVisible(param1 == 5);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("暂未开放，尽情期待！");
         }
         m_vecChannelBtn[m_index - 1].selected = true;
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc3_:int = GeneralRankingControl.getInstance().selectSoulId;
         m_mcSoul.addOrUpdateIconByPropId(_loc3_);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(_loc3_);
         if(_loc1_)
         {
            m_txtName.text = StringUtil.remove(_loc1_.name.toString(),"武魂");
         }
         m_showList = GeneralRankingControl.getInstance().nowRank;
         if(m_showList)
         {
            m_maxPage = (m_showList.length + 10 - 1) / 10;
            if(m_maxPage <= 0)
            {
               m_maxPage = 1;
            }
            if(m_curPage > m_maxPage)
            {
               m_curPage = m_maxPage;
            }
            m_textPage.text = m_curPage + "/" + m_maxPage;
            if(m_showList.length < 101)
            {
               _loc2_ = 0;
               while(_loc2_ < 10)
               {
                  m_rankItemVec[_loc2_].updateData((m_curPage - 1) * 10 + _loc2_,m_showList[(m_curPage - 1) * 10 + _loc2_]);
                  _loc2_++;
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("数据错误，超过一百个");
            }
         }
      }
      
      public function updateAnswerRank(param1:Array, param2:*) : void
      {
         this.m_answerPage.update(param1,param2);
      }
      
      public function updatePKRaceRank(param1:Array) : void
      {
         this.m_pkRacePage.update(param1);
      }
   }
}

