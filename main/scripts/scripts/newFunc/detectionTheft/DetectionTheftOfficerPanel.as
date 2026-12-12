package newFunc.detectionTheft
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.options.OptionsControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class DetectionTheftOfficerPanel extends CommonWindow
   {
      
      private var m_mcPage:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var ContentList:Array;
      
      private var CatchBtnList:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var NUM_COUNT:int = 5;
      
      private var m_mcControl:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_txtCatchTimes:TextField;
      
      private var m_txtOrigin:TextField;
      
      private var m_btnArray:SimpleButton;
      
      private var m_btnUnArray:SimpleButton;
      
      private var officeArray:Array;
      
      private var rangArray:Array;
      
      private var showList:Array;
      
      public function DetectionTheftOfficerPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:TextField = null;
         var _loc7_:MovieClip = null;
         var _loc5_:TextField = null;
         var _loc4_:TextField = null;
         var _loc8_:MovieClip = null;
         var _loc1_:SimpleButton = null;
         super.abs_initChildrenName();
         m_mcPage = m_mainView["fla_mcPage"];
         m_prePageBtn = new F_button(m_mcPage["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mcPage["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_mcPage["fla_textPageNum"]);
         m_txtCatchTimes = m_mainView["fla_txtCatchTimes"];
         ContentList = [];
         CatchBtnList = [];
         showList = [];
         _loc6_ = 0;
         while(_loc6_ < NUM_COUNT)
         {
            _loc3_ = m_mainView["fla_item" + _loc6_];
            _loc2_ = m_mainView["fla_item" + _loc6_]["fla_txtName"];
            _loc2_.mouseEnabled = true;
            _loc2_.selectable = false;
            _loc2_.addEventListener("click",onShow);
            showList.push(_loc2_);
            _loc7_ = m_mainView["fla_item" + _loc6_]["fla_mcPosition"];
            _loc5_ = m_mainView["fla_item" + _loc6_]["fla_txtCatchTimes"];
            _loc4_ = m_mainView["fla_item" + _loc6_]["fla_txtSuccessRate"];
            _loc8_ = m_mainView["fla_item" + _loc6_]["fla_mcRecall"];
            _loc1_ = m_mainView["fla_item" + _loc6_]["fla_btnRecalled"];
            _loc1_.addEventListener("click",onCatch);
            ContentList.push([_loc3_,_loc2_,_loc7_,_loc5_,_loc4_,_loc8_]);
            CatchBtnList.push(_loc1_);
            _loc6_++;
         }
         m_mcControl = m_mainView["fla_mcControl"];
         m_txtName = m_mcControl["fla_txtName"];
         m_txtOrigin = m_mcControl["fla_txtOrigin"];
         m_btnArray = m_mcControl["fla_btnArray"];
         m_btnArray.addEventListener("click",onArray);
         m_btnUnArray = m_mcControl["fla_btnUnArray"];
         m_btnUnArray.addEventListener("click",onUnArray);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DetectionTheft";
         mainViewClass = "DetectionTheft_Officer_Mc";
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
      
      private function onCatch(param1:MouseEvent) : void
      {
         var _loc2_:int = CatchBtnList.indexOf(SimpleButton(param1.currentTarget));
         DetectionTheftSend.getSpyPositionRecall(rangArray[(m_curPage - 1) * NUM_COUNT + _loc2_].playerId);
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         var _loc3_:PlayerData = null;
         var _loc2_:int = showList.indexOf(TextField(param1.currentTarget));
         var _loc4_:SpyPositionData = rangArray[(m_curPage - 1) * NUM_COUNT + _loc2_];
         if(_loc4_)
         {
            _loc3_ = new PlayerData();
            _loc3_.id = _loc4_.playerId;
            _loc3_.name = _loc4_.playerName;
            OptionsControl.getInstance().showList(3,_loc3_);
         }
      }
      
      private function onArray(param1:MouseEvent) : void
      {
         DetectionTheftSend.getSpyRespSpy(officeArray[0][0],1);
      }
      
      private function onUnArray(param1:MouseEvent) : void
      {
         DetectionTheftSend.getSpyRespSpy(officeArray[0][0],2);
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
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txtCatchTimes.text = DetectionTheftControl.getInstance().catchTimes + "/2";
         rangArray = DetectionTheftControl.getInstance().spyPositionArray;
         if(rangArray)
         {
            m_maxPage = (rangArray.length + NUM_COUNT - 1) / NUM_COUNT;
         }
         _loc2_ = 0;
         while(_loc2_ < NUM_COUNT)
         {
            _loc1_ = (m_curPage - 1) * NUM_COUNT + _loc2_;
            if(rangArray && rangArray[_loc1_])
            {
               ContentList[_loc2_][0].visible = true;
               ContentList[_loc2_][1].text = rangArray[_loc1_].playerName;
               ContentList[_loc2_][2].gotoAndStop(rangArray[_loc1_].position);
               ContentList[_loc2_][3].text = rangArray[_loc1_].catchTimes.toString();
               ContentList[_loc2_][4].text = rangArray[_loc1_].catchRate.toString() + "%";
               CatchBtnList[_loc2_].visible = false;
               if(rangArray[_loc1_].isReCalled)
               {
                  ContentList[_loc2_][5].visible = true;
               }
               else
               {
                  ContentList[_loc2_][5].visible = false;
                  if(rangArray[_loc1_].position < 4 && rangArray[_loc1_].position > 1)
                  {
                     CatchBtnList[_loc2_].visible = true;
                  }
               }
            }
            else
            {
               ContentList[_loc2_][0].visible = false;
            }
            _loc2_++;
         }
         officeArray = DetectionTheftControl.getInstance().spyArrayArray;
         if(officeArray && officeArray[0])
         {
            m_mcControl.visible = true;
            m_txtName.text = officeArray[0][1];
            m_txtOrigin.text = "(" + officeArray[0][2] + "任命至" + DetectionTheftControl.getInstance().getNation(officeArray[0][3]) + "）";
         }
         else
         {
            m_mcControl.visible = false;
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

