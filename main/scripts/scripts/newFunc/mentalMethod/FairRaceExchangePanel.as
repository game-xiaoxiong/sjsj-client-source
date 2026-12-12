package newFunc.mentalMethod
{
   import flash.events.MouseEvent;
   import newFunc.fairRace.FairRaceControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class FairRaceExchangePanel extends CommonWindow
   {
      
      private var m_grid1:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_pd:int;
      
      private var m_id:int;
      
      private var m_iconId:int;
      
      private var m_total:int;
      
      private var m_need:int;
      
      private var m_exchangeNum:int;
      
      public function FairRaceExchangePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"]);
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
         if(m_pd < m_need)
         {
            PromptControl.getInstance().autoDestroyText("竞技积分不足");
            return;
         }
         var _loc2_:int = int(this.m_input.text);
         if(_loc2_ > m_total - m_exchangeNum)
         {
            PromptControl.getInstance().autoDestroyText("该奖励限兑" + m_total + "次");
            return;
         }
         FairRaceControl.getInstance().requestShopItem(m_id,_loc2_);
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
         resourceName = "FairCompetition";
         mainViewClass = "SJ_ShopExchange_Mc";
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
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         this.m_input.setTextWithDispatch("1");
         if(m_pd >= m_need)
         {
            _loc2_ = (m_total - m_exchangeNum) * m_need;
            _loc3_ = m_total - m_exchangeNum;
            _loc1_ = m_pd / m_need;
            if(_loc3_ > _loc1_)
            {
               m_input.limitMaxNum = _loc1_;
            }
            else
            {
               m_input.limitMaxNum = _loc3_;
            }
         }
         m_grid1.addOrUpdateIconByPropId(m_iconId);
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         this.m_pd = param1;
         this.m_id = param2;
         this.m_iconId = param3;
         this.m_total = param4;
         this.m_exchangeNum = param5;
         this.m_need = param6;
      }
   }
}

