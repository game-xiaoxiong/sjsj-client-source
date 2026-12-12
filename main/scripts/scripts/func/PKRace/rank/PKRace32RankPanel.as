package func.PKRace.rank
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.PKRace.PKRaceControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class PKRace32RankPanel extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_subBar:F_tabBar;
      
      private var m_scoreVec:Vector.<PKRaceRankGrid>;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_txtMyRank:F_label;
      
      private var m_page:int = 6;
      
      private var m_maxPage:int = 1;
      
      private var m_curPage:int = 1;
      
      private var m_select:int = 1;
      
      public function PKRace32RankPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:PKRaceRankGrid = null;
         var _loc3_:int = 0;
         m_scoreVec = new Vector.<PKRaceRankGrid>();
         _loc3_ = 1;
         while(_loc3_ <= m_page)
         {
            _loc1_ = new PKRaceRankGrid(m_content["fla_mcItem" + _loc3_],1);
            m_scoreVec.push(_loc1_);
            _loc3_++;
         }
         var _loc2_:MovieClip = m_content["fla_mcPageList"] as MovieClip;
         m_btnPre = _loc2_["fla_btnPrePage"] as SimpleButton;
         m_btnNext = _loc2_["fla_btnNextPage"] as SimpleButton;
         m_txtPageNum = new F_label(_loc2_["fla_txtPageNum"] as TextField);
         m_txtMyRank = new F_label(m_content["fla_txtMyRank"] as TextField);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
      }
      
      public function set selectIndex(param1:int) : void
      {
         m_subBar.selectIndex = param1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_select = param1.index;
         trace("+++++++++++++++++++++");
         refresh();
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
         refreshData();
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
      }
      
      public function refresh() : void
      {
         m_curPage = 1;
         refreshPage();
         m_txtMyRank.text = getMyRank();
      }
      
      private function getMyRank() : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "未上榜";
         var _loc1_:Array = PKRaceControl.getInstance().finalRankList;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_][0] == GameData.me.id)
            {
               _loc3_ = (_loc2_ + 1).toString();
               break;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function refreshData() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Array = PKRaceControl.getInstance().finalRankList;
         if(_loc1_.length > 0)
         {
            if(_loc1_.length % m_page == 0)
            {
               m_maxPage = _loc1_.length / m_page;
            }
            else
            {
               m_maxPage = _loc1_.length / m_page + 1;
            }
         }
         var _loc3_:int = (m_curPage - 1) * m_page;
         var _loc2_:int = m_curPage * m_page;
         _loc4_ = 0;
         while(_loc4_ < m_page)
         {
            m_scoreVec[_loc4_].setData(_loc1_[_loc3_ + _loc4_],_loc3_ + _loc4_ + 1);
            _loc4_++;
         }
      }
   }
}

