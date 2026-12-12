package func.fixGun
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.events.MouseEvent;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class FixGunCommitPanel extends CommonWindow
   {
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_id:int;
      
      private var m_own:int;
      
      private var m_iconId:int;
      
      private var m_exchangeId:int;
      
      private var m_rewardId:int;
      
      private var m_rewardNum:int;
      
      private var m_needNum:int;
      
      private var m_exchangeNum:int;
      
      private var m_limit:int;
      
      private var m_quality:int;
      
      private var m_exchangeData:DongzhuoExchangeData;
      
      public function FixGunCommitPanel()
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
         if(m_own < m_needNum)
         {
            PromptControl.getInstance().autoDestroyText("数量不足");
            return;
         }
         var _loc2_:int = int(this.m_input.text);
         if(_loc2_ > m_limit - m_exchangeNum)
         {
            PromptControl.getInstance().autoDestroyText("该奖励限兑" + m_limit + "次");
            return;
         }
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("数量不足");
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("ADD_EXCHANGENUM",_loc2_));
         Global.g_LocalEvents.dispatchEvent(new GameEvent("ADD_EXCHANGE",m_id));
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
         resourceName = "DriveYearBeast";
         mainViewClass = "SJ_FixGunExchange_MC";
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
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         if(m_own >= m_needNum)
         {
            _loc3_ = (m_limit - m_exchangeNum) * m_needNum;
            _loc4_ = m_limit - m_exchangeNum;
            _loc2_ = m_own / m_needNum;
            if(_loc4_ > _loc2_)
            {
               m_input.limitMaxNum = _loc2_;
            }
            else
            {
               m_input.limitMaxNum = _loc4_;
            }
         }
         var _loc1_:PropBaseData = GameData.g_propList.getProp(m_rewardId);
         _loc1_.curHeapNum = 1;
         _loc1_.quality = m_quality;
         m_grid1.addOrUpdateIcon(_loc1_);
         m_grid1.setForceIconText(m_rewardNum);
         this.m_input.setTextWithDispatch("1");
      }
      
      public function setData(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int, param7:int) : void
      {
         m_id = param1;
         m_own = param2;
         m_iconId = param3[0][0];
         m_needNum = param3[0][1];
         m_rewardId = param4[0][0];
         m_rewardNum = param4[0][1];
         m_exchangeNum = param5;
         m_limit = param6;
         m_quality = param7;
      }
   }
}

