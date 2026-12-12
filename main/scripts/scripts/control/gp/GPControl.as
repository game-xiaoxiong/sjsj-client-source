package control.gp
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.gp.GPCardData;
   import data.gp.GPData;
   import data.gp.GPLevelData;
   import data.gp.OneGPCardData;
   import data.propData.ChatGoods;
   import data.vip.VipData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import event.ParameterEvent;
   import flash.events.Event;
   import func.GPTimeOver.GPTimeOverControl;
   import func.gradualOpen.GradualOpenModule;
   import func.mission.MissionModule;
   import module.ModuleWithProgressBar;
   import net.protocol.chat.Send;
   import net.protocol.vip.Send;
   import ui.mainUI.MainUIContorl;
   import ui.prompt.PromptControl;
   import ui.uiLoad.UILoadControl;
   import ui.vip.GPInformPanel;
   import ui.vip.GPNewPanel;
   import ui.vip.GPQuickLevelUpPanel;
   import ui.vip.GPQuickPayPanel;
   import ui.vip.GPRightPreview;
   import ui.vip.GPTimeOverView;
   import ui.vip.PromptMsgRenewVIP;
   
   public class GPControl extends ModuleWithProgressBar
   {
      
      private static var g_instance:GPControl;
      
      public static const GP_MAX_LEVEL:int = 12;
      
      private var m_openRewardStatusArr:Array = [];
      
      private var m_loadComplete:Boolean = false;
      
      private var m_tobeOpen:Boolean = false;
      
      private var m_quickPayTobeOpen:Boolean = false;
      
      private var m_quickLevelUpTobeOpen:Boolean = false;
      
      private var m_panel:GPNewPanel;
      
      private var m_config:GPData;
      
      private var m_cardConfig:GPCardData;
      
      private var m_quickPayPanel:GPQuickPayPanel;
      
      private var m_quickLevelUpPanel:GPQuickLevelUpPanel;
      
      private var m_myGPData:VipData;
      
      private var m_preLevel:int;
      
      private var m_beforeBuyState:int;
      
      private var m_beforeBuyLevel:int;
      
      private var m_buyType:int;
      
      private var m_GPInformPanel:GPInformPanel;
      
      private var m_InformPanelstate:int;
      
      private var m_InformPanelTobeOpen:Boolean = false;
      
      private var m_firstGet:Boolean = true;
      
      private var m_GPTalk:int;
      
      private var m_hasAnnounceGPStop:Boolean;
      
      private var m_hasAnnounceGPAboutStop:Boolean;
      
      private var m_gpTimeOverPanel:GPTimeOverView;
      
      private var m_gpTimeOverTobeOpen:Boolean;
      
      private var m_gpTimeOverType:Boolean;
      
      private var m_selectedGpLevel:int;
      
      public function GPControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("GPControl是单例");
         }
         m_config = GPData.getInstance();
         m_cardConfig = new GPCardData();
         m_myGPData = new VipData();
         m_myGPData.vipDays = GameData.me.vipDays;
         m_myGPData.vipLevel = GameData.me.vipLevel;
         m_preLevel = GameData.me.vipLevel;
         m_myGPData.vipStatus = GameData.me.vipStatus;
         m_myGPData.vipPower = GameData.me.vipPower;
         m_myGPData.vipBrooding = GameData.me.vipBrooding;
         Global.g_LocalEvents.addEventListener("TO_BECOME_GP_EVENT",onToBecomeGP);
         Global.g_LocalEvents.addEventListener("TO_QUICK_LEVEL_UP",onQuickLevelUp);
         Global.g_LocalEvents.addEventListener("TO_SHOW_MY_RIGHT",onShowMyRight);
         Global.g_LocalEvents.addEventListener("CLICK_BUY",onClickBuy);
         Global.g_LocalEvents.addEventListener("GET_WEEK_REWARD",clickToGetWeekReward);
         Global.g_LocalEvents.addEventListener("GET_DAY_REWARD",clickToGetDayReward);
         Global.g_LocalEvents.addEventListener("VIP_LV_CHANGED",onVipLevelChanged);
         Global.g_LocalEvents.addEventListener("VIP_STATUS_CHANGED",onVipStatusChanged);
         Global.g_LocalEvents.addEventListener("CLICK_GP_TALK",onClickGPTalk);
      }
      
      public static function getInstance() : GPControl
      {
         if(!g_instance)
         {
            g_instance = new GPControl();
         }
         return g_instance;
      }
      
      public function set openRewardStatusArr(param1:Array) : void
      {
         m_openRewardStatusArr = param1;
      }
      
      public function get openRewardStatusArr() : Array
      {
         return m_openRewardStatusArr;
      }
      
      public function get selectedGpLevel() : int
      {
         return m_selectedGpLevel;
      }
      
      public function set selectedGpLevel(param1:int) : void
      {
         m_selectedGpLevel = param1;
      }
      
      private function onClickGPTalk(param1:VipEvent) : void
      {
         if(this.m_GPTalk > 2)
         {
            if(this.myGPData.vipLevel > 0)
            {
               this.openQuickLevelUpPanel();
            }
            else
            {
               this.openQuickPayPanel();
            }
         }
         else
         {
            this.openPanel();
         }
      }
      
      private function onShowMyRight(param1:VipEvent) : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.readyToUpdateWhenMainData();
         }
         else
         {
            this.openPanel();
         }
         this.closeQuickPayPanel();
         this.closeQuickLevelUpPanel();
      }
      
      private function onVipLevelChanged(param1:LocalEvent) : void
      {
         if(this.m_myGPData.vipLevel != GameData.me.vipLevel)
         {
            this.m_myGPData.vipLevel = GameData.me.vipLevel;
            if(m_preLevel == 0)
            {
               m_preLevel = GameData.me.vipLevel;
            }
            reset();
            Global.g_LocalEvents.dispatchEvent(new VipEvent("LevelUpdate"));
         }
      }
      
      private function onVipStatusChanged(param1:LocalEvent) : void
      {
         if(this.m_myGPData.vipStatus != GameData.me.vipStatus)
         {
            this.m_myGPData.vipStatus = GameData.me.vipStatus;
            reset();
            Global.g_LocalEvents.dispatchEvent(new VipEvent("StatusUpdate"));
         }
      }
      
      private function clickToGetWeekReward(param1:Event) : void
      {
         net.protocol.vip.Send.sendGetWeekReward();
      }
      
      private function clickToGetDayReward(param1:Event) : void
      {
         net.protocol.vip.Send.sendGetDayReward();
      }
      
      private function onClickBuy(param1:ParameterEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1.Parameter is Array)
         {
            _loc2_ = int(param1.Parameter[0]);
            _loc3_ = int(param1.Parameter[1]);
         }
         else
         {
            _loc2_ = int(param1.Parameter);
         }
         this.hintToConfirmBuy(_loc2_,_loc3_);
      }
      
      public function hintToConfirmBuy(param1:int, param2:int = 0) : void
      {
         var _loc3_:int = 0;
         var _loc5_:OneGPCardData = this.m_cardConfig.getGPCardData(param1);
         if(param2 == 4)
         {
            _loc3_ = param1;
         }
         var _loc4_:int = int(_loc5_.gold);
         if(_loc4_ > MoneyControl.getInstance().gold)
         {
            HintTextControl.getInstance().showMsgById(903,PayJs.ShowPayView);
            return;
         }
         var _loc6_:ReChargePromptMsg = new ReChargePromptMsg();
         _loc6_.iRule = param2;
         _loc6_.contain = param1;
         PromptWindowControl.getInstance().prompt(_loc6_);
         this.saveBeforeGPInfo();
      }
      
      public function saveBeforeGPInfo() : void
      {
         m_beforeBuyState = this.myGPData.vipStatus;
         m_beforeBuyLevel = this.myGPData.vipLevel;
      }
      
      private function onChargeOK() : void
      {
         PayJs.ShowPayView();
      }
      
      private function onChargeCancel() : void
      {
      }
      
      private function onToBecomeGP(param1:VipEvent) : void
      {
         this.openQuickPayPanel();
      }
      
      private function onQuickLevelUp(param1:VipEvent) : void
      {
         this.openQuickLevelUpPanel();
      }
      
      public function startLoading() : void
      {
         m_barType = 2;
         this.loadSwf("GPIntroduce_TimeOut",false);
         this.loadSwf("GPIntroduce_GPPanel",false);
         this.loadSwf("GPPanel",true);
         trace("开始加载GP资源");
      }
      
      public function requestBuyGP(param1:int) : void
      {
         this.m_buyType = param1;
         net.protocol.vip.Send.sendBuyVip(param1);
      }
      
      private function openGPInformPanel(param1:int = 0) : void
      {
         if(param1 != 0)
         {
            this.m_InformPanelstate = param1;
         }
         if(!this.complete)
         {
            this.startLoading();
            m_InformPanelTobeOpen = true;
         }
         else
         {
            m_InformPanelTobeOpen = false;
            if(!m_GPInformPanel)
            {
               m_GPInformPanel = new GPInformPanel();
            }
            m_GPInformPanel.state = m_InformPanelstate;
            m_GPInformPanel.reset();
            m_GPInformPanel.show();
         }
      }
      
      public function openQuickPayPanel() : void
      {
         if(!this.m_loadComplete)
         {
            m_quickPayTobeOpen = true;
            this.startLoading();
         }
         else
         {
            m_quickPayTobeOpen = false;
            if(!this.m_quickPayPanel)
            {
               this.m_quickPayPanel = new GPQuickPayPanel();
            }
            this.m_quickPayPanel.show();
            m_quickPayPanel.x = 373;
            m_quickPayPanel.y = 68;
            Global.g_LocalEvents.addEventListener("CLOSE_QUICK_PAY_PANEL",onCloseQuickPayPanel);
         }
      }
      
      public function openQuickLevelUpPanel() : void
      {
         if(!this.m_loadComplete)
         {
            m_quickLevelUpTobeOpen = true;
            this.startLoading();
         }
         else
         {
            m_quickLevelUpTobeOpen = false;
            if(!this.m_quickLevelUpPanel)
            {
               this.m_quickLevelUpPanel = new GPQuickLevelUpPanel();
            }
            this.m_quickLevelUpPanel.show();
            m_quickLevelUpPanel.x = 373;
            m_quickLevelUpPanel.y = 68;
            m_quickLevelUpPanel.reset();
            Global.g_LocalEvents.addEventListener("CLOSE_QUICK_LEVEL_UP_PANEL",onCloseQuickLevelUpPanel);
         }
      }
      
      public function openGPTimeOverPanel(param1:Boolean = false) : void
      {
         if(!this.m_loadComplete)
         {
            m_gpTimeOverTobeOpen = true;
            m_gpTimeOverType = param1;
            startLoading();
         }
         else
         {
            m_gpTimeOverTobeOpen = false;
            GPRightPreview.getInstance().readyToUpdateWhenMainData(2,param1);
            GPRightPreview.getInstance().show();
         }
      }
      
      public function closeQuickPayPanel() : void
      {
         if(this.m_quickPayPanel)
         {
            this.m_quickPayPanel.hide();
         }
      }
      
      public function closeQuickLevelUpPanel() : void
      {
         if(this.m_quickLevelUpPanel)
         {
            this.m_quickLevelUpPanel.hide();
         }
      }
      
      private function onCloseQuickLevelUpPanel(param1:VipEvent) : void
      {
         this.closeQuickLevelUpPanel();
      }
      
      private function onCloseQuickPayPanel(param1:VipEvent) : void
      {
         this.closeQuickPayPanel();
      }
      
      override public function openPanel() : void
      {
         if(this.m_loadComplete)
         {
            MainUIContorl.getInstance().showGPTalk(0);
            GradualOpenModule.getInstance().setPreOpenVisible(false,m_panel);
            MissionModule.getInstance().openOrCloseTaskList(false,m_panel);
            this.m_panel.show();
            this.m_panel.readyToUpdateWhenMainData();
            this.m_panel.addEventListener("close",onClose);
            MissionModule.getInstance().openOrCloseTaskList(false);
            GradualOpenModule.getInstance().setPreOpenVisible(false);
         }
         else
         {
            m_tobeOpen = true;
            this.startLoading();
         }
      }
      
      override public function closePanel() : void
      {
         if(this.m_panel)
         {
            this.m_panel.hide();
            this.m_panel.removeEventListener("close",onClose);
         }
      }
      
      public function vipStatus() : int
      {
         return GameData.me.vipStatus;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         trace("加载GP资源完毕：");
         UILoadControl.getInstance().onComplete(this);
         this.m_loadComplete = true;
         m_panel = new GPNewPanel();
         if(m_tobeOpen)
         {
            this.openPanel();
         }
         if(m_quickPayTobeOpen)
         {
            this.openQuickPayPanel();
         }
         if(m_quickLevelUpTobeOpen)
         {
            this.openQuickLevelUpPanel();
         }
         if(m_InformPanelTobeOpen)
         {
            this.openGPInformPanel();
         }
         if(m_gpTimeOverTobeOpen)
         {
            this.openGPTimeOverPanel(m_gpTimeOverType);
         }
      }
      
      public function get complete() : Boolean
      {
         return this.m_loadComplete;
      }
      
      private function onClose(param1:Event) : void
      {
         this.closePanel();
      }
      
      public function getGPLevelData(param1:int) : GPLevelData
      {
         return this.m_config.getGPLevelData(param1);
      }
      
      public function getGPIcon(param1:int, param2:int = 0) : String
      {
         if(param1 == 101)
         {
            param1 = 0;
         }
         if(param2 == 0)
         {
            return "newInterface_vip_icon" + param1;
         }
         return "Fla_Icon_GP" + param1 + "_Png";
      }
      
      public function getMyGPIcon(param1:int = 0) : String
      {
         return getGPIcon(this.m_myGPData.vipLevel,param1);
      }
      
      public function receiveGPInfo(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : void
      {
         var _loc8_:int = 0;
         m_myGPData.vipLevel = param2;
         m_myGPData.vipStatus = param1;
         m_myGPData.vipPower = param3;
         m_myGPData.vipBrooding = param4;
         GameData.me.vipStatus = param1;
         GameData.me.vipLevel = param2;
         GameData.me.vipPower = param3;
         GameData.me.vipBrooding = param4;
         m_myGPData.hasYearCard = param5 == 1;
         m_myGPData.hasGetWeekReward = param6 == 1;
         m_myGPData.hasGetDayReward = param7 == 1;
         if(m_preLevel == 0)
         {
            m_preLevel = param2;
         }
         reset();
         if(this.m_firstGet)
         {
            m_firstGet = false;
            _loc8_ = 10;
            if(m_myGPData.hasYearCard)
            {
               _loc8_ = 15;
            }
            if(this.IAmGP)
            {
               m_GPTalk = 0;
               if(!m_myGPData.hasGetWeekReward)
               {
                  this.m_GPTalk = 1;
               }
               else if(!m_myGPData.hasGetDayReward)
               {
                  this.m_GPTalk = 2;
               }
               else if(this.myGPData.vipDays <= 3)
               {
                  this.m_GPTalk = this.myGPData.vipDays + 2;
               }
               MainUIContorl.getInstance().showGPTalk(m_GPTalk);
            }
         }
         Global.g_LocalEvents.dispatchEvent(new VipEvent("PowerUpdate"));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("StatusUpdate"));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("DaysUpdate"));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("LevelUpdate"));
      }
      
      public function receiveWeekReward(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功！");
               this.m_myGPData.hasGetWeekReward = true;
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包已满，无法领取！");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你已经领取过了，下周再来吧！");
               this.m_myGPData.hasGetWeekReward = true;
         }
         reset();
      }
      
      public function receiveDayReward(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功！");
               this.m_myGPData.hasGetDayReward = true;
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你已经领取过了，明天再来吧！");
               this.m_myGPData.hasGetDayReward = true;
         }
         reset();
      }
      
      public function getCardData(param1:int) : OneGPCardData
      {
         return this.m_cardConfig.getGPCardData(param1);
      }
      
      public function get myGPData() : VipData
      {
         return this.m_myGPData;
      }
      
      public function receiveBuyGPResult(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ChatGoods = null;
         if(param1 == 0)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent("StatusUpdate"));
            if(m_beforeBuyLevel != this.myGPData.vipLevel)
            {
               this.openGPInformPanel(1);
            }
            else
            {
               this.openGPInformPanel(2);
            }
            closeQuickPayPanel();
            closeQuickLevelUpPanel();
            reset();
            _loc3_ = 0;
            switch(this.m_buyType - 1)
            {
               case 0:
                  _loc3_ = 3401;
                  break;
               case 1:
                  _loc3_ = 3402;
                  break;
               case 2:
                  _loc3_ = 3403;
                  break;
               case 3:
                  _loc3_ = 3404;
            }
            if(_loc3_ != 0)
            {
               _loc2_ = new ChatGoods();
               net.protocol.chat.Send.sendTextMsgItems(9,_loc3_,_loc2_);
            }
         }
         else if(param1 == 1)
         {
         }
      }
      
      public function receiveGPStop() : void
      {
         var _loc1_:PromptMsgRenewVIP = null;
         if(!m_hasAnnounceGPStop)
         {
            m_hasAnnounceGPStop = true;
            _loc1_ = new PromptMsgRenewVIP(1);
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         GameData.me.vipStatus = 2;
         this.m_myGPData.vipStatus = 2;
         reset();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("StatusUpdate"));
      }
      
      public function receiveGPAboutStop() : void
      {
         var _loc1_:PromptMsgRenewVIP = null;
         if(!m_hasAnnounceGPAboutStop)
         {
            m_hasAnnounceGPAboutStop = true;
            _loc1_ = new PromptMsgRenewVIP(0);
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      public function receiveGPReset() : void
      {
         GameData.me.vipStatus = 0;
         this.m_myGPData.vipStatus = 0;
         reset();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("StatusUpdate"));
      }
      
      public function receiveVipDays(param1:int) : void
      {
         GameData.me.vipDays = param1;
         this.m_myGPData.vipDays = param1;
         reset();
         GPTimeOverControl.getInstance().tryOpen();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("DaysUpdate"));
      }
      
      public function receiveVipLevel(param1:int) : void
      {
         m_myGPData.vipLevel = param1;
         GameData.me.vipLevel = param1;
         if(m_preLevel == 0)
         {
            m_preLevel = param1;
         }
         reset();
         this.openGPInformPanel(1);
         Global.g_LocalEvents.dispatchEvent(new VipEvent("LevelUpdate"));
      }
      
      public function receiveVipPower(param1:int) : void
      {
         GameData.me.vipPower = param1;
         this.m_myGPData.vipPower = param1;
         reset();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("PowerUpdate"));
      }
      
      public function reset() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.readyToUpdateWhenMainData();
         }
         if(this.m_quickLevelUpPanel && m_quickLevelUpPanel.isPopUp)
         {
            m_quickLevelUpPanel.reset();
         }
      }
      
      public function get preLevel() : int
      {
         return this.m_preLevel;
      }
      
      public function get IAmGP() : Boolean
      {
         return this.myGPData.vipStatus == 1 || this.myGPData.vipStatus == 3;
      }
      
      public function set buyType(param1:int) : void
      {
         m_buyType = param1;
      }
   }
}

