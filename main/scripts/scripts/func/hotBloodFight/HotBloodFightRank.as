package func.hotBloodFight
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.desperatePass.DesperatePassControl;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class HotBloodFightRank extends CommonWindow
   {
      
      private static const RANK_NUM:int = 10;
      
      private var m_mcPage:MovieClip;
      
      private var m_rankVec:Vector.<HotBloodFightRankItem>;
      
      private var m_data:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_txtMyNum:F_label;
      
      private var m_txtMyName:F_label;
      
      private var m_txtMyScore:F_label;
      
      private var m_txtMyWinCount:F_label;
      
      public function HotBloodFightRank()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcPage = m_mainView["fla_mcRankPage"];
         m_rankVec = new Vector.<HotBloodFightRankItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_rankVec.push(new HotBloodFightRankItem(m_mcPage["fla_mcRankItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_btnPageUp = m_mcPage["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mcPage["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mcPage["fla_mcPage"]["fla_textPage"] as TextField);
         m_curPage = 1;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_txtMyNum = new F_label(m_mcPage["fla_mcMyRankNum"]);
         m_txtMyName = new F_label(m_mcPage["fla_mcMyRankName"]);
         m_txtMyScore = new F_label(m_mcPage["fla_mcMyScore"]);
         m_txtMyWinCount = new F_label(m_mcPage["fla_mcMyWinCount"]);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TheRevenantPanel";
         mainViewClass = "SJ_TheRevenantPanel_Rank";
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_data = TheRevenantControl.getInstance().m_rankList;
         m_maxPage = (m_data.length + 10 - 1) / 10;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_txtMyNum.text = "暂无";
         m_txtMyName.text = GameData.me.name;
         m_txtMyScore.text = TheRevenantControl.getInstance().m_myRankScore;
         m_txtMyWinCount.text = TheRevenantControl.getInstance().m_myWinCount;
         m_txtMyScore.text = DesperatePassControl.getInstance().m_myRankScore;
         m_txtMyWinCount.text = DesperatePassControl.getInstance().m_myKillCount;
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc2_:int = 0;
         m_textPage.text = m_curPage + "/" + m_maxPage;
         var _loc1_:int = (this.m_curPage - 1) * 10;
         HotBloodFightControl.getInstance().m_curPage = m_curPage;
         if(m_data.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < 10)
            {
               m_rankVec[_loc2_].update(m_data[_loc2_ + _loc1_]);
               if(m_data[_loc2_ + _loc1_])
               {
                  if(m_data[_loc2_ + _loc1_][1] == GameData.me.name)
                  {
                     m_txtMyNum.text = m_data[_loc2_ + _loc1_][0];
                  }
               }
               _loc2_++;
            }
         }
      }
   }
}

