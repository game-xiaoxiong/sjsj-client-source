package func.fireWork
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.drawlots.GirdItem;
   import func.signGift.SignGiftControl;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class FireWorkPanel extends CommonWindow
   {
      
      private static var MATERIAL_ITEMID:Array = [23051,0,23052,23053];
      
      private static var MATERIAL_MALLID:Array = [0,0,1628,1629];
      
      private static var STONELIST:Array = [9401,9101,8001];
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_mc5:MovieClip;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_mcRedPoint2:MovieClip;
      
      private var m_mcRedPoint3:MovieClip;
      
      private var m_mcRedPoint4:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_mcMaterial:MovieClip;
      
      private var m_txtMaterial:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_icon:F_absGrid;
      
      private var m_log:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var m_txtProgress:TextField;
      
      private var m_mcOnlineTime:MovieClip;
      
      private var m_txtOnlineTime:TextField;
      
      private var m_rewardVec:Vector.<GridItem>;
      
      private var m_onlineVec:Vector.<OnlineRewardItem>;
      
      private var m_txtProVec:Vector.<TextField>;
      
      private var m_cardVec:Vector.<CardItem>;
      
      private var m_mcCurStone:MovieClip;
      
      private var m_mcStoneVec:Vector.<MovieClip>;
      
      private var m_mcIconCurStone:F_absGrid;
      
      private var m_mcIconStoneVec:Vector.<F_absGrid>;
      
      private var m_mcLeftStoneCount:MovieClip;
      
      private var m_txtLeftStoneCount:TextField;
      
      private var m_btnFire:SimpleButton;
      
      private var m_btnFire5:SimpleButton;
      
      private var m_mcHadBigReward:MovieClip;
      
      private var m_mcQiYuan:MovieClip;
      
      private var m_txtLeftCount:TextField;
      
      private var m_txtLeftName:TextField;
      
      private var m_btnQiYuan:SimpleButton;
      
      private var m_btnQiYuan5:SimpleButton;
      
      private var m_totalSignVec:Vector.<GirdItem>;
      
      private var m_signVec:Vector.<GirdItem>;
      
      private var m_currentTotalDay:TextField;
      
      private var m_mcProgressSign:MovieClip;
      
      private var m_signFrame:Array = [10,35,65,100];
      
      public function FireWorkPanel()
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
         m_tabBar.setButtonVisible(3,false);
         m_tabBar.setButtonVisible(4,false);
         m_currentPage = 1;
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint2 = m_mainView["fla_mcRedPoint2"];
         m_mcRedPoint2.visible = false;
         m_mcRedPoint3 = m_mainView["fla_mcRedPoint3"];
         m_mcRedPoint3.visible = false;
         m_mcRedPoint4 = m_mainView["fla_mcRedPoint4"];
         m_mcRedPoint4.visible = false;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_mc4 = m_mainView["fla_mcPage4"];
         m_mc5 = m_mainView["fla_mcPage5"];
         m_mcMaterial = m_mainView["fla_mcMaterial"];
         m_txtMaterial = m_mcMaterial["fla_txtMaterial"];
         m_txtMaterial.text = "0";
         m_btnAdd = m_mcMaterial["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onBtnAddClick);
         m_btnAdd.visible = false;
         m_icon = new F_absGrid(0,m_mcMaterial["fla_mcIcon"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(MATERIAL_ITEMID[0]);
         m_icon.addOrUpdateIcon(_loc1_);
         m_log = m_mcMaterial["fla_mcLog"];
         m_log.gotoAndStop(1);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         this.initPage1();
         this.initPage5();
      }
      
      private function initPage1() : void
      {
         var _loc1_:int = 0;
         m_mcProgress = m_mc1["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_mcProgress["fla_mcPercentage"];
         m_mcPercentage.visible = false;
         m_txtProgress = m_mc1["fla_txtProgress"];
         m_txtProgress.text = "0";
         m_mcOnlineTime = m_mc1["fla_mcOnlineTime"];
         m_txtOnlineTime = m_mcOnlineTime["fla_txtOnlineTime"];
         m_rewardVec = new Vector.<GridItem>();
         m_onlineVec = new Vector.<OnlineRewardItem>();
         m_txtProVec = new Vector.<TextField>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_rewardVec.push(new GridItem(m_mc1["fla_grid" + _loc1_],_loc1_ + 1));
            m_txtProVec.push(m_mc1["fla_txtPro" + (_loc1_ + 1)]);
            if(_loc1_ < 4)
            {
               m_onlineVec.push(new OnlineRewardItem(m_mc1["fla_mcItem" + (_loc1_ + 1)],_loc1_ + 1));
            }
            _loc1_++;
         }
         m_btnDonate = m_mc1["fla_btnDonate"];
         m_btnDonate.addEventListener("click",onDonate);
      }
      
      private function initPage2() : void
      {
         var _loc1_:int = 0;
         m_cardVec = new Vector.<CardItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardVec.push(new CardItem(m_mc2["fla_mcTaskItem" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      private function initPage3() : void
      {
         var _loc1_:int = 0;
         m_mcCurStone = m_mc3["fla_mcCurStone"];
         m_mcCurStone.gotoAndStop(1);
         m_mcIconCurStone = new F_absGrid(0,m_mc3["fla_mcIconCurReward"]);
         m_mcIconCurStone.buttonMode = true;
         m_mcStoneVec = new Vector.<MovieClip>();
         m_mcIconStoneVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_mcStoneVec.push(m_mc3["fla_mcStone" + (_loc1_ + 1)]);
            m_mcStoneVec[_loc1_].gotoAndStop(3);
            m_mcIconStoneVec.push(new F_absGrid(0,m_mc3["fla_mcIconReward" + (_loc1_ + 1)]));
            m_mcIconStoneVec[_loc1_].buttonMode = true;
            _loc1_++;
         }
         m_mcLeftStoneCount = m_mc3["fla_mcLeftCount"];
         m_txtLeftStoneCount = m_mcLeftStoneCount["fla_txtCount"];
         m_btnFire = m_mc3["fla_btnFire"];
         m_btnFire.addEventListener("click",onFire1);
         m_btnFire5 = m_mc3["fla_btnFire5"];
         m_btnFire5.addEventListener("click",onFire5);
      }
      
      private function initPage4() : void
      {
         m_mcHadBigReward = m_mc4["fla_mcHad"];
         m_mcHadBigReward.visible = false;
         m_mcQiYuan = m_mc4["fla_mcQiYuan"];
         m_txtLeftCount = m_mcQiYuan["fla_txtCount"];
         m_txtLeftName = m_mcQiYuan["fla_txtName"];
         m_btnQiYuan = m_mc4["fla_btnQiYuan"];
         m_btnQiYuan.addEventListener("click",onQiYuan1);
         m_btnQiYuan5 = m_mc4["fla_btnQiYuan5"];
         m_btnQiYuan5.addEventListener("click",onQiYuan5);
      }
      
      private function initPage5() : void
      {
         var _loc1_:int = 0;
         m_totalSignVec = new Vector.<GirdItem>();
         m_signVec = new Vector.<GirdItem>();
         _loc1_ = 0;
         while(_loc1_ < 14)
         {
            if(_loc1_ < 4)
            {
               m_totalSignVec.push(new GirdItem(m_mc5["fla_mcTotalSign" + (_loc1_ + 1)],_loc1_ + 1,5));
            }
            m_signVec.push(new GirdItem(m_mc5["fla_mcSign" + (_loc1_ + 1)],_loc1_ + 1,6));
            _loc1_++;
         }
         m_currentTotalDay = m_mc5["fla_txtSignDay"];
         m_mcProgressSign = m_mc5["fla_mcProgress"];
         m_mcProgressSign.gotoAndStop(1);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = true;
               m_log.gotoAndStop(1);
               m_mcMaterial.visible = false;
               break;
            case 1:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mcMaterial.visible = true;
         }
         this.updatePage1();
         this.updatePage5();
         this.showTips(m_currentPage);
         var _loc1_:Array = FireWorkControl.getInstance().m_materialList;
         var _loc2_:int = int(MATERIAL_ITEMID[0]);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(_loc2_);
         m_txtMaterial.text = "0";
         if(_loc4_ != null)
         {
            m_icon.addOrUpdateIcon(_loc4_);
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc1_[_loc3_][0] == _loc2_)
               {
                  m_txtMaterial.text = _loc1_[_loc3_][1];
               }
               _loc3_++;
            }
         }
      }
      
      public function updatePage1() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         _loc1_ = null;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 7)
         {
            m_rewardVec[_loc5_].update();
            if(_loc5_ < 4)
            {
               m_onlineVec[_loc5_].update();
            }
            _loc1_ = FireWorkControl.getInstance().getRewardDataById(_loc5_ + 1);
            m_txtProVec[_loc5_].text = _loc1_["Value"];
            _loc5_++;
         }
         _loc1_ = FireWorkControl.getInstance().getRewardDataById(7);
         var _loc7_:int = int(_loc1_["Value"]);
         m_mcProgress.gotoAndStop(int(FireWorkControl.getInstance().m_allProgress / _loc7_ * 100));
         m_mcPercentage.text = FireWorkControl.getInstance().m_allProgress + "/" + _loc7_;
         m_txtProgress.text = FireWorkControl.getInstance().m_allProgress;
         var _loc2_:Number = FireWorkControl.getInstance().m_onlineTime + FireWorkControl.getInstance().m_deltaTime / 1000;
         var _loc9_:int = Math.floor(_loc2_ / 60);
         var _loc8_:int = Math.floor(_loc2_ % 60);
         var _loc6_:String = "00";
         var _loc3_:String = "00";
         if(_loc9_ > 0)
         {
            if(_loc9_.toString().length == 1)
            {
               _loc6_ = "0" + _loc9_.toString();
            }
            else
            {
               _loc6_ = _loc9_.toString();
            }
         }
         if(_loc8_ > 0)
         {
            if(_loc8_.toString().length == 1)
            {
               _loc3_ = "0" + _loc8_.toString();
            }
            else
            {
               _loc3_ = _loc8_.toString();
            }
         }
         m_txtOnlineTime.text = "在线时间:" + _loc6_ + ":" + _loc3_;
         m_mcOnlineTime.visible = _loc9_ <= 30;
      }
      
      public function updatePage2() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function updatePage3() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Object = FireWorkControl.getInstance().getFireDataById(1);
         var _loc2_:Array = CommonUtils.readRewardArrFromXML(_loc1_["BigReward"]);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_mcStoneVec[_loc4_].gotoAndStop(3);
            m_mcIconStoneVec[_loc4_].addOrUpdateIcon(_loc2_[_loc4_]);
            _loc4_++;
         }
         var _loc5_:Array = StringUtil.extractStringToArrayInArray(_loc1_["BigReward"]);
         if(FireWorkControl.getInstance().m_stoneState1 == 0)
         {
            m_mcStoneVec[0].gotoAndStop(2);
            m_mcCurStone.gotoAndStop(1);
            m_mcIconCurStone.addOrUpdateIcon(_loc2_[0]);
            _loc3_ = 1;
         }
         else
         {
            m_mcStoneVec[0].gotoAndStop(1);
            if(FireWorkControl.getInstance().m_stoneState2 == 0)
            {
               m_mcStoneVec[1].gotoAndStop(2);
               m_mcCurStone.gotoAndStop(2);
               m_mcIconCurStone.addOrUpdateIcon(_loc2_[1]);
               _loc3_ = 2;
            }
            else
            {
               m_mcStoneVec[1].gotoAndStop(1);
               m_mcIconCurStone.addOrUpdateIcon(_loc2_[2]);
               _loc3_ = 3;
               if(FireWorkControl.getInstance().m_stoneState3 == 0)
               {
                  m_mcCurStone.gotoAndStop(3);
                  m_mcStoneVec[2].gotoAndStop(2);
               }
               else
               {
                  m_mcCurStone.gotoAndStop(4);
                  m_mcStoneVec[2].gotoAndStop(1);
               }
            }
         }
         m_mcLeftStoneCount.visible = FireWorkControl.getInstance().m_lotteryStoneCount < int(_loc5_[2][2]);
         m_txtLeftStoneCount.text = FireWorkControl.getInstance().m_lotteryStoneCount + "/" + int(_loc5_[_loc3_ - 1][2]);
      }
      
      private function updatePage4() : void
      {
         m_mcHadBigReward.visible = FireWorkControl.getInstance().m_clotheState;
         m_mcQiYuan.visible = !FireWorkControl.getInstance().m_clotheState;
         var _loc1_:Object = FireWorkControl.getInstance().getQiFuDataById(1);
         var _loc3_:String = _loc1_["BigReward"];
         m_txtLeftCount.text = FireWorkControl.getInstance().m_lotteryClotheCount + "/" + _loc3_.split(",")[2];
         var _loc2_:PropBaseData = GameData.g_propList.getProp(int(_loc3_.split(",")[0]));
         if(_loc2_ != null)
         {
            m_txtLeftName.text = _loc2_.name;
         }
      }
      
      private function updatePage5() : void
      {
         var _loc2_:int = 0;
         m_currentTotalDay.text = SignGiftControl.getInstance().m_signDay;
         m_mcProgressSign.gotoAndStop(1);
         var _loc1_:Array = SignGiftControl.getInstance().DAY_LIST;
         _loc2_ = 0;
         while(_loc2_ < 14)
         {
            if(_loc2_ < 4)
            {
               m_totalSignVec[_loc2_].update();
               if(SignGiftControl.getInstance().m_signDay >= _loc1_[_loc2_])
               {
                  m_mcProgressSign.gotoAndStop(m_signFrame[_loc2_]);
               }
            }
            m_signVec[_loc2_].update();
            _loc2_++;
         }
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:TextField = null;
         var _loc5_:TextField = null;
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
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FireWorkPanel";
         mainViewClass = "SJ_FireWorkPanel_Main";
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
      
      private function onDonate(param1:MouseEvent) : void
      {
         FireWorkSend.requestDonate();
      }
      
      private function onBtnAddClick(param1:MouseEvent) : void
      {
         var _loc3_:MallData = null;
         var _loc2_:int = int(MATERIAL_MALLID[m_currentPage - 1]);
         _loc3_ = MallDataControl.getInstance().getMallDataByIndex(_loc2_);
         ShopControl.getInstance().openBuyWindow(_loc3_.prop,2,0,_loc3_,true);
      }
      
      private function onFire1(param1:MouseEvent) : void
      {
         FireWorkControl.getInstance().lotteryType = 1;
         FireWorkSend.requestLottery(1,1);
      }
      
      private function onFire5(param1:MouseEvent) : void
      {
         FireWorkControl.getInstance().lotteryType = 5;
         FireWorkSend.requestLottery(1,5);
      }
      
      private function onQiYuan1(param1:MouseEvent) : void
      {
         FireWorkControl.getInstance().lotteryType = 1;
         FireWorkSend.requestLottery(2,1);
      }
      
      private function onQiYuan5(param1:MouseEvent) : void
      {
         FireWorkControl.getInstance().lotteryType = 5;
         FireWorkSend.requestLottery(2,5);
      }
      
      private function showTips(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_tip.tipContent = "<font color=\'#00FF00\'>夏日签到活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日登录游戏，即可直接领取当天的签到奖励。\n<font color=\'#00FF00\'>2.</font>若错过登录，可通过花费元宝进行补签。补签后，可领取该天奖励，且计入累计登录天数。\n<font color=\'#00FF00\'>3.</font>当累计登录天数达到指定天数时，还可领取额外的累计登录奖励。\n";
               break;
            case 1:
               m_tip.tipContent = "<font color=\'#00FF00\'>篝火狂欢活动规则：</font>\n<font color=\'#00FF00\'>1.</font>累计在线时长达到指定要求，即可领取骰子和椰香奶糕。\n<font color=\'#00FF00\'>2.</font>夏日骰子可用于夏日漫游活动，将木材投入篝火，可为全服进度加速。\n<font color=\'#00FF00\'>3.</font>全服进度共享，达标即可领取丰厚奖励。";
               break;
            case 2:
               m_tip.tipContent = "<font color=\'#00FF00\'>烟火寄梦活动规则：</font>\n<font color=\'#00FF00\'>1.</font>点燃庆典焰火进行抽奖，达到指定的次数可获得盛焰好礼(高级星魂石)。\n<font color=\'#00FF00\'>2.</font>盛焰好礼：累计抽奖120次必出铄日石，累计抽奖240次必出火流星，累计抽奖360次必出兑雷石。\n<font color=\'#00FF00\'>3.</font>3个盛焰好礼都抽到后，后续抽奖都不会再获得这3种奖励。\n<font color=\'#00FF00\'>烟火寄梦概率说明：</font>\n" + FireWorkControl.getInstance().getRatioDesc1();
               break;
            case 3:
               m_tip.tipContent = "<font color=\'#00FF00\'>燃灯祈福活动规则：</font>\n<font color=\'#00FF00\'>1.</font>消耗庆典孔明灯进行祈福，达到指定的抽奖次数可获得周年纪念时装。\n<font color=\'#00FF00\'>2.</font>累计抽奖36次必出周年纪念时装。\n<font color=\'#00FF00\'>3.</font>纪念时装获得后，后续抽奖不会再获得时装奖励。\n<font color=\'#00FF00\'>燃灯祈福概率说明：</font>\n" + FireWorkControl.getInstance().getRatioDesc2();
         }
      }
   }
}

