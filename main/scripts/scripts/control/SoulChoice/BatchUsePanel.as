package control.SoulChoice
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class BatchUsePanel extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      public function BatchUsePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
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
         var _loc2_:Array = null;
         if(SoulChoiceControl.getInstance().m_selectId != 1)
         {
            Send.useSoulChoose(SoulChoiceControl.getInstance().m_batchItem.index,int(this.m_input.text),SoulChoiceControl.getInstance().m_selectId);
            SoulChoiceControl.getInstance().closeSelectPanel();
         }
         else
         {
            _loc2_ = [];
            _loc2_.push(SoulChoiceControl.getInstance().m_batchItem);
            _loc2_.push(int(this.m_input.text));
            _loc2_.push(SoulChoiceControl.getInstance().m_batchItem.turnValue);
            Global.g_LocalEvents.dispatchEvent(new GameEvent("BATCH_USE",_loc2_));
         }
         SoulChoiceControl.getInstance().closeBatchUsePanel();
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
         resourceName = "SoulChoicePanel";
         mainViewClass = "SJ_BatchUsePanel";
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
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:PropBaseData = SoulChoiceControl.getInstance().m_batchItem;
         m_grid.addOrUpdateIcon(_loc1_);
         if(_loc1_.curHeapNum >= 10)
         {
            this.m_input.setTextWithDispatch("10");
         }
         else
         {
            this.m_input.setTextWithDispatch(_loc1_.curHeapNum.toString());
         }
         m_input.limitMaxNum = _loc1_.curHeapNum;
      }
   }
}

