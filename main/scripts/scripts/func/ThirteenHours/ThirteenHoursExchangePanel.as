package func.ThirteenHours
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   import utils.StringUtil;
   
   public class ThirteenHoursExchangePanel extends CommonWindow
   {
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_list:Object;
      
      private var m_own:int;
      
      private var m_exchangeId:int;
      
      private var m_needNum:int;
      
      private var m_exchangeNum:int;
      
      private var m_limit:int;
      
      public function ThirteenHoursExchangePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_mainView["fla_grid2"]);
         m_grid2.visible = false;
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         m_btnSure = new F_button(m_mainView["fla_onSure"]);
         m_prePageBtn.addEventListener("click",onNumberButtonClick);
         m_nextPageBtn.addEventListener("click",onNumberButtonClick);
         m_btnSure.addEventListener("click",onSure);
         m_input = new F_limitNumberInput(m_mainView["fla_textPageNum"]);
         refresh();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExch(m_exchangeId,_loc2_);
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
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
         this.m_input.setTextWithDispatch(String(_loc2_));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ThirteenHoursPanel";
         mainViewClass = "SJ_ThirteenHours_Exchange";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.setFocus(true);
         refresh();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         this.setFocus(false);
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         this.m_input.sem_textocus(param1);
         this.m_input.setSelection(this.m_input.text.length,this.m_input.text.length);
      }
      
      public function refresh() : void
      {
         var _loc5_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc3_:Array = StringUtil.extractStringToArray(m_list["Cost"]);
         var _loc1_:Array = StringUtil.extractStringToArray(m_list["RewardList"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_loc1_[0]);
         _loc2_.curHeapNum = _loc1_[1];
         m_grid1.addOrUpdateIcon(_loc2_);
         m_exchangeId = m_list["ExchangeId"];
         m_needNum = _loc3_[1];
         m_limit = int(m_list["Limit"]);
         var _loc4_:Array = ThirteenHoursControl.getInstance().m_materialArr;
         if(_loc4_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               if(_loc3_[0] == _loc4_[_loc5_][0])
               {
                  m_own = _loc4_[_loc5_][1];
               }
               _loc5_++;
            }
         }
         var _loc7_:int = m_limit - m_exchangeNum;
         var _loc6_:int = m_own / m_needNum;
         if(_loc7_ > _loc6_)
         {
            m_input.limitMaxNum = _loc6_;
         }
         else
         {
            m_input.limitMaxNum = _loc7_;
         }
         this.m_input.setTextWithDispatch("1");
      }
      
      public function setData(param1:Object) : void
      {
         m_list = param1;
      }
   }
}

