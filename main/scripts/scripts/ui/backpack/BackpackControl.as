package ui.backpack
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.data.DataBackpackControl;
   import control.mouse.IMIMoveable;
   import control.mouse.icon.AbsIconMove;
   import control.prompt.PromptWindowControl;
   import control.prompt.message.PromptMsgThrowAwayItem;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import func.extendBag.ExtendBagModule;
   import func.kingdom.KingdomModule;
   import module.ModuleWithProgressBar;
   import module.StaticModule;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.shop.PromtMsgShopSell;
   
   public final class BackpackControl extends ModuleWithProgressBar
   {
      
      public static const ONE_PAGE_COUNT:int = 36;
      
      public static const ONEFB_PAGE_COUNT:int = 42;
      
      public static const MIN_PAGE:int = 4;
      
      private static var g_instance:BackpackControl;
      
      private var m_panel:PanelBackpack;
      
      private var m_split:WindowBackpackSplit;
      
      private var m_drop:WindowBackpackDrop;
      
      private var m_secPass:ViewSecPassDec;
      
      private var m_sell:WindowBackPackSell;
      
      private var m_curPage:int = 1;
      
      private const RECOUP_REWARD_LIST:Array = [[12058,1],[510101,20],[510102,20],[510103,20]];
      
      private var m_getWayPanel:GetWayPanel;
      
      public function BackpackControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
      }
      
      public static function getInstance() : BackpackControl
      {
         if(!g_instance)
         {
            g_instance = new BackpackControl();
         }
         return g_instance;
      }
      
      public function get curPage() : int
      {
         return m_curPage;
      }
      
      public function set curPage(param1:int) : void
      {
         m_curPage = param1;
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         loadSwf("BackPackPanel");
      }
      
      public function checkSellViewPop() : Boolean
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            return this.m_panel.checkSellHintPop();
         }
         return false;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         this.m_panel = new PanelBackpack();
         this.m_split = new WindowBackpackSplit();
         this.m_secPass = new ViewSecPassDec();
         m_sell = new WindowBackPackSell();
         if(m_isOpen)
         {
            openPanel();
         }
      }
      
      override public function openOrClosePanel() : void
      {
         super.openOrClosePanel();
         openOrCloseBackpack();
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         openPanelBackpack();
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         closePanelBackpack();
      }
      
      public function openOrCloseBackpack() : void
      {
         if(!m_isComplete)
         {
            openPanelBackpack();
            return;
         }
         if(this.m_panel.isPopUp)
         {
            this.closePanelBackpack();
         }
         else
         {
            this.openPanelBackpack();
         }
      }
      
      public function openPanelBackpack() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!m_isComplete)
         {
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(this.m_panel.isPopUp)
         {
            return;
         }
         this.m_panel.move(300,0);
         this.m_panel.show();
         this.m_panel.popInit();
         ExtendBagModule.getInstance().refresh();
         TweenControl.getInstance().addTween(this.m_panel);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_OPEN_BACKUP_PANEL"));
         KingdomModule.getInstance().repairLockSoulBug();
      }
      
      public function closePanelBackpack() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_panel.isPopUp)
         {
            TweenControl.getInstance().removeTween(this.m_panel);
            this.closeWindowSplit(true);
            this.m_panel.removeInit();
            this.m_panel.resetIndex();
            PopUpControl.removePopUp(this.m_panel);
         }
      }
      
      public function getIsOpen() : Boolean
      {
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function getBackpack() : PanelBackpack
      {
         return this.m_panel;
      }
      
      public function setIconMoveable(param1:int, param2:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:IMIMoveable = null;
         if(!m_isComplete)
         {
            return;
         }
         _loc5_ = this.m_panel.getGridIdByIndex(param1);
         _loc4_ = this.m_panel.getProp(param1);
         if(_loc4_)
         {
            _loc4_.move = param2;
            if(_loc5_ < 1 || _loc5_ > 36)
            {
               return;
            }
            _loc3_ = this.m_panel.getIMIMoveableByStation(_loc5_);
            if(_loc3_)
            {
               (_loc3_ as AbsIconMove).update(_loc4_);
               _loc3_.moveable = param2;
            }
         }
      }
      
      public function openWindowSell(param1:int) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         var _loc2_:PropBaseData = DataBackpackControl.getInstance().getProp(param1);
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.lockState == 1)
         {
            PromptControl.getInstance().autoDestroyText("禁武魂须遗忘所有技能才可丢弃");
            return;
         }
         if(_loc2_.lockState == 2)
         {
            PromptControl.getInstance().autoDestroyText("该武魂已被锁定在禁武魂上，请去将其取下再来");
            return;
         }
         if(_loc2_.lockState2 == 1)
         {
            PromptControl.getInstance().autoDestroyText("该武魂还在兵营里训练呢，快去将TA取出来吧");
            return;
         }
         if(_loc2_.practiceLock == 1)
         {
            PromptControl.getInstance().autoDestroyText("该武魂还处于修行锁定状态中");
            return;
         }
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            PromptControl.getInstance().autoDestroyText("算了，卖就卖吧，反正获取很容易");
         }
         if(!m_sell.isPopUp)
         {
            m_sell.show();
            m_sell.updateSellProp(param1);
            m_sell.move(360,182);
            this.updateTidyButtonDisabled();
         }
      }
      
      public function closeWindowSell() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_sell.isPopUp)
         {
            m_sell.hide();
         }
      }
      
      public function checkCanSell(param1:PropBaseData) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(param1.lockState == 1)
         {
            if(param1.veteranSoulLimitTime <= 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("禁武魂须遗忘所有技能才可丢弃");
               return false;
            }
         }
         else if(param1.lockState == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂已被锁定在禁武魂上，请去将其取下再来");
            return false;
         }
         if(param1.lockState2 == 1 || param1.lockState2 == 11)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂还在城池里训练或驻扎呢，快去将TA取出来吧");
            return false;
         }
         if(param1.practiceLock == 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂处于修行锁定状态中");
            return false;
         }
         if(param1.ItemKind1 == 1 && param1.ItemKind2 != 16 && GameData.g_goodsList.getCountByItemId(18380) < 1)
         {
            if(DataBackpackControl.getInstance().getCountBySubType(param1.itemId) <= 1 && param1.limitTimeStamp == 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("这是一件永久且唯一的时装，无法出售");
               return false;
            }
         }
         return true;
      }
      
      public function openWindowSplit(param1:int, param2:int) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!this.m_split.isPopUp)
         {
            m_split.show();
            this.m_split.updateSplitProp(param1,param2);
            this.m_split.popInit();
            this.m_split.move(360,182);
            this.updateTidyButtonDisabled();
         }
      }
      
      public function openWindowDrop(param1:int) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!this.m_drop.isPopUp)
         {
            m_drop.show();
            m_drop.updateDrop(param1);
            m_drop.popInit();
            m_drop.move(298,182);
            updateTidyButtonDisabled();
         }
      }
      
      public function openSecPass() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!this.m_secPass.isPopUp)
         {
            m_secPass.show();
            this.m_secPass.popInit();
            this.m_secPass.move(298,100);
            this.updateTidyButtonDisabled();
         }
      }
      
      public function closeWindowSplit(param1:Boolean) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_split.isPopUp)
         {
            if(param1)
            {
               this.m_split.resetMoveable();
            }
            this.m_split.removeInit();
            PopUpControl.removePopUp(this.m_split);
            this.updateTidyButtonEnabled();
         }
      }
      
      public function closeWindowDrop(param1:Boolean) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_drop.isPopUp)
         {
            if(param1)
            {
               this.m_drop.resetMoveable();
            }
            this.m_drop.removeInit();
            PopUpControl.removePopUp(this.m_drop);
            this.updateTidyButtonEnabled();
         }
      }
      
      public function closeSecPass() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(this.m_secPass.isPopUp)
         {
            this.m_secPass.removeInit();
            PopUpControl.removePopUp(this.m_secPass);
            this.updateTidyButtonEnabled();
         }
      }
      
      public function initSuitIcons() : void
      {
      }
      
      public function expandBackpack() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         this.m_panel.updateViewByExpand();
         if(this.m_panel.isPopUp)
         {
            this.m_panel.move(this.m_panel.x,(560 - this.m_panel.height) / 2 - 15);
         }
      }
      
      public function disabledExpand() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         this.m_panel.disabledExpandButton();
      }
      
      public function setExpandButtonVisible() : void
      {
      }
      
      public function tidyBackpack() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         m_panel.tidyBackpack();
      }
      
      public function updateTidyButtonEnabled() : void
      {
         this.updateButtonState(2,-1);
      }
      
      public function updateTidyButtonDisabled() : void
      {
         this.updateButtonState(2,1);
      }
      
      public function updateDropButtonEnabled() : void
      {
         this.updateButtonState(4,-1);
      }
      
      public function updateDropButtonDisabled() : void
      {
         this.updateButtonState(4,1);
      }
      
      public function updateSplitButtonEnabled() : void
      {
         this.updateButtonState(3,-1);
      }
      
      public function updateSplitButtonDisabled() : void
      {
         this.updateButtonState(3,1);
      }
      
      private function updateButtonState(param1:int, param2:int) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         switch(param1 - 1)
         {
            case 0:
               staticCFG.backpackUseState += param2;
               if(staticCFG.backpackUseState < 0)
               {
                  staticCFG.backpackUseState = 0;
               }
               break;
            case 1:
               staticCFG.backpackTidyState += param2;
               if(staticCFG.backpackTidyState < 0)
               {
                  staticCFG.backpackTidyState = 0;
               }
               break;
            case 2:
               staticCFG.backpackSplitState += param2;
               if(staticCFG.backpackSplitState < 0)
               {
                  staticCFG.backpackSplitState = 0;
               }
               break;
            case 3:
               staticCFG.backpackDropState += param2;
               if(staticCFG.backpackDropState < 0)
               {
                  staticCFG.backpackDropState = 0;
               }
         }
         if(this.m_panel.isPopUp)
         {
            this.m_panel.updateButtonState();
         }
      }
      
      public function closeRelatedWindowWhenUpdateProp() : void
      {
         this.closeWindowSplit(true);
         PromptWindowControl.getInstance().removePromptsByPromptMessage(PromptMsgThrowAwayItem);
         PromptWindowControl.getInstance().removePromptsByPromptMessage(PromtMsgShopSell);
      }
      
      public function initAllIcons(param1:Boolean) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            this.m_panel.initAllIcons(param1);
         }
      }
      
      public function upItemList() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         this.m_panel.upItemList();
      }
      
      public function rollBackPG() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         this.m_panel.rollBackPG();
      }
      
      public function getIndexByGridId(param1:int) : int
      {
         if(!m_isComplete)
         {
            return param1;
         }
         return this.m_panel.getIndexByGridId(param1);
      }
      
      public function updateIconByStations(param1:Array) : void
      {
         if(!m_isComplete)
         {
            return;
         }
         this.m_panel.updateIconByStations(param1);
      }
      
      public function showGrids() : void
      {
      }
      
      public function hideGrids() : void
      {
      }
      
      public function updateBackPack() : void
      {
         if(this.m_panel)
         {
            this.m_panel.updateBackpack();
         }
      }
      
      public function showHint(param1:int) : void
      {
         var _loc5_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         switch(param1)
         {
            case 0:
               _loc2_ = "猫猫们感谢你对我们犯错的支持与包容，小武将的努力是不会白费的。";
               _loc6_ = new PromptMsgCanCallBack(_loc2_,"道歉信",3);
               _loc6_.yesLabel = "收下啦";
               break;
            case 6:
               _loc2_ = "猫猫们感谢你对我们犯错的支持与包容，小武将的努力是不会白费的。";
               _loc6_ = new PromptMsgCanCallBack(_loc2_,"道歉信",3,StaticModule.BackPackModule.openOrClosePanel);
               _loc6_.yesLabel = "整理背包";
               _loc6_.tipContent = "背包已满，请整理背包后重新登录游戏";
               break;
            default:
               PromptControl.getInstance().debugText("申请补偿失败，错误码：" + param1);
               return;
         }
         _loc4_ = 0;
         while(_loc4_ < RECOUP_REWARD_LIST.length)
         {
            _loc5_ = RECOUP_REWARD_LIST[_loc4_];
            _loc3_ = GameData.g_propList.getProp(_loc5_[0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc5_[1];
               _loc6_.pustProp(_loc3_);
            }
            _loc4_++;
         }
         PromptWindowControl.getInstance().prompt(_loc6_);
      }
      
      public function showAlert(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_.getWayParam && _loc3_.getWayParam.length > 0)
         {
            if(!m_getWayPanel)
            {
               m_getWayPanel = new GetWayPanel();
            }
            if(!m_getWayPanel.isPopUp)
            {
               m_getWayPanel.show();
            }
            m_getWayPanel.showEnough = param2;
            m_getWayPanel.update(_loc3_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText(_loc3_.name + "数量不足");
         }
      }
   }
}

