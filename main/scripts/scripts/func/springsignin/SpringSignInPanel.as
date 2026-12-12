package func.springsignin
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.springsignin.SpringSignInSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class SpringSignInPanel extends CommonWindow
   {
      
      private var m_btnOpenExchange:F_button;
      
      private var m_panelTaskComp:TaskCompliPanel;
      
      private var m_callItemVec:Vector.<SpringTaskItem> = new Vector.<SpringTaskItem>();
      
      private var m_txtPage:F_label;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_progressMoney:F_progressBar;
      
      private var m_mcNowMoney:MovieClip;
      
      private var m_txtHarvest:F_label;
      
      private var m_signDayProgress:F_progressBar;
      
      private var m_signDayItems:Vector.<SignItem>;
      
      private var m_arrShowTask:Array = [];
      
      public function SpringSignInPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:* = null;
         var _loc5_:* = null;
         var _loc1_:* = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_btnOpenExchange = new F_button(m_mainView["fla_btnOpenExchange"]);
         m_btnOpenExchange.addEventListener("click",onOpenExchange);
         m_btnOpenExchange.enabled = false;
         var _loc3_:int = 0;
         m_panelTaskComp = new TaskCompliPanel(m_mainView["fla_mcStar"] as MovieClip);
         (m_mainView["fla_mcStar"] as MovieClip).visible = false;
         initTaskGold();
         initSignDay();
         updateSignInData();
         updateItemDate();
      }
      
      private function initSignDay() : void
      {
         var _loc1_:int = 0;
         m_signDayProgress = new F_progressBar(m_mainView["fla_mcProgressDay"]["fla_mcBar"]);
         m_signDayProgress.maxValue = 7;
         m_signDayItems = new Vector.<SignItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_signDayItems.push(new SignItem(_loc1_,m_mainView["fla_mcDay" + _loc1_]));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         this.moveable = false;
         resourceName = "SpringSignInUI";
         mainViewClass = "SJ_Spring_SignInUI";
      }
      
      override public function show() : void
      {
         super.show();
         updateSignInData();
         updateItemDate();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateSignInData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateSignInData();
         updateItemDate();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      private function onOpenExchange(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("你已经打开了王的宝藏");
      }
      
      public function updateSignInData() : void
      {
         var _loc1_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:* = null;
         var _loc8_:String = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(m_mainView == null)
         {
            return;
         }
         var _loc2_:int = SpringSignInData.instance.iSignInAllDay;
         _loc1_ = SpringSignInData.instance.getDayInfoByDay(_loc2_ + 1);
         if(_loc1_ != null)
         {
            _loc8_ = String(_loc1_.Des);
            _loc4_ = int(_loc1_.NeedDay);
            m_mainView["fla_txtAllSignInDay"].text = "" + _loc2_;
            m_mainView["fla_txtDes"].text = _loc8_ + "" + (_loc4_ - _loc2_) + "";
            if(SpringSignInData.instance.onSignInToday())
            {
               changeDayType(2);
            }
            else
            {
               changeDayType(1);
            }
         }
         else
         {
            changeDayType(0);
            m_mainView["fla_txtAllSignInDay"].text = "21";
            m_mainView["fla_txtDes"].text = "--";
         }
         m_signDayProgress.nowValue = _loc2_;
         updateReward();
         for each(var _loc7_:SignItem in m_signDayItems)
         {
            _loc7_.updateItem();
         }
      }
      
      private function updateReward() : void
      {
         if(m_mainView == null)
         {
            return;
         }
         var _loc1_:Array = SpringSignInData.instance.arrSignInState;
      }
      
      private function changeDayType(param1:int) : void
      {
         if(m_mainView == null)
         {
            return;
         }
         switch(param1 - 1)
         {
            case 0:
         }
      }
      
      private function onSignIn(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         SpringSignInSend.sendHandleRequest("set",SpringSignInData.instance.iSignInAllDay + 1);
      }
      
      private function initTaskGold() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SpringTaskItem = null;
         if(m_mainView == null)
         {
            return;
         }
         m_txtPage = new F_label(m_mainView["fla_txtPage"]);
         m_btnNextPage = m_mainView["fla_btnNextPage"];
         m_btnPrePage = m_mainView["fla_btnPrepage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtHarvest = new F_label(m_mainView["fla_txtHarvest"]);
         m_maxPage = 1;
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            _loc2_ = new SpringTaskItem(m_mainView["fla_mcItem" + _loc1_]);
            m_callItemVec.push(_loc2_);
            _loc1_++;
         }
         m_progressMoney = new F_progressBar(m_mainView["fla_mcMoney"]);
         m_mcNowMoney = m_mainView["fla_mcNowMoney"];
      }
      
      protected function onPrePage(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 1)
         {
            m_curPage = 1;
            return;
         }
         updateItemPage();
      }
      
      protected function onNextPage(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
            return;
         }
         updateItemPage();
      }
      
      private function updateItemPage() : void
      {
         var _loc1_:* = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = (m_curPage - 1) * 2 + _loc3_;
            if(_loc2_ >= 0 && _loc2_ < m_arrShowTask.length)
            {
               m_callItemVec[_loc3_].updateItemData(m_arrShowTask[_loc2_]);
            }
            else
            {
               m_callItemVec[_loc3_].updateItemData(null);
            }
            _loc3_++;
         }
         m_txtPage.text = m_curPage + "/" + m_maxPage;
      }
      
      public function updateItemDate() : void
      {
         if(m_mainView == null)
         {
            return;
         }
         m_arrShowTask = SpringSignInData.instance.getShowTask();
         m_mcNowMoney.visible = false;
         if(m_arrShowTask.length == 0)
         {
            m_panelTaskComp.updateComp(true);
            return;
         }
         m_panelTaskComp.updateComp(false);
         m_maxPage = Math.ceil(m_arrShowTask.length / 2);
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         updateItemPage();
         updateProgress();
         m_txtHarvest.text = SpringSignInData.instance.getHasGetRewardNum();
      }
      
      private function updateProgress() : void
      {
         m_mcNowMoney.visible = true;
         var _loc1_:Object = m_arrShowTask[m_arrShowTask.length - 1];
         if(_loc1_)
         {
            m_progressMoney.maxValue = int(_loc1_.Count);
            m_progressMoney.nowValue = SpringSignInData.instance.iGoldUseNum;
         }
         m_mcNowMoney["fla_txtNowMoney"].text = SpringSignInData.instance.iGoldUseNum.toString();
         m_mcNowMoney.x = 585 + 276 * m_progressMoney.nowValue / m_progressMoney.maxValue;
      }
   }
}

