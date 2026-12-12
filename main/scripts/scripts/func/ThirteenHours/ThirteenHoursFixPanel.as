package func.ThirteenHours
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class ThirteenHoursFixPanel extends CommonWindow
   {
      
      private var m_gridCost:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_inputCount:F_limitNumberInput;
      
      private var m_txtCurProgress:TextField;
      
      private var m_rewardMallList:Array;
      
      public function ThirteenHoursFixPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_gridCost = new F_absGrid(0,m_mainView["fla_grid1"]);
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("AUTUMN_HARVEST_FRUIT");
         m_rewardMallList = String(_loc1_["Param3"]).split(",");
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onNumberButtonClick);
         m_nextPageBtn.addEventListener("click",onNumberButtonClick);
         m_btnSure = new F_button(m_mainView["fla_btnCompose"]);
         m_btnSure.addEventListener("click",onSure);
         m_inputCount = new F_limitNumberInput(m_mainView["fla_textPageNum"]);
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         ThirteenHoursControl.getInstance()._isShow = true;
         var _loc2_:int = int(this.m_inputCount.text);
         AutumnHarvestFruitSend.requestAutumnHarvestFruit(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ThirteenHoursPanel";
         mainViewClass = "SJ_ThirteenHours_Compose";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         ThirteenHoursControl.getInstance()._isShow = false;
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
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_inputCount.text);
         switch(param1.target)
         {
            case this.m_nextPageBtn:
               _loc2_ += 1;
               break;
            case this.m_prePageBtn:
               _loc2_--;
         }
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         this.m_inputCount.setTextWithDispatch(String(_loc2_));
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[0]);
         var _loc2_:Array = ThirteenHoursControl.getInstance().m_materialArr;
         if(_loc2_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc1_.id == _loc2_[_loc3_][0])
               {
                  _loc1_.curHeapNum = _loc2_[_loc3_][1];
               }
               _loc3_++;
            }
         }
         m_gridCost.addOrUpdateIcon(_loc1_);
         this.m_inputCount.limitMaxNum = _loc1_.curHeapNum;
         this.m_inputCount.setTextWithDispatch("1");
      }
   }
}

