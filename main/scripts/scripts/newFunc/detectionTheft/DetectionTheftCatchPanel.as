package newFunc.detectionTheft
{
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class DetectionTheftCatchPanel extends CommonWindow
   {
      
      private var m_num:TextField;
      
      private var m_btnClue:SimpleButton;
      
      private var m_btnReward:SimpleButton;
      
      private var m_mcRedot:MovieClip;
      
      private var m_mcPage:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var m_txtCatchTimes:TextField;
      
      private var clueList:Array;
      
      private var CatchBtnList:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var NUM_COUNT:int = 5;
      
      private var rangArray:Array;
      
      private var m_txtCDTime:TextField;
      
      public function DetectionTheftCatchPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc9_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc1_:TextField = null;
         var _loc4_:TextField = null;
         var _loc12_:TextField = null;
         var _loc7_:TextField = null;
         var _loc10_:MovieClip = null;
         var _loc11_:TextField = null;
         var _loc3_:MovieClip = null;
         var _loc8_:MovieClip = null;
         var _loc6_:MovieClip = null;
         var _loc2_:F_button = null;
         super.abs_initChildrenName();
         m_num = m_mainView["fla_txtNum"];
         m_btnClue = m_mainView["fla_btnClue"];
         m_btnClue.addEventListener("click",onClue);
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnReward.addEventListener("click",onReward);
         m_mcRedot = m_mainView["fla_mcRedot"];
         m_mcPage = m_mainView["fla_mcPage"];
         m_prePageBtn = new F_button(m_mcPage["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mcPage["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_mcPage["fla_textPageNum"]);
         m_txtCatchTimes = m_mainView["fla_txtCatchTimes"];
         m_txtCDTime = m_mainView["fla_txtPretendTime"];
         clueList = [];
         CatchBtnList = [];
         _loc9_ = 0;
         while(_loc9_ < NUM_COUNT)
         {
            _loc5_ = m_mainView["fla_item" + _loc9_];
            _loc1_ = m_mainView["fla_item" + _loc9_]["fla_txtClue"];
            _loc4_ = m_mainView["fla_item" + _loc9_]["fla_txtName"];
            _loc12_ = m_mainView["fla_item" + _loc9_]["fla_txtGP"];
            _loc7_ = m_mainView["fla_item" + _loc9_]["fla_txtSex"];
            _loc10_ = m_mainView["fla_item" + _loc9_]["fla_mcNation"];
            _loc11_ = m_mainView["fla_item" + _loc9_]["fla_txtScore"];
            _loc3_ = m_mainView["fla_item" + _loc9_]["fla_mcState"];
            _loc8_ = m_mainView["fla_item" + _loc9_]["fla_mcCatchError"];
            _loc6_ = m_mainView["fla_item" + _loc9_]["fla_mcCatchSuccess"];
            _loc2_ = new F_button(m_mainView["fla_item" + _loc9_]["fla_btnCatch"]);
            _loc2_.addEventListener("click",onCatch);
            clueList.push([_loc5_,_loc1_,_loc4_,_loc12_,_loc7_,_loc10_,_loc11_,_loc3_,_loc8_,_loc6_]);
            CatchBtnList.push(_loc2_);
            _loc9_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DetectionTheft";
         mainViewClass = "DetectionTheft_Catch_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_curPage = 1;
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
      
      private function onClue(param1:MouseEvent) : void
      {
         trace(param1.currentTarget);
         DetectionTheftControl.getInstance().openCluePanel();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         DetectionTheftControl.getInstance().curPanelTip = 1;
         DetectionTheftControl.getInstance().opentipPanel();
      }
      
      private function onCatch(param1:MouseEvent) : void
      {
         var _loc2_:int = CatchBtnList.indexOf(F_button(param1.currentTarget));
         DetectionTheftSend.getSpyCatchSpy(rangArray[_loc2_].index);
         var _loc4_:String = "正在搜寻中，请收到结果后再稍后查看";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
         _loc3_.yesLabel = "我知道了";
         PromptWindowControl.getInstance().prompt(_loc3_);
         hide();
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage -= 1;
            DetectionTheftSend.getSpyNationList(m_curPage);
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage += 1;
            DetectionTheftSend.getSpyNationList(m_curPage);
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:int = 0;
         var _loc1_:Date = null;
         if(!m_mainView)
         {
            return;
         }
         var _loc5_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc4_:int = DetectionTheftControl.getInstance().CDTime - _loc5_;
         if(_loc4_ > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               CatchBtnList[_loc3_].enabled = true;
               _loc3_++;
            }
            m_txtCDTime.visible = true;
            TimeManage.getInstance().add(1000,updateRefreshTime);
         }
         else
         {
            m_txtCDTime.visible = false;
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               CatchBtnList[_loc3_].enabled = false;
               _loc3_++;
            }
         }
         var _loc6_:int = DetectionTheftControl.getInstance().position;
         if(_loc6_ == 3)
         {
            m_txtCatchTimes.text = "今日可抓捕次数：（" + DetectionTheftControl.getInstance().catchCount + "/5)";
            m_txtCatchTimes.visible = true;
         }
         else
         {
            m_txtCatchTimes.visible = false;
         }
         rangArray = DetectionTheftControl.getInstance().spyNationArray;
         m_maxPage = DetectionTheftControl.getInstance().spyNationTotalNum;
         _loc2_ = 0;
         while(_loc2_ < NUM_COUNT)
         {
            if(rangArray && rangArray[_loc2_])
            {
               clueList[_loc2_][0].visible = true;
               clueList[_loc2_][1].text = "侦侯" + rangArray[_loc2_].spyId + "号";
               clueList[_loc2_][2].text = rangArray[_loc2_].playerName;
               clueList[_loc2_][3].text = rangArray[_loc2_].gp.toString();
               clueList[_loc2_][4].text = rangArray[_loc2_].sex;
               clueList[_loc2_][5].gotoAndStop(rangArray[_loc2_].nation);
               clueList[_loc2_][6].text = rangArray[_loc2_].score.toString();
               clueList[_loc2_][7].gotoAndStop(rangArray[_loc2_].state);
               clueList[_loc2_][8].visible = false;
               clueList[_loc2_][9].visible = false;
               CatchBtnList[_loc2_].visible = false;
               if(rangArray[_loc2_].catchError == 0 && rangArray[_loc2_].state == 1 && _loc6_ <= 3)
               {
                  _loc1_ = new Date();
                  if(_loc1_.hours >= 9 && _loc1_.hours < 21)
                  {
                     CatchBtnList[_loc2_].visible = true;
                  }
               }
               else
               {
                  if(rangArray[_loc2_].catchError == 1)
                  {
                     clueList[_loc2_][8].visible = true;
                  }
                  if(rangArray[_loc2_].catchError == 2)
                  {
                     clueList[_loc2_][9].visible = true;
                  }
               }
               if(DetectionTheftControl.getInstance().catchTimes > 5 && _loc6_ == 3)
               {
                  CatchBtnList[_loc2_].enabled = false;
               }
               else
               {
                  CatchBtnList[_loc2_].enabled = true;
               }
            }
            else
            {
               clueList[_loc2_][0].visible = false;
            }
            _loc2_++;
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
         if(DetectionTheftControl.getInstance().catchCount && !DetectionTheftControl.getInstance().rewardArray)
         {
            m_mcRedot.visible = true;
         }
         else
         {
            m_mcRedot.visible = false;
         }
      }
      
      private function updateRefreshTime() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc1_:int = DetectionTheftControl.getInstance().CDTime - _loc2_;
         if(_loc1_ > 0)
         {
            m_txtCDTime.htmlText = DateManage.getInstance().getChangeTimeFormat(_loc1_);
         }
         else
         {
            DetectionTheftSend.getSpyNationList(m_curPage);
            TimeManage.getInstance().remove(updateRefreshTime);
         }
      }
   }
}

