package newFunc.detectionTheft
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class DetectionTheftTodayRankingPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_mcPage:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var contentList:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var NUM_COUNT:int = 10;
      
      private var rangArray:Array;
      
      private var showList:Array;
      
      public function DetectionTheftTodayRankingPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc6_:TextField = null;
         var _loc2_:TextField = null;
         var _loc1_:TextField = null;
         var _loc5_:TextField = null;
         m_mcPage = m_content["fla_mcPage"];
         m_prePageBtn = new F_button(m_mcPage["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mcPage["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_mcPage["fla_textPageNum"]);
         contentList = [];
         showList = [];
         _loc4_ = 0;
         while(_loc4_ < NUM_COUNT + 1)
         {
            _loc3_ = m_content["fla_item" + _loc4_];
            _loc6_ = m_content["fla_item" + _loc4_]["fla_txtSort"];
            _loc2_ = m_content["fla_item" + _loc4_]["fla_txtName"];
            _loc2_.mouseEnabled = true;
            _loc2_.selectable = false;
            _loc2_.addEventListener("click",onShow);
            showList.push(_loc2_);
            _loc1_ = m_content["fla_item" + _loc4_]["fla_txtTotalScore"];
            _loc5_ = m_content["fla_item" + _loc4_]["fla_txtScore"];
            contentList.push([_loc3_,_loc6_,_loc2_,_loc1_,_loc5_]);
            _loc4_++;
         }
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         var _loc3_:PlayerData = null;
         var _loc2_:int = showList.indexOf(TextField(param1.currentTarget));
         var _loc4_:SpyRankData = rangArray[(m_curPage - 1) * NUM_COUNT + _loc2_ - 1];
         if(_loc4_)
         {
            _loc3_ = new PlayerData();
            _loc3_.id = _loc4_.playerId;
            _loc3_.name = _loc4_.playerName;
            OptionsControl.getInstance().showList(3,_loc3_);
         }
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage -= 1;
            update();
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage += 1;
            update();
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         rangArray = DetectionTheftControl.getInstance().spyTodayRankArray;
         if(rangArray)
         {
            m_maxPage = (rangArray.length + NUM_COUNT - 1) / NUM_COUNT;
         }
         _loc3_ = 0;
         while(_loc3_ < NUM_COUNT)
         {
            _loc2_ = (m_curPage - 1) * NUM_COUNT + _loc3_;
            if(rangArray && rangArray[_loc2_])
            {
               contentList[_loc3_ + 1][0].visible = true;
               contentList[_loc3_ + 1][1].text = (_loc2_ + 1).toString();
               contentList[_loc3_ + 1][2].text = rangArray[_loc2_].playerName;
               contentList[_loc3_ + 1][3].text = rangArray[_loc2_].totalScore.toString();
               contentList[_loc3_ + 1][4].text = rangArray[_loc2_].score.toString();
            }
            else
            {
               contentList[_loc3_ + 1][0].visible = false;
            }
            _loc3_++;
         }
         var _loc1_:SpyRankData = DetectionTheftControl.getInstance().meTodayRank;
         if(_loc1_)
         {
            contentList[0].visible = true;
            contentList[0][1].text = _loc1_.sort;
            contentList[0][2].text = _loc1_.playerName;
            contentList[0][3].text = _loc1_.totalScore;
            contentList[0][4].text = _loc1_.score;
            if(_loc1_.sort == 0)
            {
               contentList[0][1].text = "未上榜";
            }
         }
         else
         {
            contentList[0].visible = false;
         }
         if(m_maxPage < 2)
         {
            m_mcPage.visible = false;
         }
         else
         {
            m_mcPage.visible = true;
         }
         this.m_bagNumLabel.text = m_curPage + " / " + m_maxPage;
      }
   }
}

