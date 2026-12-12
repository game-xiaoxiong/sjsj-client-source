package ui.masterApprentice
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   
   public final class MasterApprenticePanel
   {
      
      private static const MAX_SCORE:int = 100;
      
      private static const REWARD_ID:Array = [30200,36,83,22291];
      
      private static const REWARD_COUNT:Array = [15000,6,5000,1];
      
      private static const REWARD_COUNT2:Array = [20000,10,5000,1];
      
      private var m_mainView:MovieClip;
      
      private var m_btnApply:F_button;
      
      private var m_btnMaster:F_button;
      
      private var m_btnApprentice:F_button;
      
      private var m_btnGetReward1:SimpleButton;
      
      private var m_btnGetReward2:SimpleButton;
      
      private var m_mcGetReward1:MovieClip;
      
      private var m_mcGetReward2:MovieClip;
      
      private var m_mcRewardTitle:MovieClip;
      
      private var m_bar:MovieClip;
      
      private var m_txtProgress:F_label;
      
      private var m_btnFinish:SimpleButton;
      
      private var m_mcTips:MovieClip;
      
      private var m_txtCDTime:F_label;
      
      private var m_txtPage:F_label;
      
      private var m_nex:F_button;
      
      private var m_pre:F_button;
      
      private var m_pageSize:int = 5;
      
      private var m_page:int = 0;
      
      private var m_maxPage:int = 0;
      
      private var m_mcTask:MovieClip;
      
      private var m_taskVec:Vector.<MasterApprenticeTaskGrid>;
      
      private var m_taskList:Array = [];
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_masterGrid:MasterApprenticeGrid;
      
      private var m_apprenticeVec:Vector.<MasterApprenticeGrid>;
      
      private var m_txtApprenticeCount:F_label;
      
      private var m_mcPackRed:MovieClip;
      
      private var m_btnPack:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_mcTitleTips:MovieClip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_finishCount:int;
      
      public function MasterApprenticePanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc6_:F_absGrid = null;
         var _loc5_:int = 0;
         var _loc3_:MasterApprenticeTaskGrid = null;
         _loc5_ = 0;
         var _loc4_:MasterApprenticeGrid = null;
         _loc5_ = 0;
         m_btnApply = new F_button(m_mainView["fla_btnApply"]);
         m_btnMaster = new F_button(m_mainView["fla_btnMaster"]);
         m_btnApprentice = new F_button(m_mainView["fla_btnApprentice"]);
         m_txtProgress = new F_label(m_mainView["fla_txtProgress"]);
         m_txtProgress.text = "0/100";
         m_btnFinish = m_mainView["fla_btnFinish"] as SimpleButton;
         m_btnFinish.visible = false;
         m_mcTips = m_mainView["fla_mctips"];
         m_mcTips.visible = false;
         m_mcTitleTips = m_mainView["fla_mcTitleTips"];
         m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_67") as MovieClip;
         m_mcTitle.y = -140;
         m_mcTitle.x = -63;
         m_mcTitleTips.addChild(m_mcTitle);
         m_mcTitleTips.visible = false;
         m_txtApprenticeCount = new F_label(m_mainView["fla_txtApprenticeCount"]);
         m_txtApprenticeCount.text = "0/5";
         m_btnPack = m_mainView["fla_btnPack"] as SimpleButton;
         m_mcPackRed = m_mainView["fla_mcPackRed"];
         m_mcPackRed.mouseChildren = false;
         m_mcPackRed.mouseEnabled = false;
         m_mcPackRed.visible = false;
         m_txtCDTime = new F_label(m_mainView["fla_txtTime"]);
         m_txtCDTime.visible = false;
         m_btnGetReward1 = m_mainView["fla_mcReward"]["fla_btnGet1"] as SimpleButton;
         m_btnGetReward2 = m_mainView["fla_mcReward"]["fla_btnGet2"] as SimpleButton;
         m_mcGetReward1 = m_mainView["fla_mcGetReward1"];
         m_mcGetReward2 = m_mainView["fla_mcGetReward2"];
         m_rewardVec = new Vector.<F_absGrid>();
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc6_ = new F_absGrid(_loc5_,m_mainView["fla_mcReward"]["fla_mcReward" + _loc5_]);
            _loc1_ = GameData.g_propList.getProp(REWARD_ID[_loc5_]);
            _loc1_.curHeapNum = REWARD_COUNT[_loc5_];
            _loc6_.addOrUpdateIcon(_loc1_);
            m_rewardVec.push(_loc6_);
            _loc5_++;
         }
         m_bar = m_mainView["fla_mcBar"];
         m_bar.gotoAndStop(0);
         m_mcRewardTitle = m_mainView["fla_mcTask"]["fla_mcRewardTitle"];
         m_mcRewardTitle.visible = true;
         m_mcTask = m_mainView["fla_mcTask"]["fla_mcTaskList"];
         m_nex = new F_button(m_mcTask["fla_btnNex"]);
         m_pre = new F_button(m_mcTask["fla_btnPre"]);
         m_txtPage = new F_label(m_mcTask["fla_textNum"]);
         this.m_taskVec = new Vector.<MasterApprenticeTaskGrid>();
         _loc5_ = 0;
         while(_loc5_ < m_pageSize)
         {
            _loc3_ = new MasterApprenticeTaskGrid(_loc5_,m_mcTask["fla_mcTask" + _loc5_]);
            this.m_taskVec.push(_loc3_);
            _loc5_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcInfo"];
         m_masterGrid = new MasterApprenticeGrid(0,_loc2_["fla_mcMaster"]);
         this.m_apprenticeVec = new Vector.<MasterApprenticeGrid>();
         _loc5_ = 0;
         while(_loc5_ < m_pageSize)
         {
            _loc4_ = new MasterApprenticeGrid(_loc5_,_loc2_["fla_mcApprentice" + _loc5_]);
            this.m_apprenticeVec.push(_loc4_);
            _loc5_++;
         }
         this.addEvent();
      }
      
      public function updateRewardState() : void
      {
         this.m_btnGetReward1.filters = null;
         this.m_btnGetReward2.filters = null;
         this.m_btnGetReward1.visible = MasterApprenticeControl.getInstance().getMasterReward != 2;
         this.m_btnGetReward2.visible = MasterApprenticeControl.getInstance().getApprenticeReward != 2;
         if(MasterApprenticeControl.getInstance().getMasterReward == 0)
         {
            this.m_btnGetReward1.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(MasterApprenticeControl.getInstance().getApprenticeReward == 0)
         {
            this.m_btnGetReward2.filters = ColorTool.FILTER_GREY_COLOR;
         }
         this.m_mcGetReward1.visible = MasterApprenticeControl.getInstance().getMasterReward == 2;
         this.m_mcGetReward2.visible = MasterApprenticeControl.getInstance().getApprenticeReward == 2;
         m_finishCount = MasterApprenticeControl.getInstance().getFinishAprenticeCount();
         this.m_txtApprenticeCount.text = m_finishCount + "/5";
         if(MasterApprenticeControl.getInstance().getTitleReward == 0 && m_finishCount == 5)
         {
            this.m_mcPackRed.visible = true;
         }
         else
         {
            this.m_mcPackRed.visible = false;
         }
      }
      
      private function addEvent() : void
      {
         m_btnApply.addEventListener("click",applyClick);
         m_btnMaster.addEventListener("click",masterClick);
         m_btnApprentice.addEventListener("click",apprenticeClick);
         m_btnGetReward1.addEventListener("click",getReward1Click);
         m_btnGetReward2.addEventListener("click",getReward2Click);
         m_nex.addEventListener("click",onNextPage);
         m_pre.addEventListener("click",onPrePage);
         m_btnFinish.addEventListener("click",onFinishClick);
         m_btnPack.addEventListener("click",onPackClick);
         m_btnPack.addEventListener("mouseOver",showTitle);
         m_btnPack.addEventListener("mouseOut",hideTitle);
      }
      
      private function showTitle(param1:MouseEvent) : void
      {
         this.m_mcTitleTips.visible = true;
      }
      
      private function hideTitle(param1:MouseEvent) : void
      {
         this.m_mcTitleTips.visible = false;
      }
      
      private function onPackClick(param1:MouseEvent) : void
      {
         if(MasterApprenticeControl.getInstance().getTitleReward == 1)
         {
            PromptControl.getInstance().autoDestroyText("已经领取该奖励");
            return;
         }
         if(m_finishCount < 5)
         {
            PromptControl.getInstance().autoDestroyText("出师徒弟数量未达成");
            return;
         }
         MasterApprenticeSend.requestGetReward(3);
      }
      
      private function onFinishClick(param1:MouseEvent) : void
      {
         if(MasterApprenticeControl.getInstance().totalProgress < 100)
         {
            PromptControl.getInstance().autoDestroyText("学分进度未满");
            return;
         }
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否确认要出师？（注意出师后，师徒任务将清空，奖励也无法获得）","提示",3);
         _loc2_.yesLabel = "确定";
         _loc2_.yesCallBack = doGraduation;
         _loc2_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function doGraduation() : void
      {
         MasterApprenticeSend.sendDoGraduation();
      }
      
      private function applyClick(param1:MouseEvent) : void
      {
         MasterApprenticeControl.getInstance().openApplyPanel();
      }
      
      private function masterClick(param1:MouseEvent) : void
      {
         MasterApprenticeControl.getInstance().openMasterPanel();
      }
      
      private function apprenticeClick(param1:MouseEvent) : void
      {
         MasterApprenticeControl.getInstance().openApprenticePanel();
      }
      
      private function getReward1Click(param1:MouseEvent) : void
      {
         if(MasterApprenticeControl.getInstance().getMasterReward == 0)
         {
            PromptControl.getInstance().autoDestroyText("未达到领取条件");
            return;
         }
         MasterApprenticeSend.requestGetReward(1);
      }
      
      private function getReward2Click(param1:MouseEvent) : void
      {
         if(MasterApprenticeControl.getInstance().getApprenticeReward == 0)
         {
            PromptControl.getInstance().autoDestroyText("未达到领取条件");
            return;
         }
         MasterApprenticeSend.requestGetReward(2);
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_page > 1)
         {
            this.m_page--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_page < this.m_maxPage)
         {
            this.m_page++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPage.text = this.m_page + "/" + this.m_maxPage;
         this.refreshTask();
      }
      
      private function refreshTask() : void
      {
         var _loc4_:MasterApprenticeTaskGrid = null;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_page - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_taskVec[_loc3_];
            _loc1_ = m_taskList[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateTasklist() : void
      {
         this.m_taskList = MasterApprenticeControl.getInstance().taskList;
         var _loc1_:int = int(m_taskList.length);
         this.m_maxPage = 0;
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_page = 0;
         }
         else
         {
            this.m_page = 1;
         }
         this.refreshPage();
         this.m_txtProgress.text = MasterApprenticeControl.getInstance().totalProgress + "/" + 100;
         this.m_bar.gotoAndStop(MasterApprenticeControl.getInstance().totalProgress);
      }
      
      public function updateInfo() : void
      {
         var _loc1_:MasterApprenticeData = null;
         var _loc7_:MasterApprenticeGrid = null;
         var _loc8_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:F_absGrid = null;
         var _loc6_:PropBaseData = null;
         m_masterGrid.setData(MasterApprenticeControl.getInstance().getMasterData());
         _loc4_ = 0;
         while(_loc4_ < this.m_apprenticeVec.length)
         {
            _loc7_ = this.m_apprenticeVec[_loc4_];
            _loc1_ = MasterApprenticeControl.getInstance().apprecticeList[_loc4_];
            if(_loc1_)
            {
               _loc8_ = _loc1_.isNew == 1;
            }
            _loc7_.setData(_loc1_);
            _loc4_++;
         }
         this.m_mcRewardTitle.visible = MasterApprenticeControl.getInstance().identity != 0;
         if(MasterApprenticeControl.getInstance().identity > 0)
         {
            this.m_mcRewardTitle.gotoAndStop(MasterApprenticeControl.getInstance().identity);
         }
         this.m_mcTips.visible = MasterApprenticeControl.getInstance().identity == 0;
         this.m_btnFinish.visible = MasterApprenticeControl.getInstance().identity == 1;
         this.m_mcTask.visible = MasterApprenticeControl.getInstance().identity != 0;
         var _loc9_:int = DateManage.getInstance().getCheckedNowTime().time / 1000;
         var _loc2_:int = MasterApprenticeControl.getInstance().cdTime - _loc9_;
         m_txtCDTime.visible = _loc2_ > 0;
         if(_loc2_ > 0)
         {
            this.m_txtCDTime.text = "收徒拜师冷却时间:" + DateManage.getInstance().getDistanceMinTimeStr1(_loc2_ * 1000);
         }
         _loc5_ = 0;
         while(_loc5_ < this.m_rewardVec.length)
         {
            _loc3_ = this.m_rewardVec[_loc5_];
            _loc6_ = _loc3_.Icon.absIconData as PropBaseData;
            if(_loc8_ || GameData.me.isNew == 1 && MasterApprenticeControl.getInstance().identity == 1)
            {
               _loc6_.curHeapNum = REWARD_COUNT2[_loc5_];
            }
            else
            {
               _loc6_.curHeapNum = REWARD_COUNT[_loc5_];
            }
            _loc3_.addOrUpdateIcon(_loc6_);
            _loc5_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

