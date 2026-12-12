package ui.social.relation
{
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.masterApprentice.MasterApprenticeSend;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class BatchGiveGiftPanel extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_roleId:int;
      
      private var m_pd:PropBaseData;
      
      public function BatchGiveGiftPanel()
      {
         super();
      }
      
      public function setData(param1:PropBaseData, param2:int) : void
      {
         this.m_pd = param1;
         this.m_roleId = param2;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = -13;
         m_mainView.y = 10;
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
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
         MasterApprenticeSend.sendAddIntimacyItem(this.m_roleId,this.m_pd.itemId,_loc2_);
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
         resourceName = "Friend_Res";
         mainViewClass = "SJ_BatchGiveGift_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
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
         if(!m_mainView)
         {
            return;
         }
         m_grid.addOrUpdateIcon(this.m_pd);
         this.m_input.setTextWithDispatch("1");
         m_input.limitMaxNum = this.m_pd.curHeapNum;
      }
   }
}

