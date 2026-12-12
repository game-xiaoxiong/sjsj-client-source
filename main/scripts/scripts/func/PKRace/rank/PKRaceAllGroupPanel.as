package func.PKRace.rank
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.PKRace.PKRaceControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKRaceAllGroupPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_scoreVec:Vector.<PKRaceRankGrid>;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_page:int = 9;
      
      private var m_maxPage:int = 1;
      
      private var m_curPage:int = 1;
      
      public function PKRaceAllGroupPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_PKRace_AllGroup") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:PKRaceRankGrid = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_scoreVec = new Vector.<PKRaceRankGrid>();
         _loc3_ = 1;
         while(_loc3_ <= m_page)
         {
            _loc1_ = new PKRaceRankGrid(m_content["fla_mcRank"]["fla_mcItem" + _loc3_],1);
            m_scoreVec.push(_loc1_);
            _loc3_++;
         }
         var _loc2_:MovieClip = m_content["fla_mcPage"] as MovieClip;
         m_btnPre = _loc2_["fla_btnPre"] as SimpleButton;
         m_btnNext = _loc2_["fla_btnNext"] as SimpleButton;
         m_txtPageNum = new F_label(_loc2_["fla_txtPage"] as TextField);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "PKRace_RES";
         m_className = "SJ_PKRace_MyGroup";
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
      
      public function refresh() : void
      {
         m_curPage = 1;
         m_maxPage = PKRaceControl.getInstance().groupRankList.length;
         if(m_maxPage < 1)
         {
            m_maxPage = 1;
         }
         refreshPage();
      }
      
      public function refreshData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = PKRaceControl.getInstance().groupRankList[m_curPage - 1];
         if(_loc1_)
         {
            _loc2_ = 0;
            while(_loc2_ < m_page)
            {
               m_scoreVec[_loc2_].setData(_loc1_[_loc2_],_loc2_ + 1);
               _loc2_++;
            }
         }
      }
   }
}

