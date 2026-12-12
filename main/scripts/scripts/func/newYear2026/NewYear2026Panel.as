package func.newYear2026
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.drawlots.DrawLotsControl;
   import func.drawlots.GirdItem;
   import func.signGift.SignGiftItem;
   import func.signGift.discount.CelebrationDiscountItem;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.LunarTool;
   import wx.events.ItemClickEvent;
   
   public class NewYear2026Panel extends CommonWindow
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
      
      private var m_mcPageTitle:MovieClip;
      
      private var m_ItemVec:Vector.<SignGiftItem>;
      
      private var m_txtDate:TextField;
      
      private var m_txtYearDate:TextField;
      
      private var m_txtMonthDate:TextField;
      
      private var m_txtWeekDate:TextField;
      
      private var m_proVec:Vector.<MovieClip>;
      
      private var m_cardCountVec:Vector.<MovieClip>;
      
      private var m_gridVec1:Vector.<GirdItem>;
      
      private var m_gridVec2:Vector.<GirdItem>;
      
      private var m_mcDrawLotRedPoint:MovieClip;
      
      private var m_mcFriendSendRedPoint:MovieClip;
      
      private var m_btnSend:SimpleButton;
      
      private var m_btnDrawLot:SimpleButton;
      
      private var m_txtDrawLot:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtTotalChalleng:TextField;
      
      private var m_txtChallengCount:TextField;
      
      private var m_btnChalleng:SimpleButton;
      
      private var m_mcPassProgress:MovieClip;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_ifCanDrawlot:Boolean = false;
      
      private var COUNT:Array = [];
      
      private var PROGRESS:Array = [5,28,50,73,100];
      
      private var PASS_COUNT:Array = [];
      
      private var PASS_PROGRESS:Array = [20,40,60,80,100];
      
      private var m_discountVec:Vector.<CelebrationDiscountItem>;
      
      public function NewYear2026Panel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"]["fla_mc2"];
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
         this.initPage1();
         this.initPage2();
         this.initPage3();
         this.initPage4();
      }
      
      private function initPage1() : void
      {
         var _loc1_:int = 0;
         m_ItemVec = new Vector.<SignGiftItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_ItemVec.push(new SignGiftItem(m_mc1["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_txtDate = m_mc1["fla_txtDate"];
         m_txtYearDate = m_mc1["fla_txtYearDate"];
         m_txtMonthDate = m_mc1["fla_txtMonthDate"];
         m_txtWeekDate = m_mc1["fla_txtWeekDate"];
      }
      
      private function initPage2() : void
      {
         var _loc1_:int = 0;
         var _loc2_:TextField = null;
         m_proVec = new Vector.<MovieClip>();
         m_cardCountVec = new Vector.<MovieClip>();
         m_gridVec1 = new Vector.<GirdItem>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_gridVec1.push(new GirdItem(m_mc2["fla_mcGrid" + _loc1_],_loc1_,1));
            m_proVec.push(m_mc2["fla_mcProgress" + _loc1_]);
            m_proVec[_loc1_ - 1].filters = ColorTool.FILTER_GREY_COLOR;
            m_cardCountVec.push(m_mc2["fla_mcCardCount" + _loc1_]);
            _loc2_ = m_cardCountVec[_loc1_ - 1]["fla_txtCount"];
            _loc2_.text = "0";
            _loc1_++;
         }
         m_mcDrawLotRedPoint = m_mc2["fla_mcLotsCount"];
         m_mcDrawLotRedPoint.visible = false;
         m_mcFriendSendRedPoint = m_mc2["fla_mcFriendSendRedPoint"];
         m_mcFriendSendRedPoint.visible = false;
         m_btnSend = m_mc2["fla_btnSend"];
         m_btnSend.addEventListener("click",onSend);
         m_btnDrawLot = m_mc2["fla_btnDrawLot"];
         m_btnDrawLot.addEventListener("click",onDrawLot);
         m_btnDrawLot.filters = ColorTool.FILTER_GREY_COLOR;
         m_txtDrawLot = m_mc2["fla_txtDrawLotCount"];
         m_txtDrawLot.text = "0";
         m_mcProgress = m_mc2["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
      }
      
      private function initPage3() : void
      {
         var _loc1_:int = 0;
         m_gridVec2 = new Vector.<GirdItem>();
         m_gunziEffVec = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_gridVec2.push(new GirdItem(m_mc3["fla_mcGrid" + _loc1_],_loc1_,3));
            m_gunziEffVec.push(m_mc3["fla_mcEff" + _loc1_]);
            m_gunziEffVec[_loc1_ - 1].gotoAndStop(1);
            _loc1_++;
         }
         m_txtTotalChalleng = m_mc3["fla_txtTotalCount"];
         m_txtTotalChalleng.text = "0";
         m_txtChallengCount = m_mc3["fla_txtChallengCount"];
         m_txtChallengCount.text = "0";
         m_btnChalleng = m_mc3["fla_btnChallenge"];
         m_btnChalleng.addEventListener("click",onChanlleng);
         m_mcPassProgress = m_mc3["fla_mcProgress"];
         m_mcPassProgress.gotoAndStop(1);
      }
      
      private function initPage4() : void
      {
         var _loc1_:int = 0;
         m_discountVec = new Vector.<CelebrationDiscountItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_discountVec.push(new CelebrationDiscountItem(m_mc4["fla_mcDiscount" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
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
         this.showTips(m_currentPage);
         this.m_tip.visible = m_currentPage != 4;
      }
      
      public function updatePage1() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            m_ItemVec[_loc2_].update();
            _loc2_++;
         }
         var _loc1_:Date = DateManage.getInstance().getTime();
         var _loc3_:Number = Number(DateManage.getInstance().getCheckedNowTime().time);
         var _loc4_:Object = LunarTool.timestampToLunar(_loc3_);
         m_txtDate.text = _loc4_.fullLunar;
         m_txtYearDate.text = "2026";
         m_txtMonthDate.text = (_loc1_.month + 1).toString() + "月" + _loc1_.date.toString() + "日 ";
         m_txtWeekDate.text = this.getWeekDate(_loc1_.getDay());
      }
      
      public function updatePage2() : void
      {
         var _loc7_:int = 0;
         var _loc9_:TextField = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         _loc9_ = null;
         _loc7_ = 0;
         while(_loc7_ < 5)
         {
            m_gridVec1[_loc7_].update();
            m_proVec[_loc7_].filters = ColorTool.FILTER_GREY_COLOR;
            m_cardCountVec[_loc7_].filters = ColorTool.FILTER_GREY_COLOR;
            _loc9_ = m_cardCountVec[_loc7_]["fla_txtCount"];
            _loc9_.text = "0";
            m_mcProgress.gotoAndStop(1);
            _loc7_++;
         }
         var _loc1_:Object = DrawLotsControl.getInstance().getLotteryRewardDataById(1);
         COUNT = String(_loc1_["ProArr"]).split(",");
         _loc6_ = 0;
         while(_loc6_ < 5)
         {
            if(NewYear2026Control.getInstance().m_totalDrawLotCount >= COUNT[_loc6_])
            {
               m_proVec[_loc6_].filters = null;
               m_mcProgress.gotoAndStop(PROGRESS[_loc6_]);
            }
            else
            {
               m_proVec[_loc6_].filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc6_++;
         }
         var _loc5_:Array = NewYear2026Control.getInstance().m_materialList;
         var _loc3_:int = 0;
         if(_loc5_.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               _loc2_ = int(_loc5_[_loc8_][0]);
               _loc10_ = 0;
               while(_loc10_ < 5)
               {
                  if(_loc2_ == NewYear2026Control.getInstance().FU_CARD[_loc10_] && _loc5_[_loc8_][1] > 0)
                  {
                     m_cardCountVec[_loc10_].filters = null;
                     _loc9_ = m_cardCountVec[_loc10_]["fla_txtCount"];
                     _loc9_.text = _loc5_[_loc8_][1];
                  }
                  _loc10_++;
               }
               if(_loc5_[_loc8_][1] > 0)
               {
                  _loc3_ += 1;
               }
               _loc8_++;
            }
         }
         m_txtDrawLot.text = NewYear2026Control.getInstance().m_totalDrawLotCount;
         this.m_ifCanDrawlot = _loc3_ == 5;
         if(this.m_ifCanDrawlot)
         {
            m_btnDrawLot.filters = null;
         }
         else
         {
            m_btnDrawLot.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_mcDrawLotRedPoint.visible = this.m_ifCanDrawlot;
         var _loc4_:TextField = m_mcDrawLotRedPoint["fla_txtRedPointCounts"];
         _loc4_.text = NewYear2026Control.getInstance().getDrawCardCountRedPoint();
      }
      
      public function updatePage3() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         m_txtTotalChalleng.text = NewYear2026Control.getInstance().m_totalChanllengCount;
         var _loc3_:int = NewYear2026Control.getInstance().m_chanllengCount;
         m_txtChallengCount.text = 2 - _loc3_ + "/2";
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            m_gridVec2[_loc4_].update();
            m_mcPassProgress.gotoAndStop(1);
            m_gunziEffVec[_loc4_].gotoAndStop(1);
            _loc4_++;
         }
         var _loc1_:Object = DrawLotsControl.getInstance().getLotteryRewardDataById(2);
         PASS_COUNT = String(_loc1_["ProArr"]).split(",");
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            if(NewYear2026Control.getInstance().m_totalChanllengCount >= PASS_COUNT[_loc2_])
            {
               m_gunziEffVec[_loc2_].gotoAndStop(2);
               m_mcPassProgress.gotoAndStop(PASS_PROGRESS[_loc2_]);
            }
            else
            {
               m_gunziEffVec[_loc2_].gotoAndStop(1);
            }
            _loc2_++;
         }
         if(NewYear2026Control.getInstance().m_totalChanllengCount >= PASS_COUNT[4])
         {
            m_btnChalleng.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function updatePage4() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_discountVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:TextField = null;
         var _loc5_:TextField = null;
         var _loc8_:TextField = null;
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
            _loc8_ = m_mcRedPoint3["fla_txtRedPointCounts"];
            _loc8_.text = param3;
         }
         if(m_mcRedPoint4 != null)
         {
            m_mcRedPoint4.visible = param4 > 0;
            _loc7_ = m_mcRedPoint4["fla_txtRedPointCounts"];
            _loc7_.text = param4;
         }
      }
      
      private function onSend(param1:MouseEvent) : void
      {
         NewYear2026Control.getInstance().openShareCardPanel();
      }
      
      private function onDrawLot(param1:MouseEvent) : void
      {
         NewYear2026Send.requestDrawLots();
      }
      
      private function onChanlleng(param1:MouseEvent) : void
      {
         if(NewYear2026Control.getInstance().m_totalChanllengCount >= PASS_COUNT[4])
         {
            PromptControl.getInstance().autoDestroyText("已完成驱逐");
            return;
         }
         AdventureMapContorl.getInstance().openToPass(181922);
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewYear2026";
         mainViewClass = "SJ_NewYear2026_Main";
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
      
      private function getWeekDate(param1:int) : String
      {
         var _loc2_:String = "";
         if(param1 == 0)
         {
            _loc2_ = "星期日";
         }
         else if(param1 == 1)
         {
            _loc2_ = "星期一";
         }
         else if(param1 == 2)
         {
            _loc2_ = "星期二";
         }
         else if(param1 == 3)
         {
            _loc2_ = "星期三";
         }
         else if(param1 == 4)
         {
            _loc2_ = "星期四";
         }
         else if(param1 == 5)
         {
            _loc2_ = "星期五";
         }
         else if(param1 == 6)
         {
            _loc2_ = "星期六";
         }
         return _loc2_;
      }
      
      private function showTips(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_tip.tipContent = "<font color=\'#00FF00\'>新春日历活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日登录游戏，即可直接领取当天的签到奖励。\n<font color=\'#00FF00\'>2.</font>若错过登录，可通过花费元宝进行补签。\n<font color=\'#00FF00\'>3.</font>获得五福宝袋后，可以在集福迎春活动中开启福运一次。\n";
               break;
            case 1:
               m_tip.tipContent = "<font color=\'#00FF00\'>集福迎春活动规则：</font>\n<font color=\'#00FF00\'>1.</font>集齐平安福，长寿福，健康福，喜乐福，富贵福五个福后，可以在迎春集福活动中开启一次福运。\n<font color=\'#00FF00\'>2.</font>可以给好友赠送自己拥有的福卡，可以收到好友赠送的福卡，每人每天只能接收3张福卡。\n<font color=\'#00FF00\'>3.</font>达到指定累计开启福运次数时，还可领取额外奖励。\n<font color=\'#00FF00\'>4.</font>福卡可通过新春日历，驱逐年兽，元春贺礼等途径获得。\n<font color=\'#00FF00\'>集福迎春概率展示：</font>\n" + DrawLotsControl.getInstance().getRatioDesc();
               break;
            case 2:
               m_tip.tipContent = "<font color=\'#00FF00\'>驱逐年兽活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每天可以驱逐年兽2次，次数每天重置。\n<font color=\'#00FF00\'>2.</font>成功驱逐年兽后，可随机获得3张福卡。\n";
               break;
            case 3:
               m_tip.tipContent = "";
         }
      }
   }
}

