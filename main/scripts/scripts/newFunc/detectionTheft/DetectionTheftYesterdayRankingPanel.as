package newFunc.detectionTheft
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class DetectionTheftYesterdayRankingPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_mcPage:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var contentList:Array;
      
      private var CatchBtnList:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var NUM_COUNT:int = 10;
      
      private var rangArray:Array;
      
      private var showList:Array;
      
      public function DetectionTheftYesterdayRankingPanel(param1:MovieClip)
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
         var _loc7_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc9_:TextField = null;
         var _loc4_:TextField = null;
         var _loc2_:TextField = null;
         var _loc8_:TextField = null;
         var _loc3_:MovieClip = null;
         var _loc6_:MovieClip = null;
         var _loc1_:SimpleButton = null;
         m_mcPage = m_content["fla_mcPage"];
         m_prePageBtn = new F_button(m_mcPage["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mcPage["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_mcPage["fla_textPageNum"]);
         contentList = [];
         CatchBtnList = [];
         showList = [];
         _loc7_ = 0;
         while(_loc7_ < NUM_COUNT + 1)
         {
            _loc5_ = m_content["fla_item" + _loc7_];
            _loc9_ = m_content["fla_item" + _loc7_]["fla_txtSort"];
            _loc4_ = m_content["fla_item" + _loc7_]["fla_txtName"];
            _loc4_.mouseEnabled = true;
            _loc4_.selectable = false;
            _loc4_.addEventListener("click",onShow);
            showList.push(_loc4_);
            _loc2_ = m_content["fla_item" + _loc7_]["fla_txtTotalScore"];
            _loc8_ = m_content["fla_item" + _loc7_]["fla_txtScore"];
            _loc3_ = m_content["fla_item" + _loc7_]["fla_mcPosition"];
            _loc6_ = m_content["fla_item" + _loc7_]["fla_mcAppoint"];
            _loc1_ = m_content["fla_item" + _loc7_]["fla_btnAppoint"];
            _loc1_.addEventListener("click",onCatch);
            contentList.push([_loc5_,_loc9_,_loc4_,_loc2_,_loc8_,_loc3_,_loc6_]);
            CatchBtnList.push(_loc1_);
            _loc7_++;
         }
      }
      
      private function onCatch(param1:MouseEvent) : void
      {
         var _loc2_:int = CatchBtnList.indexOf(SimpleButton(param1.currentTarget));
         DetectionTheftControl.getInstance().setSypId = rangArray[(m_curPage - 1) * NUM_COUNT + _loc2_ - 1].playerId;
         DetectionTheftControl.getInstance().curPanelTip = 2;
         DetectionTheftControl.getInstance().opentipPanel();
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
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Date = null;
         var _loc1_:SpyRankData = DetectionTheftControl.getInstance().meYesterdayRank;
         if(_loc1_)
         {
            contentList[0].visible = true;
            contentList[0][1].text = _loc1_.sort;
            contentList[0][2].text = _loc1_.playerName;
            contentList[0][3].text = _loc1_.totalScore.toString();
            contentList[0][4].text = _loc1_.score.toString();
            contentList[0][5].gotoAndStop(_loc1_.position);
            CatchBtnList[0].visible = false;
            if(_loc1_.isSpy)
            {
               contentList[0][6].visible = true;
               contentList[0][5].gotoAndStop(5);
            }
            else
            {
               contentList[0][6].visible = false;
            }
            if(_loc1_.sort == 0)
            {
               contentList[0][1].text = "未上榜";
            }
         }
         else
         {
            contentList[0].visible = false;
         }
         rangArray = DetectionTheftControl.getInstance().spyYesterdayRankArray;
         if(rangArray)
         {
            m_maxPage = (rangArray.length + NUM_COUNT - 1) / NUM_COUNT;
         }
         _loc4_ = 0;
         while(_loc4_ < NUM_COUNT)
         {
            _loc3_ = (m_curPage - 1) * NUM_COUNT + _loc4_;
            if(rangArray && rangArray[_loc3_])
            {
               contentList[_loc4_ + 1][0].visible = true;
               contentList[_loc4_ + 1][1].text = (_loc3_ + 1).toString();
               contentList[_loc4_ + 1][2].text = rangArray[_loc3_].playerName;
               contentList[_loc4_ + 1][3].text = rangArray[_loc3_].totalScore.toString();
               contentList[_loc4_ + 1][4].text = rangArray[_loc3_].score.toString();
               contentList[_loc4_ + 1][5].gotoAndStop(rangArray[_loc3_].position);
               contentList[_loc4_ + 1][6].visible = false;
               CatchBtnList[_loc4_ + 1].visible = false;
               if(_loc1_ && _loc1_.position < 3)
               {
                  if(rangArray[_loc3_].isSpy)
                  {
                     contentList[_loc4_ + 1][6].visible = true;
                  }
                  else if(_loc3_ == 0 || (_loc1_.position >= rangArray[_loc3_].position || _loc1_.playerId == rangArray[_loc3_].playerId))
                  {
                     CatchBtnList[_loc4_ + 1].visible = false;
                  }
                  else
                  {
                     _loc2_ = new Date();
                     _loc2_.setTime(DateManage.getInstance().getCheckedNowTime().time);
                     if(_loc2_.hours >= 21 && _loc2_.hours < 23)
                     {
                        CatchBtnList[_loc4_ + 1].visible = true;
                     }
                  }
               }
            }
            else
            {
               contentList[_loc4_ + 1][0].visible = false;
            }
            _loc4_++;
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

