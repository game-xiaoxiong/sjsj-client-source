package func.destinyTrial
{
   import cfg.Global;
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.friendData.FriendRoleData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.destinyTrial.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import wx.collections.ArrayCollection;
   
   public class DestinyTrialPanel extends CommonWindow
   {
      
      private static var EXP_ITEM:int = 30613;
      
      private var m_mcInfo:MovieClip;
      
      private var m_txtLvl:F_label;
      
      private var m_txtNeedExp:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_btnGetExp:SimpleButton;
      
      private var m_progressBar:MovieClip;
      
      private var m_expItem:F_absGrid;
      
      private var m_btnUseExp:SimpleButton;
      
      private var m_mcBigReward:MovieClip;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_btnLevelUp:SimpleButton;
      
      private var m_btnReward:SimpleButton;
      
      private var m_vecBigReward:Vector.<F_absGrid>;
      
      private var m_mcOpenFlag:MovieClip;
      
      private var m_btnReset:SimpleButton;
      
      private var m_mcReset:MovieClip;
      
      private var m_mcTask:MovieClip;
      
      private var m_vecTaskBtn:Vector.<F_button>;
      
      private var m_vecRedPoint:Vector.<MovieClip>;
      
      private var m_taskDataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_socialDataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_taskListPanel:TaskListPanel;
      
      private var m_socialListPanel:SocialListPanel;
      
      private var m_taskList:Array = [];
      
      private var m_taskType:int = 1;
      
      private var m_socialList:Array = [];
      
      private var m_mcLvlReward:MovieClip;
      
      private var m_lvlDataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_lvlRewardListPanel:LvlRewardListPanel;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_btnOneKey:SimpleButton;
      
      private var m_expPd:PropBaseData;
      
      private var m_own:int;
      
      public function DestinyTrialPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         m_mcInfo = m_mainView["fla_mcBase"] as MovieClip;
         m_txtLvl = new F_label(m_mcInfo["fla_txtLvl"]);
         m_txtNeedExp = new F_label(m_mcInfo["fla_txtNext"]);
         m_txtProgress = new F_label(m_mcInfo["fla_txtProgress"]);
         m_txtTime = new F_label(m_mcInfo["fla_txtTime"]);
         m_btnUseExp = m_mcInfo["fla_btnUse"] as SimpleButton;
         m_expItem = new F_absGrid(1,m_mcInfo["fla_mcEXP"]);
         m_expPd = GameData.g_propList.getProp(EXP_ITEM);
         m_expItem.addOrUpdateIcon(m_expPd);
         m_progressBar = m_mcInfo["fla_mcBar"];
         m_progressBar.gotoAndStop(0);
         m_mcBigReward = m_mainView["fla_mcBigReward"] as MovieClip;
         m_mcOpenFlag = m_mcBigReward["fla_mcOpenFlag"] as MovieClip;
         m_mcOpenFlag.visible = false;
         m_btnOpen = m_mcBigReward["fla_btnOpen"] as SimpleButton;
         m_btnLevelUp = m_mcBigReward["fla_btnLevelUp"] as SimpleButton;
         m_btnLevelUp.visible = false;
         m_btnReward = m_mcBigReward["fla_btnBigReward"] as SimpleButton;
         m_vecBigReward = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 6)
         {
            _loc2_ = new F_absGrid(_loc1_,m_mcBigReward["fla_bigReward" + _loc1_]);
            m_vecBigReward.push(_loc2_);
            _loc1_++;
         }
         m_btnReset = m_mcBigReward["fla_btnReset"] as SimpleButton;
         m_btnReset.visible = false;
         m_mcReset = m_mcBigReward["fla_mcReset"] as MovieClip;
         m_mcReset.visible = false;
         m_mcTask = m_mainView["fla_mcTask"] as MovieClip;
         m_vecTaskBtn = new Vector.<F_button>();
         m_vecRedPoint = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            if(_loc1_ == 4)
            {
               (m_mcTask["fla_btnTask" + _loc1_] as SimpleButton).visible = false;
            }
            m_vecTaskBtn.push(new F_button(m_mcTask["fla_btnTask" + _loc1_]));
            if(_loc1_ < 4)
            {
               m_vecRedPoint.push(m_mcTask["fla_mcRedPoints" + _loc1_]);
               m_vecRedPoint[_loc1_ - 1].visible = false;
            }
            _loc1_++;
         }
         m_mcLvlReward = m_mainView["fla_mcLevelReward"] as MovieClip;
         m_btnOneKey = m_mcLvlReward["fla_btnOneKey"] as SimpleButton;
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1.完成试炼任务可领取试炼经验用于升级，最高50级，达到50级后不会再提升经验和等级；\n2. 到达不同的试炼等级可以领取对应的奖励，开启珍藏试炼可以领取更多丰厚的奖励；\n3. 开启珍藏试炼可以额外开启周签到经验任务，并赠送价值340元宝的试炼经验包。\n4. 珍藏试炼奖励全部领取后，可购买试炼卡进行重置珍藏试炼奖励（重置珍藏试炼不赠送试炼经验包）";
         initTaskList();
         initSocialList();
         initLevelRewardList();
         RegisterEvent();
      }
      
      private function initLevelRewardList() : void
      {
         m_lvlRewardListPanel = new LvlRewardListPanel(m_mcLvlReward["fla_mcRewardList"]["fla_mcOutputLayer"],m_mcLvlReward["fla_mcRewardList"]["fla_mcScroll"]);
         m_lvlRewardListPanel.visible = true;
         m_lvlRewardListPanel.itemRenderer = new LvlRewardRender();
      }
      
      private function initTaskList() : void
      {
         m_taskListPanel = new TaskListPanel(m_mcTask["fla_mcTaskList"]["fla_mcOutputLayer"],m_mcTask["fla_mcTaskList"]["fla_mcScroll"]);
         m_taskListPanel.visible = true;
         m_taskListPanel.itemRenderer = new TrialTaskRender();
      }
      
      private function initSocialList() : void
      {
         m_socialListPanel = new SocialListPanel(m_mcTask["fla_mcSocialList"]["fla_mcOutputLayer"],m_mcTask["fla_mcSocialList"]["fla_mcScroll"],m_mcTask["fla_mcSocialList"]);
         m_socialListPanel.visible = true;
         m_socialListPanel.itemRenderer = new TrialSocialRender();
         (m_mcTask["fla_mcSocialList"] as MovieClip).visible = false;
      }
      
      public function refreshSocialPage() : void
      {
      }
      
      public function updateSocialRenderItem(param1:int) : void
      {
         var _loc3_:FriendRoleData = null;
         var _loc4_:int = 0;
         var _loc2_:Array = GameData.g_friendList.values();
         _loc4_ = 0;
         while(_loc4_ < m_socialList.length)
         {
            _loc3_ = m_socialList[_loc4_];
            if(_loc3_ && _loc3_.id == param1)
            {
               _loc3_.helpStatus = DestinyTrialControl.getInstance().checkSocialStatus(_loc3_.id);
               break;
            }
            _loc4_++;
         }
         if(_loc3_ && DestinyTrialControl.getInstance().socialRender)
         {
            DestinyTrialControl.getInstance().socialRender.updateAchInfo(_loc3_);
         }
      }
      
      public function updateSocialList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:FriendRoleData = null;
         var _loc3_:int = 0;
         m_socialDataProvider.removeAllItem();
         m_socialList = GameData.g_friendList.values();
         _loc3_ = 0;
         while(_loc3_ < m_socialList.length)
         {
            _loc2_ = m_socialList[_loc3_];
            if(_loc2_)
            {
               _loc2_.helpStatus = DestinyTrialControl.getInstance().checkSocialStatus(_loc2_.id);
            }
            _loc3_++;
         }
         m_socialList.sort(compare);
         _loc1_ = 0;
         while(_loc1_ < m_socialList.length)
         {
            if((m_socialList[_loc1_] as FriendRoleData).id > 0)
            {
               m_socialDataProvider.addItem(m_socialList[_loc1_]);
            }
            _loc1_++;
         }
         m_socialListPanel.dataProvider = m_socialDataProvider;
      }
      
      private function compare(param1:FriendRoleData, param2:FriendRoleData) : int
      {
         if(param1.helpStatus == param2.helpStatus)
         {
            if(param1.online == param2.online)
            {
               return param1.id - param2.id;
            }
            return param2.online - param1.online;
         }
         return param2.helpStatus - param1.helpStatus;
      }
      
      public function refreshSocialData() : void
      {
         m_socialListPanel.refreshData();
      }
      
      public function updateTaskList() : void
      {
         var _loc1_:int = 0;
         m_taskDataProvider.removeAllItem();
         m_taskList = DestinyTrialControl.getInstance().getTaskByGroup(m_taskType);
         _loc1_ = 0;
         while(_loc1_ < m_taskList.length)
         {
            m_taskDataProvider.addItem(m_taskList[_loc1_]);
            _loc1_++;
         }
         m_taskListPanel.dataProvider = m_taskDataProvider;
      }
      
      public function updateLvlRewardList() : void
      {
         var _loc1_:int = 0;
         m_lvlDataProvider.removeAllItem();
         var _loc2_:Array = DestinyTrialControl.getInstance().getLvlRewardList();
         m_lvlRewardListPanel.dataProvider = m_lvlDataProvider;
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            m_lvlRewardListPanel.dataProvider.addItem(_loc2_[_loc1_]);
            _loc1_++;
         }
      }
      
      public function updateBigReward() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<PropBaseData> = DestinyTrialControl.getInstance().rareBigRewardList;
         _loc2_ = 0;
         while(_loc2_ < m_vecBigReward.length)
         {
            if(_loc1_[_loc2_])
            {
               m_vecBigReward[_loc2_].addOrUpdateIcon(_loc1_[_loc2_]);
            }
            _loc2_++;
         }
      }
      
      public function updateBaseInfo() : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         this.m_txtLvl.text = DestinyTrialControl.getInstance().currLvl.toString();
         var _loc1_:int = DestinyTrialControl.getInstance().getLevelExp(DestinyTrialControl.getInstance().currLvl + 1);
         _loc5_ = 0;
         var _loc2_:int = DestinyTrialControl.getInstance().getLevelExp(DestinyTrialControl.getInstance().currLvl);
         if(_loc1_ == 0)
         {
            this.m_txtNeedExp.text = "当前已达到最大等级";
            this.m_txtProgress.text = "满级";
            this.m_progressBar.gotoAndStop(100);
         }
         else
         {
            _loc5_ = _loc1_ - _loc2_;
            _loc3_ = _loc5_ - DestinyTrialControl.getInstance().currExp;
            this.m_txtNeedExp.text = "距离下一等级还有" + _loc3_ + "点经验";
            this.m_txtProgress.text = DestinyTrialControl.getInstance().currExp + "/" + _loc5_;
            _loc6_ = Math.floor(DestinyTrialControl.getInstance().currExp * 100 / _loc5_);
            this.m_progressBar.gotoAndStop(_loc6_);
         }
         var _loc4_:Object = DestinyTrialControl.getInstance().destinyTrialCfg;
         var _loc8_:Date = new Date(DestinyTrialControl.getInstance().startTime * 1000);
         var _loc7_:Date = new Date(DestinyTrialControl.getInstance().endTime * 1000);
         this.m_txtTime.text = "试炼时间：" + (_loc8_.month + 1).toString() + "月" + _loc8_.date.toString() + "日" + "-" + (_loc7_.month + 1).toString() + "月" + _loc7_.date.toString() + "日";
         this.m_mcOpenFlag.visible = DestinyTrialControl.getInstance().openType == 1;
         this.m_btnOpen.visible = DestinyTrialControl.getInstance().openType == 0;
         this.m_btnLevelUp.visible = false;
      }
      
      private function RegisterEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_vecTaskBtn.length)
         {
            m_vecTaskBtn[_loc1_].index = _loc1_ + 1;
            m_vecTaskBtn[_loc1_].addEventListener("click",OnTaskBtnClicked);
            _loc1_++;
         }
         m_btnUseExp.addEventListener("click",useExpClickHandler);
         m_btnOpen.addEventListener("click",getOpenClickHandler);
         m_btnLevelUp.addEventListener("click",levelUpClickHandler);
         m_btnReward.addEventListener("click",getPreviewClickHandler);
         m_btnOneKey.addEventListener("click",oneKeyClickHandler);
         m_btnReset.addEventListener("click",oneResetClickHandler);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         m_own = DataBackpackControl.getInstance().getCountBySubType(EXP_ITEM);
         if(m_own == 0)
         {
            this.m_expItem.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_expItem.content.filters = null;
         }
         this.m_expPd.curHeapNum = m_own;
         this.m_expItem.addOrUpdateIcon(this.m_expPd);
      }
      
      private function OnTaskBtnClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchTask(_loc2_.index);
      }
      
      public function switchTask(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecTaskBtn)
         {
            _loc2_.selected = false;
         }
         m_vecTaskBtn[param1 - 1].selected = true;
         this.m_taskType = param1;
         if(param1 == 4)
         {
            DestinyTrialControl.getInstance().refreshAllSocialRender = true;
            DestinyTrialControl.getInstance().socialRender = null;
         }
         else
         {
            updateTaskList();
         }
         (m_mcTask["fla_mcTaskList"] as MovieClip).visible = param1 != 4;
         (m_mcTask["fla_mcSocialList"] as MovieClip).visible = param1 == 4;
      }
      
      private function useExpClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:MallData = null;
         if(this.m_own > 0)
         {
            _loc2_ = GameData.g_goodsList.getItemsById(this.m_expPd.itemId);
            if(_loc2_)
            {
               if(DestinyTrialControl.getInstance().getLevelExp(DestinyTrialControl.getInstance().currLvl + 1) == 0)
               {
                  PromptControl.getInstance().autoDestroyText("当前等级已满");
                  return;
               }
               DataBackpackControl.getInstance().useProp(_loc2_);
            }
         }
         else
         {
            _loc3_ = MallDataControl.getInstance().getMallDataByIdAndMoney(EXP_ITEM,3);
            if(!_loc3_)
            {
               PromptControl.getInstance().autoDestroyText("商品配置不存在");
               return;
            }
            if(DestinyTrialControl.getInstance().getLevelExp(DestinyTrialControl.getInstance().currLvl + 1) == 0)
            {
               PromptControl.getInstance().autoDestroyText("当前等级已满");
               return;
            }
            ShopControl.getInstance().openBuyWindow(_loc3_.prop,2,0,_loc3_,true);
         }
      }
      
      private function getExpClickHandler(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      private function levelUpClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = DestinyTrialControl.getInstance().getLevelUpCost();
         if(MoneyControl.getInstance().gold < _loc2_)
         {
            PromptControl.getInstance().autoDestroyText("元宝不足");
            return;
         }
         var _loc4_:String = "";
         _loc4_ = "是否花费" + _loc2_ + "元宝升级为高级开启，马上获得5个试炼经验包（价值340元宝）和价值388元宝大礼包？";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",4);
         _loc3_.yesLabel = "确定";
         _loc3_.noLabel = "取消";
         _loc3_.yesCallBack = doLevelUp;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doLevelUp() : void
      {
         Send.sendLevelUpDestinyTrial();
      }
      
      private function oneResetClickHandler(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc3_:int = 0;
         var _loc2_:Array = DestinyTrialControl.getInstance().lvlRewardList[1];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_] == 1)
            {
               _loc3_ += 1;
            }
            _loc4_++;
         }
         if(_loc3_ >= 50)
         {
            DestinyTrialControl.getInstance().openRestPanel();
         }
         else
         {
            _loc6_ = "珍藏试炼奖励需全部领取完成才可重置";
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"系统提示",4);
            _loc5_.yesLabel = "确定";
            _loc5_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
      }
      
      private function getOpenClickHandler(param1:MouseEvent) : void
      {
         DestinyTrialControl.getInstance().openBuyPanel();
      }
      
      private function getPreviewClickHandler(param1:MouseEvent) : void
      {
         DestinyTrialControl.getInstance().openDestinyTrialOpen();
      }
      
      private function oneKeyClickHandler(param1:MouseEvent) : void
      {
         if(!DestinyTrialControl.getInstance().hasLevelRewardGet)
         {
            PromptControl.getInstance().autoDestroyText("当前没有试炼奖励可领取");
            return;
         }
         var _loc2_:int = int(DateManage.getInstance().getCheckedNowTime().time);
         Send.sendGetDestinyTrialExchange(0,0);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DestinyTrial_RES";
         mainViewClass = "SJ_DestinyTrialMain";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         Update();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         Update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         Update();
      }
      
      public function Update() : void
      {
         var _loc1_:int = 0;
         if(m_mainView)
         {
            updateBaseInfo();
            if(this.m_taskType != 4)
            {
               updateTaskList();
            }
            updateLvlRewardList();
            updateBigReward();
            this.switchTask(this.m_taskType);
            if(DestinyTrialControl.getInstance().currId > 1)
            {
            }
            onItemUpdate(null);
            redPointCount = 0;
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               m_vecRedPoint[_loc1_].visible = this.showRedPoint(_loc1_ + 1);
               _loc1_++;
            }
            SpecialRewardControl.getInstance().updateCount(41,redPointCount);
            m_btnReset.visible = DestinyTrialControl.getInstance().openType > 0 && DestinyTrialControl.getInstance().isResetReward == 0;
            m_mcReset.visible = DestinyTrialControl.getInstance().isResetReward;
         }
      }
      
      private function showRedPoint(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = DestinyTrialControl.getInstance().getTaskByGroup(param1);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(DestinyTrialControl.getInstance().getTaskRewardStatus(_loc3_[_loc2_]) == 2)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
   }
}

