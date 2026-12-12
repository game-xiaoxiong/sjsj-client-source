package newFunc.detectionTheft
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class DetectionTheftCluePanel extends CommonWindow
   {
      
      private var m_mcPage:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var NUM_COUNT:int = 5;
      
      private var clueList:Array;
      
      public function DetectionTheftCluePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:TextField = null;
         var _loc2_:MovieClip = null;
         var _loc1_:TextField = null;
         var _loc6_:TextField = null;
         super.abs_initChildrenName();
         m_mcPage = m_mainView["fla_mcPage"];
         m_prePageBtn = new F_button(m_mcPage["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mcPage["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_mcPage["fla_textPageNum"]);
         clueList = [];
         _loc5_ = 0;
         while(_loc5_ < NUM_COUNT)
         {
            _loc3_ = m_mainView["fla_item" + _loc5_];
            _loc4_ = m_mainView["fla_item" + _loc5_]["fla_txtDetectiveName"];
            _loc2_ = m_mainView["fla_item" + _loc5_]["fla_mcState"];
            _loc1_ = m_mainView["fla_item" + _loc5_]["fla_txtClue"];
            _loc6_ = m_mainView["fla_item" + _loc5_]["fla_txtOrigin"];
            clueList.push([_loc3_,_loc4_,_loc2_,_loc1_,_loc6_]);
            _loc5_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DetectionTheft";
         mainViewClass = "DetectionTheft_Clue_Mc";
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
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = DetectionTheftControl.getInstance().clueArray;
         if(_loc1_)
         {
            m_maxPage = (_loc1_.length + NUM_COUNT - 1) / NUM_COUNT;
         }
         _loc3_ = 0;
         while(_loc3_ < NUM_COUNT)
         {
            _loc2_ = (m_curPage - 1) * NUM_COUNT + _loc3_;
            if(_loc1_ && _loc1_[_loc2_])
            {
               clueList[_loc3_][0].visible = true;
               clueList[_loc3_][1].text = "侦侯" + _loc1_[_loc2_][0] + "号";
               clueList[_loc3_][2].gotoAndStop(_loc1_[_loc2_][1]);
               clueList[_loc3_][3].text = _loc1_[_loc2_][2];
               clueList[_loc3_][4].text = _loc1_[_loc2_][3];
            }
            else
            {
               clueList[_loc3_][0].visible = false;
            }
            _loc3_++;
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

