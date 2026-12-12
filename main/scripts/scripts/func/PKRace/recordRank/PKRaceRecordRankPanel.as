package func.PKRace.recordRank
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class PKRaceRecordRankPanel extends CommonWindow
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_page:int = 9;
      
      private var m_maxPage:int = 1;
      
      private var m_curPage:int = 1;
      
      private var m_recordPage1:PKRaceRecordPage1;
      
      private var m_recordPage2:PKRaceRecordPage2;
      
      private var m_list:Array;
      
      public function PKRaceRecordRankPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 100;
         m_mainView.y = 15;
         m_btnClose = m_mainView["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         var _loc1_:MovieClip = m_mainView["fla_mcPage"] as MovieClip;
         m_btnPre = _loc1_["fla_btnPre"] as SimpleButton;
         m_btnNext = _loc1_["fla_btnNext"] as SimpleButton;
         m_txtPageNum = new F_label(_loc1_["fla_txtPage"] as TextField);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         m_recordPage1 = new PKRaceRecordPage1(m_mainView["fla_mcPage1"]);
         m_recordPage2 = new PKRaceRecordPage2(m_mainView["fla_mcPage2"]);
         m_recordPage2.showVisible(false);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         resourceName = "PKRace_RES";
         mainViewClass = "SJ_PKRace_Record_Rank";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
         refreshData();
      }
      
      public function refresh(param1:Array) : void
      {
         m_list = param1;
         if(m_list.length > 2)
         {
            if((m_list.length - 2) % 3 == 0)
            {
               m_maxPage = 1 + (m_list.length - 2) / 3;
            }
            else
            {
               m_maxPage = 1 + (m_list.length - 2) / 3 + 1;
            }
         }
         else if(m_list.length == 0)
         {
            m_maxPage = 0;
         }
         else
         {
            m_maxPage = 1;
         }
         m_curPage = 1;
         if(m_maxPage < 1)
         {
            m_curPage = 0;
         }
         refreshPage();
      }
      
      public function refreshData() : void
      {
         this.m_recordPage1.showVisible(this.m_curPage == 1);
         this.m_recordPage2.showVisible(this.m_curPage != 1);
         if(this.m_curPage == 1)
         {
            this.m_recordPage1.refresh(m_list);
         }
         else
         {
            this.m_recordPage2.refresh(m_list,this.m_curPage);
         }
      }
   }
}

