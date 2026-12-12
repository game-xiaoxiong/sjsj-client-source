package func.drawlots
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class DrawLotsPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_mcRedPoint2:MovieClip;
      
      private var m_mcRedPoint3:MovieClip;
      
      private var m_btnDrawLots:SimpleButton;
      
      private var m_mcTotalCount:MovieClip;
      
      private var m_txtTotalCount:TextField;
      
      private var m_mcEnd:MovieClip;
      
      private var m_txtTime:TextField;
      
      private var m_mcRedPointPage1:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_proVec:Vector.<MovieClip>;
      
      private var m_gridVec1:Vector.<GirdItem>;
      
      private var m_gridVec2:Vector.<GirdItem>;
      
      private var m_taskVec:Vector.<TaskItem>;
      
      private var m_pingTuVec:Vector.<MovieClip>;
      
      private var m_discountVec:Vector.<DiscountItem>;
      
      private var m_mcMask:MovieClip;
      
      private var m_btnArea:SimpleButton;
      
      private var m_btnPT:SimpleButton;
      
      private var m_mcRedPointPage2:MovieClip;
      
      private var COUNT:Array = [];
      
      private var PROGRESS:Array = [15,45,70,100];
      
      private var _openMask:Boolean = false;
      
      private var m_tip:F_itemTip;
      
      private var m_leftTime:int;
      
      private var _curPingTu:int;
      
      private var frameFilpCard:int = 1;
      
      public function DrawLotsPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc2 = m_mainView["fla_mc2"];
         m_mc3 = m_mainView["fla_mc3"];
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint2 = m_mainView["fla_mcRedPoint2"];
         m_mcRedPoint2.visible = false;
         m_mcRedPoint3 = m_mainView["fla_mcRedPoint3"];
         m_mcRedPoint3.visible = false;
         m_btnDrawLots = m_mc1["fla_btnDrawLots"];
         m_btnDrawLots.addEventListener("click",onDrawLots);
         m_mcTotalCount = m_mc1["fla_mcTotalCount"];
         m_txtTotalCount = m_mcTotalCount["fla_txtTotalCount"];
         m_txtTotalCount.text = "0";
         m_mcEnd = m_mc1["fla_mcCountEnd"];
         m_mcEnd.visible = false;
         m_txtTime = m_mc1["fla_txtTime"];
         m_txtTime.visible = false;
         m_mcRedPointPage1 = m_mc1["fla_mcLotsCount"];
         m_mcRedPointPage1.visible = false;
         m_mcProgress = m_mc1["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_proVec = new Vector.<MovieClip>();
         m_gridVec1 = new Vector.<GirdItem>();
         m_gridVec2 = new Vector.<GirdItem>();
         m_taskVec = new Vector.<TaskItem>();
         m_discountVec = new Vector.<DiscountItem>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_gridVec2.push(new GirdItem(m_mc2["fla_mcMask"]["fla_mcMaskItem" + _loc1_],_loc1_,2));
            if(_loc1_ < 5)
            {
               m_gridVec1.push(new GirdItem(m_mc1["fla_mcGrid" + _loc1_],_loc1_,1));
               m_proVec.push(m_mc1["fla_mcProgress" + _loc1_]);
               m_proVec[_loc1_ - 1].filters = ColorTool.FILTER_GREY_COLOR;
               m_taskVec.push(new TaskItem(m_mc2["fla_mcTask" + _loc1_],_loc1_));
            }
            m_discountVec.push(new DiscountItem(m_mc3["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_mcMask = m_mc2["fla_mcMask"];
         m_mcMask.visible = false;
         m_mcRedPointPage2 = m_mc2["fla_mcRedPoint"];
         m_mcRedPointPage2.visible = false;
         m_btnArea = m_mc2["fla_btnArea"];
         m_btnArea.addEventListener("click",onChangeArea);
         m_btnPT = m_mc2["fla_btnPingtu"];
         m_btnPT.addEventListener("click",onChangePT);
         m_btnPT.visible = false;
         m_pingTuVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ <= 24)
         {
            m_pingTuVec.push(m_mc2["fla_mcPingTu" + _loc2_]);
            m_pingTuVec[_loc2_ - 1].gotoAndStop(1);
            _loc2_++;
         }
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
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
         m_tip.visible = m_currentPage != 3;
         this.showTips(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               this.updatePage1();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               this.updatePage2();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.updatePage3();
         }
      }
      
      public function updatePage1() : void
      {
         var _loc3_:int = 0;
         m_mcProgress.gotoAndStop(1);
         m_mcRedPointPage1.visible = DrawLotsControl.getInstance().m_leftLotteryCount > 0;
         var _loc5_:TextField = m_mcRedPointPage1["fla_txtRedPointCounts"];
         _loc5_.text = "1";
         m_txtTotalCount.text = DrawLotsControl.getInstance().m_totalLotteryCount;
         var _loc1_:Object = DrawLotsControl.getInstance().getLotteryRewardDataById(1);
         COUNT = String(_loc1_["ProArr"]).split(",");
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(DrawLotsControl.getInstance().m_totalLotteryCount >= COUNT[_loc3_])
            {
               m_proVec[_loc3_].filters = null;
               m_mcProgress.gotoAndStop(PROGRESS[_loc3_]);
            }
            else
            {
               m_proVec[_loc3_].filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_gridVec1[_loc3_].update();
            _loc3_++;
         }
         var _loc4_:int = DrawLotsControl.getInstance().m_time;
         var _loc6_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = _loc4_ - _loc6_;
         m_mcEnd.visible = DrawLotsControl.getInstance().m_leftLotteryCount <= 0 && _loc2_ <= 0;
         m_txtTime.visible = _loc2_ > 0;
         m_leftTime = _loc2_;
         if(_loc2_ > 0)
         {
            m_btnDrawLots.filters = ColorTool.FILTER_GREY_COLOR;
            if(DrawLotsControl.getInstance().m_redPointLotteryReward <= 0 && DrawLotsControl.getInstance().m_leftLotteryCount > 0)
            {
               m_mcRedPoint1.visible = false;
               m_mcRedPointPage1.visible = false;
            }
         }
         else
         {
            m_btnDrawLots.filters = null;
         }
         m_txtTime.htmlText = "<font color=\'#FFFF00\'>" + DateManage.getInstance().getTimeEnd(_loc2_) + "</font>后可再次抽签";
      }
      
      public function updatePage2() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(_loc1_ < 4)
            {
               m_taskVec[_loc1_].update();
            }
            m_gridVec2[_loc1_].update();
            _loc1_++;
         }
         var _loc2_:Array = DrawLotsControl.getInstance().m_pingtuList;
         _loc3_ = 0;
         while(_loc3_ < 24)
         {
            m_pingTuVec[_loc3_].gotoAndStop(1);
            if(_loc2_[_loc3_] == 1)
            {
               m_pingTuVec[_loc3_].gotoAndStop(m_pingTuVec[_loc3_].totalFrames);
            }
            _loc3_++;
         }
      }
      
      public function updatePage3() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_discountVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function Animation(param1:int) : void
      {
         _curPingTu = param1 - 1;
         m_pingTuVec[_curPingTu].addEventListener("enterFrame",onEnterFrame);
         frameFilpCard = 1;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frameFilpCard == m_pingTuVec[_curPingTu].totalFrames)
         {
            m_pingTuVec[_curPingTu].gotoAndStop(m_pingTuVec[_curPingTu].totalFrames);
            m_pingTuVec[_curPingTu].removeEventListener("enterFrame",onEnterFrame);
         }
         else
         {
            frameFilpCard += 1;
            m_pingTuVec[_curPingTu].gotoAndStop(frameFilpCard);
         }
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:TextField = null;
         var _loc5_:TextField = null;
         var _loc7_:TextField = null;
         if(m_mcRedPoint1 != null)
         {
            m_mcRedPoint1.visible = param1 > 0;
            _loc6_ = m_mcRedPoint1["fla_txtRedPointCounts"];
            _loc6_.text = param1;
         }
         if(m_mcRedPoint2 != null)
         {
            m_mcRedPoint2.visible = param2 > 0;
            _loc5_ = m_mcRedPoint2["fla_txtRedPointCounts"];
            _loc5_.text = param2;
         }
         if(m_mcRedPoint3 != null)
         {
            m_mcRedPoint3.visible = param3 > 0;
            _loc7_ = m_mcRedPoint3["fla_txtRedPointCounts"];
            _loc7_.text = param3;
         }
         if(m_mcRedPointPage2 != null)
         {
            m_mcRedPointPage2.visible = param4 > 0;
         }
         if(m_leftTime > 0 && DrawLotsControl.getInstance().m_redPointLotteryReward <= 0 && DrawLotsControl.getInstance().m_leftLotteryCount > 0)
         {
            m_mcRedPoint1.visible = false;
            m_mcRedPointPage1.visible = false;
         }
      }
      
      private function showTips(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_tip.tipContent = "<font color=\'#00FF00\'>抽福签活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每天可抽签2次，抽签次数每天重置，不累计。\n<font color=\'#00FF00\'>2.</font>每次抽签后进入倒计时，倒计时结束后可抽下一次个福签，离线期间倒计时仍正常计时。\n<font color=\'#00FF00\'>3.</font>达到指定抽签次数即可领取累计次数奖励。\n<font color=\'#00FF00\'>4.</font>活动结束后，未领取的奖励将无法再领取。\n<font color=\'#00FF00\'>抽福签概率说明：</font>\n" + DrawLotsControl.getInstance().getRatioDesc();
               break;
            case 1:
               m_tip.tipContent = "<font color=\'#00FF00\'>集好运活动规则：</font>\n<font color=\'#00FF00\'>1.</font>完成任务可随机翻开一个格子，解锁区块内的所有格子，即可领取对应区块的奖励。\n<font color=\'#00FF00\'>2.</font>任务列表每日刷新。\n<font color=\'#00FF00\'>3.</font>当天未领取的任务奖励不会保留。\n<font color=\'#00FF00\'>4.</font>活动结束后，未领取的奖励将无法再领取。\n";
         }
      }
      
      private function onDrawLots(param1:MouseEvent) : void
      {
         DrawLotsSend.requestLottery();
      }
      
      private function onChangeArea(param1:MouseEvent) : void
      {
         m_mcMask.visible = true;
         m_btnArea.visible = false;
         m_btnPT.visible = true;
      }
      
      private function onChangePT(param1:MouseEvent) : void
      {
         m_mcMask.visible = false;
         m_btnArea.visible = true;
         m_btnPT.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DrawLotsPanel";
         mainViewClass = "SJ_DrawLots_Main";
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
   }
}

