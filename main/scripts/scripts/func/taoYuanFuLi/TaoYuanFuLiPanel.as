package func.taoYuanFuLi
{
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class TaoYuanFuLiPanel extends CommonWindow
   {
      
      private var m_txtDate:TextField;
      
      private var m_todayOnlineTime:TextField;
      
      private var m_onlineVec:Vector.<OnlineItem>;
      
      private var m_dayVec:Vector.<DayItem>;
      
      private var m_tip:F_itemTip;
      
      private var m_mcStoneVec:Vector.<MovieClip>;
      
      private var m_mcElementSlotVec:Vector.<F_absGrid>;
      
      private var m_mcSelectStone:MovieClip;
      
      private var m_mclementSlot:MovieClip;
      
      private var m_mcType:MovieClip;
      
      private var m_btnSelfSelect:SimpleButton;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_btnBuQianBig:SimpleButton;
      
      private var m_mcBuQianBig:MovieClip;
      
      private var m_mcHadReward:MovieClip;
      
      private var m_txtDay21:MovieClip;
      
      public function TaoYuanFuLiPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_txtDate = m_mainView["fla_txtDate"];
         m_todayOnlineTime = m_mainView["fla_txtTodayLoginTime"];
         m_onlineVec = new Vector.<OnlineItem>();
         m_dayVec = new Vector.<DayItem>();
         m_mcStoneVec = new Vector.<MovieClip>();
         m_mcElementSlotVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_onlineVec.push(new OnlineItem(m_mainView["fla_mcOnline" + _loc1_],_loc1_));
            if(_loc1_ < 3)
            {
               m_mcStoneVec.push(m_mainView["fla_mcStone" + _loc1_]);
               m_mcStoneVec[_loc1_].gotoAndStop(1);
               m_mcElementSlotVec.push(new F_absGrid(_loc1_ + 1,m_mainView["fla_mcElementSlo" + _loc1_] as MovieClip));
            }
            _loc1_++;
         }
         m_mcSelectStone = m_mainView["fla_mcStoneSelfSelect"];
         m_mcSelectStone.gotoAndStop(1);
         m_mcSelectStone.visible = false;
         m_mclementSlot = m_mainView["fla_mcElementSloSelect"];
         m_mclementSlot.gotoAndStop(1);
         m_mclementSlot.visible = false;
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            m_dayVec.push(new DayItem(m_mainView["fla_btnDay" + _loc2_],_loc2_ + 1));
            _loc2_++;
         }
         m_mcType = m_mainView["fla_mcType"];
         m_mcType.gotoAndStop(1);
         m_btnSelfSelect = m_mainView["fla_btnSelfSelect"];
         m_btnSelfSelect.addEventListener("click",onOpenBuy);
         m_btnGetReward = m_mainView["fla_btnGetReward"];
         m_btnGetReward.addEventListener("click",onGetReward);
         m_mcBuQianBig = m_mainView["fla_mcBuQianBig"];
         m_mcBuQianBig.visible = false;
         m_btnBuQianBig = m_mainView["fla_btnBuQianBig"];
         m_btnBuQianBig.addEventListener("click",onBuQian);
         m_btnBuQianBig.visible = false;
         m_mcHadReward = m_mainView["fla_mcHadReward"];
         m_mcHadReward.visible = false;
         m_txtDay21 = m_mainView["fla_txtDay21"];
         m_txtDay21.visible = true;
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动描述：</font>\n<font color=\'#00FF00\'>1.</font>活动期间，最多可领取21天的签到有礼和在线有礼\n\n<font color=\'#00FF00\'>2.</font>在线有礼奖励状态第二天会重置，注意领取当天的在线奖励\n\n<font color=\'#00FF00\'>3.</font>需满足当天累计在线30分钟才能签到领取奖励\n\n<font color=\'#00FF00\'>4.</font>累计完成21天签到可领取大奖稀有魂解三随一，可以通过购买自选卡升级为稀有魂解三选一\n\n<font color=\'#00FF00\'>5.</font>如签到天数不足21天，可以选择消耗一定元宝进行补签";
      }
      
      private function onBuQian(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(TaoYuanFuLiControl.getInstance().m_isRetro && 21 == TaoYuanFuLiControl.getInstance().m_dayIndex + 1)
         {
            _loc2_ = new PromptMsgCanCallBack("需要花费98元宝进行补签，确认进行吗？","提示",2,requestRetro);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else if(TaoYuanFuLiControl.getInstance().m_isRetro && 21 > TaoYuanFuLiControl.getInstance().m_dayIndex + 1 && TaoYuanFuLiControl.getInstance().m_dayIndex + TaoYuanFuLiControl.getInstance().m_isRetro >= 21)
         {
            PromptControl.getInstance().autoDestroyText("需完成前一天签到才能补签");
         }
         else
         {
            this.requestRetro();
         }
      }
      
      private function requestRetro() : void
      {
         TaoYuanFuLiSend.requestRetro();
      }
      
      private function onOpenBuy(param1:MouseEvent) : void
      {
         TaoYuanFuLiControl.getInstance().openBuyPanel();
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         TaoYuanFuLiSend.requestDayReward(21);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TaoYuanFuLiPanel";
         mainViewClass = "SJ_TaoYuanFuLi_Res";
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
      
      public function update() : void
      {
         var _loc6_:Array = null;
         var _loc3_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc11_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         if(TaoYuanFuLiControl.getInstance().m_buyCard)
         {
            m_mcType.gotoAndStop(2);
            m_btnSelfSelect.visible = false;
            m_btnGetReward.x = 730;
         }
         else
         {
            m_mcType.gotoAndStop(1);
            m_btnSelfSelect.visible = true;
            m_btnGetReward.x = 806;
         }
         if(TaoYuanFuLiControl.getInstance().m_dayIndex == 21)
         {
            m_btnGetReward.filters = null;
         }
         else
         {
            m_btnGetReward.filters = ColorTool.FILTER_GREY_COLOR;
         }
         var _loc1_:Object = TaoYuanFuLiControl.getInstance().getSoulStone();
         if(_loc1_ != null)
         {
            _loc6_ = [];
            _loc6_ = CommonUtils.readRewardArrFromXML(_loc1_["RandomReward"]);
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc10_ = _loc6_[_loc3_];
               _loc10_.curHeapNum = 1;
               m_mcElementSlotVec[_loc3_].addOrUpdateIcon(_loc10_);
               _loc3_++;
            }
         }
         var _loc12_:int = TaoYuanFuLiControl.getInstance().m_startTime;
         var _loc2_:Date = new Date(_loc12_ * 1000);
         var _loc7_:int = _loc2_.getMonth() + 1;
         var _loc8_:int = _loc2_.getDate();
         m_btnGetReward.visible = true;
         m_mcHadReward.visible = false;
         m_txtDay21.visible = true;
         var _loc4_:Array = TaoYuanFuLiControl.getInstance().m_dayArray;
         if(_loc4_ != null)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc4_.length)
            {
               if(_loc4_[_loc11_] == 21)
               {
                  m_btnSelfSelect.visible = false;
                  m_btnGetReward.visible = false;
                  m_mcHadReward.visible = true;
                  m_txtDay21.visible = false;
               }
               _loc11_++;
            }
         }
         var _loc14_:String = CommonUtils.getChangeTimeFormat(TaoYuanFuLiControl.getInstance().m_startTime,5);
         var _loc5_:String = CommonUtils.getChangeTimeFormat(TaoYuanFuLiControl.getInstance().m_endTime,5);
         m_txtDate.text = _loc14_ + "-" + _loc5_;
         var _loc9_:int = TaoYuanFuLiControl.getInstance().m_isRetro;
         var _loc13_:int = TaoYuanFuLiControl.getInstance().m_dayIndex;
         m_mcBuQianBig.visible = _loc13_ + _loc9_ == 21 && _loc9_ > 0;
         m_btnBuQianBig.visible = _loc13_ + _loc9_ == 21 && _loc9_ > 0;
         if(_loc13_ + _loc9_ == 21 && _loc9_ > 0)
         {
            m_btnGetReward.visible = false;
         }
         this.refreshTime();
      }
      
      public function refreshTime() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         _loc6_ = 0;
         _loc7_ = 0;
         var _loc1_:Number = TaoYuanFuLiControl.getInstance().m_onlineTime + TaoYuanFuLiControl.getInstance().m_deltaTime / 1000;
         var _loc2_:int = Math.floor(_loc1_ / 60 / 60 / 24);
         var _loc5_:int = Math.floor(_loc1_ / 60 / 60 % 24);
         var _loc10_:int = Math.floor(_loc1_ / 60 % 60);
         var _loc9_:int = Math.floor(_loc1_ % 60);
         var _loc8_:String = "00";
         var _loc3_:String = "00";
         if(TaoYuanFuLiControl.getInstance().checkDateOut())
         {
            m_todayOnlineTime.text = "活动已结束";
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               m_onlineVec[_loc6_].SetData(0);
               m_onlineVec[_loc6_].update();
               _loc6_++;
            }
            _loc7_ = 0;
            while(_loc7_ < 20)
            {
               m_dayVec[_loc7_].SetData(0);
               m_dayVec[_loc7_].update();
               _loc7_++;
            }
         }
         else
         {
            if(_loc5_ < 1)
            {
               if(_loc10_ > 0)
               {
                  if(_loc10_.toString().length == 1)
                  {
                     _loc8_ = "0" + _loc10_.toString();
                  }
                  else
                  {
                     _loc8_ = _loc10_.toString();
                  }
               }
               if(_loc9_ > 0)
               {
                  if(_loc9_.toString().length == 1)
                  {
                     _loc3_ = "0" + _loc9_.toString();
                  }
                  else
                  {
                     _loc3_ = _loc9_.toString();
                  }
               }
               m_todayOnlineTime.text = "今日在线时长  " + _loc8_ + ":" + _loc3_;
               trace("今日在线时长 " + _loc8_ + ":" + _loc3_);
               _loc4_ = _loc10_;
            }
            else
            {
               if(TaoYuanFuLiControl.getInstance().m_onlineArray.length >= 4)
               {
                  m_todayOnlineTime.text = "今日在线奖励已领完";
               }
               else
               {
                  m_todayOnlineTime.text = "请及时领取在线奖励";
               }
               _loc4_ = _loc5_ * 60 + _loc10_;
            }
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               m_onlineVec[_loc6_].SetData(_loc4_);
               m_onlineVec[_loc6_].update();
               _loc6_++;
            }
            _loc7_ = 0;
            while(_loc7_ < 20)
            {
               m_dayVec[_loc7_].SetData(_loc4_);
               m_dayVec[_loc7_].update();
               _loc7_++;
            }
            if(TaoYuanFuLiControl.getInstance().m_onlineEnd)
            {
               m_todayOnlineTime.text = "在线奖励已结束";
            }
         }
      }
   }
}

