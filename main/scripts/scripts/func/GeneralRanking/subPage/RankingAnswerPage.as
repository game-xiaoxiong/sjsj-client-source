package func.GeneralRanking.subPage
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.GeneralRanking.GeneralRankingAnswerItem;
   import uiComponent.text.F_label;
   
   public class RankingAnswerPage
   {
      
      private static const RANK_NUM:int = 5;
      
      private var m_rankItemVec:Vector.<GeneralRankingAnswerItem>;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_textScore:F_label;
      
      private var m_content:MovieClip;
      
      private var m_rankList:Array;
      
      public function RankingAnswerPage(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:GeneralRankingAnswerItem = null;
         m_rankItemVec = new Vector.<GeneralRankingAnswerItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = new GeneralRankingAnswerItem(m_content["fla_mcRankItem" + _loc1_]);
            m_rankItemVec.push(_loc2_);
            _loc1_++;
         }
         m_btnPageUp = m_content["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_content["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_content["fla_mcPage"]["fla_textPage"] as TextField);
         m_curPage = 1;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_textScore = new F_label(m_content["fla_txtScore"] as TextField);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            this.refreshPage();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            this.refreshPage();
         }
      }
      
      public function update(param1:Array, param2:int) : void
      {
         m_rankList = param1;
         m_maxPage = (param1.length + 5 - 1) / 5;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         this.refreshPage();
         m_textScore.text = param2.toString();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         m_textPage.text = m_curPage + "/" + m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_rankItemVec[_loc1_].updateData((m_curPage - 1) * 5 + _loc1_,m_rankList[(m_curPage - 1) * 5 + _loc1_]);
            _loc1_++;
         }
      }
      
      public function showVisible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

