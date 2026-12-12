package newFunc.weekActivityLimit
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class LimitBuyExchangePanel extends CommonWindow
   {
      
      private var m_mallIndex:int;
      
      private var m_pos:int;
      
      private var m_exchangeNum:int;
      
      private var m_limit:int;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      public function LimitBuyExchangePanel()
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
         var _loc3_:int = int(this.m_input.text);
         var _loc2_:int = this.m_limit - this.m_exchangeNum;
         if(_loc3_ > _loc2_)
         {
            PromptControl.getInstance().autoDestroyText("该礼包限购" + this.m_limit + "次");
            return;
         }
         WeekActivityLimitSend.requestBuyLimit(m_pos,m_mallIndex,_loc3_);
         this.hide();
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
         resourceName = "WeekActivityLimit";
         mainViewClass = "SJ_WeekActivityBuy_MC";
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
         var _loc1_:MallData = null;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = MallDataControl.getInstance().getMallDataByIndex(this.m_mallIndex);
         var _loc2_:PropBaseData = _loc1_.prop;
         m_grid1.addOrUpdateIcon(_loc2_);
         m_input.limitMaxNum = int(this.m_limit - this.m_exchangeNum);
         this.m_input.setTextWithDispatch("1");
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.m_mallIndex = param1;
         this.m_pos = param2;
         this.m_limit = param3;
         this.m_exchangeNum = param4;
      }
   }
}

