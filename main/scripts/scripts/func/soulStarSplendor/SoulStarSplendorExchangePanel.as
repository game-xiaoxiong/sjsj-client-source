package func.soulStarSplendor
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class SoulStarSplendorExchangePanel extends CommonWindow
   {
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_pd:PropBaseData;
      
      private var m_target:PropBaseData;
      
      private var m_exchange:int = 2;
      
      public function SoulStarSplendorExchangePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_mainView["fla_grid2"]);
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
         if(this.m_pd.curHeapNum < m_exchange * _loc2_)
         {
            PromptControl.getInstance().autoDestroyText(this.m_pd + "数量不足");
            return;
         }
         SoulStarSplendorSend.requestSoulStarSplendorExchange(this.m_pd.itemId,_loc2_);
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
         var _loc3_:int = int(this.m_input.text);
         m_grid1.setForceIconText(this.m_pd.curHeapNum + "/" + _loc3_ * m_exchange);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulStarSplendor";
         mainViewClass = "SoulStarSplendorExchangePanel";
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
         m_exchange = SoulStarSplendorControl.getInstance().soulStarSplendorNormalItemExchange;
         m_target = GameData.g_propList.getProp(SoulStarSplendorControl.getInstance().soulStarSplendorNormalItem);
         m_grid1.addOrUpdateIcon(this.m_pd);
         m_grid2.addOrUpdateIcon(m_target);
         m_grid1.setForceIconText(this.m_pd.curHeapNum + "/" + m_exchange);
         this.m_input.setTextWithDispatch("1");
         m_input.limitMaxNum = m_pd.curHeapNum / m_exchange;
      }
      
      public function setData(param1:PropBaseData) : void
      {
         this.m_pd = param1;
      }
   }
}

