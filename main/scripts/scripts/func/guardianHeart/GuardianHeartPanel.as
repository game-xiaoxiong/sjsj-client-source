package func.guardianHeart
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import control.gp.GPControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.drawlots.GirdItem;
   import net.protocol.mall.MallSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class GuardianHeartPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_mcRedPoint2:MovieClip;
      
      private var m_mcRedPoint3:MovieClip;
      
      private var m_mcRedPoint4:MovieClip;
      
      private var m_mcRedPointVec:Vector.<MovieClip>;
      
      private var m_mcPageTitle:MovieClip;
      
      private var m_ItemVec:Vector.<GuardianHeartSignItem>;
      
      private var m_gridVec1:Vector.<GirdItem>;
      
      private var m_gridVec2:Vector.<GuardianHeartSignItem>;
      
      private var m_gridVec3:Vector.<F_absGrid>;
      
      private var m_gridVec4:Vector.<GuardianHeartSignItem>;
      
      private var m_exchangeVec:Vector.<GuardianHeartLotteryItem>;
      
      private var m_txtDate:TextField;
      
      private var m_txtNeedDay:TextField;
      
      private var m_txtSignCount:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_btnGetTitle:SimpleButton;
      
      private var PROGRESS:Array = [];
      
      private var PROGRESS_FRAME:Array = [13,33,52,72,91,100];
      
      private var m_txtTotalWeekTime:TextField;
      
      private var m_txtTotalDayTime:TextField;
      
      private var m_mcTotalQiYuanCount:MovieClip;
      
      private var m_txtTotalQiYuanCount:TextField;
      
      private var m_btnQiYuan:SimpleButton;
      
      private var m_btnOpenGp:SimpleButton;
      
      private var m_cardTabBar:F_tabBar;
      
      private var m_currentCardPage:int;
      
      private var m_mcSelectTitle:MovieClip;
      
      private var m_btnOpenVec:Vector.<SimpleButton>;
      
      private var m_btnOpenStateList:Array = [0,0,0,0,0];
      
      private var m_txtOpenDate:TextField;
      
      public function GuardianHeartPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 369;
         m_mainView.y = 6;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_mc4 = m_mainView["fla_mcPage4"];
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint2 = m_mainView["fla_mcRedPoint2"];
         m_mcRedPoint2.visible = false;
         m_mcRedPoint3 = m_mainView["fla_mcRedPoint3"];
         m_mcRedPoint3.visible = false;
         m_mcRedPoint4 = m_mainView["fla_mcRedPoint4"];
         m_mcRedPoint4.visible = false;
         m_mcPageTitle = m_mainView["fla_mcPageTitle"];
         m_mcPageTitle.gotoAndStop(1);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_txtDate = m_mainView["fla_txtActivityTime"];
         this.initPage1();
         this.initPage2();
         this.initPage3();
         this.initPage4();
      }
      
      private function initPage1() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         m_ItemVec = new Vector.<GuardianHeartSignItem>();
         m_gridVec1 = new Vector.<GirdItem>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            if(_loc2_ < 4)
            {
               m_ItemVec.push(new GuardianHeartSignItem(m_mc1["fla_mcItem" + _loc2_],_loc2_ + 1,1));
            }
            m_gridVec1.push(new GirdItem(m_mc1["fla_mcGrid" + (_loc2_ + 1)],_loc2_ + 1,4));
            _loc1_ = GuardianHeartControl.getInstance().getSignRewardById(_loc2_ + 9);
            PROGRESS.push(int(_loc1_["Day"]));
            _loc2_++;
         }
         m_txtNeedDay = m_mc1["fla_txtNeedDay"];
         m_txtSignCount = m_mc1["fla_txtSignCount"];
         m_mcProgress = m_mc1["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_btnGetTitle = m_mc1["fla_btnGetTitle"];
         m_btnGetTitle.addEventListener("click",onBtnGetTitle);
         m_btnGetTitle.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnGetTitle.visible = false;
      }
      
      private function onBtnGetTitle(param1:MouseEvent) : void
      {
         GuardianHeartSend.requestSignReward(4,25);
      }
      
      private function initPage2() : void
      {
         var _loc1_:int = 0;
         m_gridVec2 = new Vector.<GuardianHeartSignItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_gridVec2.push(new GuardianHeartSignItem(m_mc2["fla_mcGrid" + (_loc1_ + 1)],_loc1_ + 1,2));
            _loc1_++;
         }
         m_txtTotalWeekTime = m_mc2["fla_txtTotalWeekTime"];
         m_txtTotalDayTime = m_mc2["fla_txtTotalDayTime"];
      }
      
      private function initPage3() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         var _loc4_:Array = null;
         var _loc3_:PropBaseData = null;
         m_gridVec3 = new Vector.<F_absGrid>();
         m_exchangeVec = new Vector.<GuardianHeartLotteryItem>();
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            if(_loc2_ < 4)
            {
               m_exchangeVec.push(new GuardianHeartLotteryItem(m_mc3["fla_mcExchange" + (_loc2_ + 1)],_loc2_ + 1));
            }
            _loc1_ = GuardianHeartControl.getInstance().getLotteryDataById(_loc2_ + 1);
            _loc4_ = StringUtil.extractStringToArrayInArray(_loc1_["RewardList"]);
            _loc3_ = GameData.g_propList.getProp(_loc4_[0][0]);
            _loc3_.curHeapNum = _loc4_[0][1];
            m_gridVec3.push(new F_absGrid(0,m_mc3["fla_grid" + (_loc2_ + 1)]));
            m_gridVec3[_loc2_].addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
         m_mcTotalQiYuanCount = m_mc3["fla_mcTotalQiYuanCount"];
         m_mcTotalQiYuanCount.visible = false;
         m_txtTotalQiYuanCount = m_mcTotalQiYuanCount["fla_txtTotalQiYuanCount"];
         m_btnQiYuan = m_mc3["fla_btnQiYuan"];
         m_btnQiYuan.addEventListener("click",onBtnQiYuan);
         m_btnQiYuan.visible = false;
         m_btnOpenGp = m_mc3["fla_btnOpenGp"];
         m_btnOpenGp.addEventListener("click",onBtnOpenGp);
      }
      
      private function initPage4() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_cardTabBar = new F_tabBar();
         m_cardTabBar.pushSimpleBtn(m_mc4["fla_btnSelect1"]);
         m_cardTabBar.pushSimpleBtn(m_mc4["fla_btnSelect2"]);
         m_cardTabBar.pushSimpleBtn(m_mc4["fla_btnSelect3"]);
         m_cardTabBar.pushSimpleBtn(m_mc4["fla_btnSelect4"]);
         m_cardTabBar.pushSimpleBtn(m_mc4["fla_btnSelect5"]);
         m_cardTabBar.addEventListener("itemClick",onItemClick1);
         m_currentCardPage = 1;
         m_mcSelectTitle = m_mc4["fla_mcSelectTitle"];
         m_mcSelectTitle.gotoAndStop(1);
         m_btnOpenVec = new Vector.<SimpleButton>();
         m_mcRedPointVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_btnOpenVec.push(m_mc4["fla_btnLock" + (_loc1_ + 1)]);
            m_btnOpenVec[_loc1_].visible = false;
            m_btnOpenVec[_loc1_].addEventListener("click",onOpenCardClick);
            m_mcRedPointVec.push(m_mc4["fla_mcRedPoint" + (_loc1_ + 1)]);
            m_mcRedPointVec[_loc1_].visible = false;
            _loc1_++;
         }
         m_gridVec4 = new Vector.<GuardianHeartSignItem>();
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            m_gridVec4.push(new GuardianHeartSignItem(m_mc4["fla_mcGrid" + (_loc2_ + 1)],_loc2_ + 1,3));
            _loc2_++;
         }
         m_txtOpenDate = m_mc4["fla_txtOpenDate"];
         m_txtOpenDate.text = "";
      }
      
      private function onOpenCardClick(param1:MouseEvent) : void
      {
         var _data:Object;
         var _mallId:int;
         var _mallData:MallData;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var doLevelUp:* = function():void
         {
            if(_mallData.price > MoneyControl.getInstance().gold)
            {
               PromptControl.getInstance().autoDestroyText("元宝不足");
               PayJs.ShowPayView;
               return;
            }
            MallSend.buyItem(0,_mallData.index,1);
         };
         var _index:int = m_btnOpenVec.indexOf(SimpleButton(evt.currentTarget)) + 1;
         if(m_btnOpenStateList[_index - 1] == 1)
         {
            PromptControl.getInstance().autoDestroyText("领取完全部奖励才能再次激活周卡");
            return;
         }
         _data = GuardianHeartControl.getInstance().getCardRewardByDay(_index);
         _mallId = int(_data["MallId"]);
         _mallData = MallDataControl.getInstance().getMallDataByIndex(_mallId);
         _prompt = new PromptMsgCanCallBack("是否花费<font color=\'#FF0000\'>" + _mallData.price + "</font>元宝激活超值<font color=\'#FF0000\'>" + _mallData.prop.name + "</font>？","系统提示",4);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         _prompt.yesCallBack = doLevelUp;
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onItemClick1(param1:ItemClickEvent) : void
      {
         this.m_currentCardPage = this.m_cardTabBar.selectIndex;
         update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_mcPageTitle.gotoAndStop(m_currentPage);
         m_mcPageTitle.visible = m_currentPage != 4;
         this.m_cardTabBar.setSelectIndexWithoutDispatchEvent(m_currentCardPage);
         m_mcSelectTitle.gotoAndStop(m_currentCardPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               this.updatePage1();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               m_mc4.visible = false;
               this.updatePage2();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               m_mc4.visible = false;
               this.updatePage3();
               break;
            case 3:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = true;
               this.updatePage4();
         }
         var _loc1_:String = CommonUtils.getChangeTimeFormat(GuardianHeartControl.getInstance().m_starTime,5);
         var _loc2_:String = CommonUtils.getChangeTimeFormat(GuardianHeartControl.getInstance().m_endTime,5);
         m_txtDate.text = _loc1_ + "-" + _loc2_;
         m_txtDate.visible = m_currentPage != 4;
         this.showTips(m_currentPage);
      }
      
      public function updatePage1() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            if(_loc2_ < 4)
            {
               m_ItemVec[_loc2_].update();
            }
            m_gridVec1[_loc2_].update();
            _loc2_++;
         }
         m_txtSignCount.text = GuardianHeartControl.getInstance().m_signCountTotal;
         if(GuardianHeartControl.getInstance().m_signCountTotal >= 25)
         {
            m_mcProgress.gotoAndStop(PROGRESS_FRAME[5]);
         }
         else
         {
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               if(GuardianHeartControl.getInstance().m_signCountTotal >= PROGRESS[_loc1_])
               {
                  m_mcProgress.gotoAndStop(PROGRESS_FRAME[_loc1_]);
               }
               _loc1_++;
            }
         }
         m_txtNeedDay.text = GuardianHeartControl.getInstance().m_signCountTotalOther + "/25";
      }
      
      public function updatePage2() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_gridVec2[_loc1_].update();
            _loc1_++;
         }
         m_txtTotalWeekTime.text = GuardianHeartControl.getInstance().m_onlineMinTotal;
         m_txtTotalDayTime.text = GuardianHeartControl.getInstance().m_onlineMinDay + "/60";
      }
      
      public function updatePage3() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_exchangeVec[_loc1_].update();
            _loc1_++;
         }
         m_btnOpenGp.visible = GPControl.getInstance().myGPData.vipStatus != 1;
         m_btnQiYuan.visible = GPControl.getInstance().myGPData.vipStatus == 1;
         m_mcTotalQiYuanCount.visible = GPControl.getInstance().myGPData.vipStatus == 1;
         m_txtTotalQiYuanCount.text = GuardianHeartControl.getInstance().m_totalLotteryCount;
         if(GuardianHeartControl.getInstance().m_lotteryState > 0)
         {
            m_btnQiYuan.filters = null;
         }
         else
         {
            m_btnQiYuan.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function updatePage4() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_btnOpenStateList = [0,0,0,0,0];
         m_txtOpenDate.text = "";
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            m_btnOpenVec[_loc5_].visible = false;
            m_btnOpenVec[_loc5_].filters = null;
            _loc5_++;
         }
         m_btnOpenVec[m_currentCardPage - 1].visible = true;
         GuardianHeartControl.getInstance()._currentCardPage = m_currentCardPage;
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            m_gridVec4[_loc6_].update();
            _loc6_++;
         }
         var _loc1_:Array = GuardianHeartControl.getInstance().m_cardReward;
         _loc8_ = 0;
         while(_loc8_ < _loc1_.length)
         {
            if(_loc1_[_loc8_][0] == m_currentCardPage && _loc1_[_loc8_][1] != 0)
            {
               m_btnOpenVec[m_currentCardPage - 1].filters = ColorTool.FILTER_GREY_COLOR;
               m_btnOpenStateList[m_currentCardPage - 1] = 1;
               _loc7_ = _loc1_[_loc8_][3] + 777600;
               m_txtOpenDate.text = "※ 额外奖励需在" + CommonUtils.getChangeTimeFormat(_loc7_,5) + "内领取所有奖励可解锁";
               _loc4_ = _loc1_[_loc8_][4];
               _loc3_ = 0;
               _loc2_ = 0;
               while(_loc2_ < _loc4_.length)
               {
                  if(_loc4_[_loc2_] == 1)
                  {
                     _loc3_ += 1;
                  }
                  _loc2_++;
               }
               if(_loc3_ >= 8)
               {
                  m_btnOpenVec[m_currentCardPage - 1].filters = null;
                  m_btnOpenStateList[m_currentCardPage - 1] = 0;
               }
               if(_loc3_ >= 7 && _loc1_[_loc8_][2] == 0)
               {
                  m_btnOpenVec[m_currentCardPage - 1].filters = null;
                  m_btnOpenStateList[m_currentCardPage - 1] = 0;
               }
            }
            _loc8_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GuardianHeartPanel";
         mainViewClass = "SJ_GuardianHeart_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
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
      
      private function onBtnQiYuan(param1:MouseEvent) : void
      {
         if(GuardianHeartControl.getInstance().m_lotteryState > 0)
         {
            GuardianHeartSend.requestLotteryReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("今日祈愿已完成");
         }
      }
      
      private function onBtnOpenGp(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      private function onUpdateGpState(param1:MouseEvent) : void
      {
         this.updatePage3();
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:int = 0;
         if(m_mcRedPoint1 != null)
         {
            m_mcRedPoint1.visible = param1 > 0;
         }
         if(m_mcRedPoint2 != null)
         {
            m_mcRedPoint2.visible = param2 > 0;
         }
         if(m_mcRedPoint3 != null)
         {
            m_mcRedPoint3.visible = param3 > 0;
         }
         if(m_mcRedPoint4 != null)
         {
            m_mcRedPoint4.visible = param4 > 0;
         }
         var _loc5_:Array = GuardianHeartControl.getInstance().m_cardRedPointVec || [];
         if(m_mcRedPointVec != null)
         {
            _loc6_ = 0;
            while(_loc6_ < 5)
            {
               if(_loc6_ < m_mcRedPointVec.length && m_mcRedPointVec[_loc6_] != null)
               {
                  m_mcRedPointVec[_loc6_].visible = _loc6_ < _loc5_.length && _loc5_[_loc6_] > 0;
               }
               _loc6_++;
            }
         }
      }
      
      private function showTips(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_tip.tipContent = "<font color=\'#00FF00\'>签到有礼活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每天上线即可领取签到奖励，签到进度每周重置。\n<font color=\'#00FF00\'>2.</font>活动期间，累计签到达到指定天数，可额外获得对应的累计签到奖励。\n<font color=\'#00FF00\'>3.</font>累计登录达到指定天数，自动获得“守护之星”称号。\n";
               break;
            case 1:
               m_tip.tipContent = "<font color=\'#00FF00\'>在线好礼活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每周累计在线时长达到指定目标，即可领取对应档位奖励；累计在线时长与奖励进度每周重置。\n<font color=\'#00FF00\'>2.</font>每日最多累计60分钟在线时长，超出部分不计入本周累计时长。\n";
               break;
            case 2:
               m_tip.tipContent = "<font color=\'#00FF00\'>天天祈愿活动规则：</font>\n<font color=\'#00FF00\'>1.</font>开通GP的玩家每天可免费祈愿一次。\n<font color=\'#00FF00\'>2.</font>累计祈愿达到指定次数，可领取对应的次数奖励。\n<font color=\'#00FF00\'>天天祈愿奖励概率：</font>\n" + GuardianHeartControl.getInstance().getRatioDesc();
               break;
            case 3:
               m_tip.tipContent = "<font color=\'#00FF00\'>周卡大厅活动规则：</font>\n<font color=\'#00FF00\'>1.</font>开通周卡后登录可领取对应登录天数的奖励。\n<font color=\'#00FF00\'>2.</font>需领取完成所有奖励后才可再次开通周卡。\n<font color=\'#00FF00\'>3.</font>开通周卡后十日内领取完成7天所有奖励可解锁领取额外奖励。\n";
         }
      }
   }
}

