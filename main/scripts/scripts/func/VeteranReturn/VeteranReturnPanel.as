package func.VeteranReturn
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public class VeteranReturnPanel extends CommonWindow
   {
      
      private var m_txtTime:TextField;
      
      private var m_txtNum:TextField;
      
      private var m_barDay:F_tabBar;
      
      private var m_btnReward:F_button;
      
      private var m_currentPage:int = 1;
      
      private var m_mc1Arr:Array;
      
      private var m_mc2Arr:Array;
      
      private var taskList:Array;
      
      private var rewardNum:int;
      
      private var nowDay:int;
      
      private var m_gridSelectSoul:F_absGrid;
      
      private var m_taskVec:Vector.<VeteranReturnTaskGrid>;
      
      private var m_btnShop:SimpleButton;
      
      private var m_btnMall:SimpleButton;
      
      private var m_mcBar:MovieClip;
      
      private var m_txtProgress:F_label;
      
      private var m_tabList:Array = [];
      
      private var m_btnDayPre:SimpleButton;
      
      private var m_btnDayNext:SimpleButton;
      
      private var m_dayCurPage:int = 1;
      
      private var m_dayMaxPage:int = 2;
      
      private var m_dayPageSize:int = 7;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_txtPage:F_label;
      
      private var m_selectDay:int = 0;
      
      private var m_taskList:Array = [];
      
      public function VeteranReturnPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:SimpleButton = null;
         var _loc3_:int = 0;
         var _loc2_:VeteranReturnTaskGrid = null;
         _loc3_ = 0;
         super.abs_initChildrenName();
         m_mainView.x = 140;
         m_mainView.y = 50;
         m_txtTime = m_mainView["fla_textTime"];
         m_txtNum = m_mainView["fla_textNum"];
         m_barDay = new F_tabBar();
         m_gridSelectSoul = new F_absGrid(0,m_mainView["fla_gridSelectSoul"]);
         _loc3_ = 0;
         while(_loc3_ < 14)
         {
            _loc1_ = m_mainView["fla_mcDayPage"]["fla_btn" + _loc3_];
            m_barDay.pushSimpleBtn(_loc1_);
            m_tabList.push(_loc1_);
            _loc3_++;
         }
         m_barDay.addEventListener("itemClick",onItemClick);
         m_btnShop = this.m_mainView["fla_btnShop"];
         m_btnShop.addEventListener("click",onShopClick);
         m_btnMall = this.m_mainView["fla_btnMall"];
         m_btnMall.addEventListener("click",onShopClick);
         m_mcBar = this.m_mainView["fla_mcBar"];
         m_mcBar.gotoAndStop(0);
         m_txtProgress = new F_label(this.m_mainView["fla_txtProgress"]);
         m_txtProgress.text = "";
         m_mc1Arr = [];
         taskList = [];
         this.m_taskVec = new Vector.<VeteranReturnTaskGrid>();
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = new VeteranReturnTaskGrid(_loc3_,m_mainView["fla_mcTask" + _loc3_]);
            this.m_taskVec.push(_loc2_);
            _loc3_++;
         }
         var _loc4_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc4_["fla_btnPageUp"];
         m_btnNextPage = _loc4_["fla_btnPageDown"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPage = new F_label(_loc4_["fla_textPage"]);
         m_btnDayPre = this.m_mainView["fla_mcDayPage"]["fla_btnDayLast"];
         m_btnDayNext = this.m_mainView["fla_mcDayPage"]["fla_btnDayNext"];
         m_btnDayPre.addEventListener("click",onDayPrePage);
         m_btnDayNext.addEventListener("click",onDayNextPage);
         Global.g_LocalEvents.addEventListener("player_veteran_return_change",veteranReturnUpdate);
      }
      
      public function veteranReturnUpdate(param1:LocalEvent = null) : void
      {
         this.update();
      }
      
      private function onDayPrePage(param1:MouseEvent) : void
      {
         if(this.m_dayCurPage > 1)
         {
            this.m_dayCurPage--;
            refreshDayPage();
         }
      }
      
      private function onDayNextPage(param1:MouseEvent) : void
      {
         if(this.m_dayCurPage < this.m_dayMaxPage)
         {
            this.m_dayCurPage++;
            refreshDayPage();
         }
      }
      
      public function refreshDayPage() : void
      {
         this.refreshDayView();
         this.m_btnDayPre.filters = null;
         this.m_btnDayNext.filters = null;
         if(this.m_dayCurPage == 1)
         {
            this.m_btnDayPre.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(this.m_dayCurPage == this.m_dayMaxPage)
         {
            this.m_btnDayNext.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function refreshDayView() : void
      {
         var _loc1_:SimpleButton = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_dayCurPage - 1) * this.m_dayPageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_tabList.length)
         {
            _loc1_ = this.m_tabList[_loc3_];
            _loc1_.visible = _loc3_ >= _loc2_ && _loc3_ < _loc2_ + this.m_dayPageSize;
            _loc3_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPage.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc4_:VeteranReturnTaskGrid = null;
         var _loc1_:Object = null;
         var _loc2_:Number = NaN;
         var _loc5_:int = 0;
         var _loc3_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc4_ = this.m_taskVec[_loc5_];
            _loc1_ = this.m_taskList[_loc3_ + _loc5_];
            _loc4_.setData(_loc1_);
            _loc5_++;
         }
      }
      
      private function onShopClick(param1:MouseEvent) : void
      {
         VeteranReturnControl.getInstance().openShopPanel();
      }
      
      private function onRaward(param1:MouseEvent) : void
      {
         if(rewardNum == 3)
         {
            VeteranReturnSend.requestVeteranReturnReward(m_currentPage);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未完成今日任务");
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_selectDay = this.m_barDay.selectIndex;
         this.updateTask();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "VeteranReturn";
         mainViewClass = "VeteranReturn_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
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
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      public function updateTask() : void
      {
         m_taskList = VeteranReturnControl.getInstance().getTaskDay(this.m_selectDay - 1);
         var _loc1_:int = int(m_taskList.length);
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = _loc1_ / this.m_pageSize + 1;
         }
         if(this.m_curPage == 0)
         {
            this.m_curPage = 1;
         }
         if(this.m_curPage > this.m_maxPage)
         {
            this.m_curPage = this.m_maxPage;
         }
         this.refreshPage();
      }
      
      public function updateDay() : void
      {
         if(this.m_selectDay == 0)
         {
            this.m_barDay.selectIndex = 1;
         }
         this.refreshDayPage();
      }
      
      public function updateScorePoint() : void
      {
         var _loc1_:int = VeteranReturnControl.getInstance().scorePoint;
         if(_loc1_ > 30)
         {
            _loc1_ = 30;
         }
         m_txtProgress.text = _loc1_ + "/" + 30;
         this.m_mcBar.gotoAndStop(Math.floor(_loc1_ / 30 * 100));
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         nowDay = VeteranReturnControl.getInstance().day;
         _loc2_ = 1;
         while(_loc2_ <= 14)
         {
            if(VeteranReturnControl.getInstance().day >= _loc2_)
            {
               m_barDay.setButtonGrey(_loc2_,false);
            }
            else
            {
               m_barDay.setButtonGrey(_loc2_,true);
            }
            _loc2_++;
         }
         m_txtTime.text = (31 - nowDay).toString();
         var _loc1_:int = VeteranReturnControl.getInstance().soulId;
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc1_);
         _loc3_.curHeapNum = 1;
         m_gridSelectSoul.addOrUpdateIcon(_loc3_);
         this.updateDay();
         this.updateTask();
         this.updateScorePoint();
      }
   }
}

