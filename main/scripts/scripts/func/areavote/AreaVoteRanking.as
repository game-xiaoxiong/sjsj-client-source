package func.areavote
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class AreaVoteRanking extends CommonWindow
   {
      
      private static const RANK_NUM:int = 10;
      
      private var m_txtMyRank:F_label;
      
      private var m_btnLog:F_itemTip;
      
      private var m_rankItemVec:Vector.<AreaVoteRankingItem>;
      
      private var m_mcCommonPage:MovieClip;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_showMyList:Array = [];
      
      private var m_showRankingList:Array = [];
      
      public function AreaVoteRanking()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:AreaVoteRankingItem = null;
         super.abs_initChildrenName();
         m_mainView.x = 450;
         m_mainView.y = 20;
         m_txtMyRank = new F_label(m_mainView["fla_txtMyRank"] as TextField);
         m_btnLog = new F_itemTip(m_mainView["fla_btnLog"]);
         m_btnLog.tipWidth = 200;
         m_btnLog.tipContent = " ";
         m_btnLog.visible = true;
         m_rankItemVec = new Vector.<AreaVoteRankingItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            _loc2_ = new AreaVoteRankingItem(m_mainView["fla_mcRankList"]["fla_mcRankItem" + _loc1_]);
            m_rankItemVec.push(_loc2_);
            _loc1_++;
         }
         m_mcCommonPage = m_mainView["fla_mcRankList"]["fla_mcPage"];
         m_btnPageUp = m_mcCommonPage["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mcCommonPage["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mcCommonPage["fla_textPage"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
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
         resourceName = "AreaVoteUI";
         mainViewClass = "SJ_AreaVote_RankingUI";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_showMyList = AreaVoteControll.instance.m_winCountList;
         m_showRankingList = AreaVoteControll.instance.m_areaRankingList;
         m_maxPage = (m_showRankingList.length + 10 - 1) / 10;
         if(m_showRankingList)
         {
            m_maxPage = (m_showRankingList.length + 10 - 1) / 10;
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
            while(_loc1_ < 10)
            {
               m_rankItemVec[_loc1_].updateData((m_curPage - 1) * 10 + _loc1_,m_showRankingList[(m_curPage - 1) * 10 + _loc1_]);
               _loc1_++;
            }
         }
         m_btnLog.tipContent = "15连胜次数:" + m_showMyList[15] + "\n" + "\n9连胜次数:" + m_showMyList[9] + "\n" + "\n7连胜次数:" + m_showMyList[7] + "\n" + "\n5连胜次数:" + m_showMyList[5] + "\n" + "\n3连胜次数:" + m_showMyList[3];
         if(AreaVoteControll.instance.m_myRankId == -1)
         {
            m_txtMyRank.text = "未上榜";
         }
         else
         {
            m_txtMyRank.text = AreaVoteControll.instance.m_myRankId;
         }
      }
   }
}

