package func.stormSoonCome
{
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class StormSoonCommitPanel extends CommonWindow
   {
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_own:int;
      
      private var m_own1:int;
      
      private var m_costArr:Array;
      
      private var m_costArr1:Array;
      
      private var m_iconId:int;
      
      private var m_iconId1:int;
      
      private var m_exchangeId:int;
      
      private var m_packReward:PackRewardConfigDataItem;
      
      private var m_needNum:int;
      
      private var m_needNum1:int;
      
      private var m_exchangeNum:int;
      
      private var m_limit:int;
      
      private var m_exchangeData:StormSoonExchangeData;
      
      public function StormSoonCommitPanel()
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
         ZhenZhangLiaoSend.requestExchange(m_exchangeData.exchangeId,_loc2_);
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
         resourceName = "ZhenZhangLiao";
         mainViewClass = "SJ_ZhenZhangLiaoExchange_MC";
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
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_iconId = m_costArr[0];
         m_needNum = m_costArr[1];
         m_own = StormSoonComeControl.getInstance().getResNum(m_iconId);
         m_exchangeNum = StormSoonComeControl.getInstance().getExchangeNumber(m_exchangeId);
         var _loc5_:int = m_limit - m_exchangeNum;
         var _loc2_:int = m_own / m_needNum;
         if(m_costArr && m_costArr1)
         {
            m_iconId1 = m_costArr1[0];
            m_needNum1 = m_costArr1[1];
            m_own1 = StormSoonComeControl.getInstance().getResNum(m_iconId1);
            _loc3_ = m_own1 / m_needNum1;
            if(m_own >= m_needNum && m_own1 >= m_needNum1)
            {
               if(_loc3_ >= _loc2_)
               {
                  _loc1_ = _loc2_;
               }
               else
               {
                  _loc1_ = _loc3_;
               }
               if(_loc5_ > _loc1_)
               {
                  m_input.limitMaxNum = _loc1_;
               }
               else
               {
                  m_input.limitMaxNum = _loc5_;
               }
            }
         }
         else if(m_own >= m_needNum)
         {
            if(_loc5_ > _loc2_)
            {
               m_input.limitMaxNum = _loc2_;
            }
            else
            {
               m_input.limitMaxNum = _loc5_;
            }
         }
         var _loc4_:PropBaseData = m_exchangeData.rewardArr[0];
         m_grid1.addOrUpdateIcon(_loc4_);
         this.m_input.setTextWithDispatch("1");
      }
      
      public function setData(param1:StormSoonExchangeData) : void
      {
         m_exchangeData = param1;
         m_costArr = param1.costArr[0];
         m_costArr1 = param1.costArr[1];
         m_limit = param1.limit;
         m_exchangeId = param1.exchangeId;
      }
   }
}

