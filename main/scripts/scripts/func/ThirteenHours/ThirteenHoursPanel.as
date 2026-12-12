package func.ThirteenHours
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class ThirteenHoursPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_mcMaterial:MovieClip;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_icon1:F_absGrid;
      
      private var m_icon2:F_absGrid;
      
      private var m_rewardMallList:Array;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcBg:MovieClip;
      
      private var frameBg:int = 1;
      
      private var frameClock:int = 1;
      
      private var frameSign:int = 1;
      
      private var m_signCount:int = 0;
      
      private var m_firstList:Vector.<CardItem>;
      
      private var m_seconedList:Vector.<ChangleItem>;
      
      private var m_thirdList:Vector.<ProgressItem>;
      
      private var m_btnPass1:SimpleButton;
      
      private var m_btnPass2:SimpleButton;
      
      private var m_btnPass3:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      private var m_starList:Vector.<MovieClip>;
      
      private var m_fireList:Vector.<MovieClip>;
      
      private var m_redPointList:Vector.<MovieClip>;
      
      private var m_btnSignReward:SimpleButton;
      
      private var m_gridSignReward:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_clockProgress:MovieClip;
      
      private var m_clockAnimation:MovieClip;
      
      private var m_mcClock:MovieClip;
      
      private var m_mcTip:MovieClip;
      
      private var m_txtCurProgress:TextField;
      
      private var m_btnGetStone:SimpleButton;
      
      private var m_btnFix:SimpleButton;
      
      private var m_gridClock:F_absGrid;
      
      private var m_gridVec1:Vector.<F_absGrid>;
      
      private var m_gridEffVec1:Vector.<MovieClip>;
      
      private var m_gridBuildStateVec:Vector.<MovieClip>;
      
      private var m_mcProgress1:MovieClip;
      
      private var m_rewardVec:Vector.<ExchangeItem>;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 10;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var CLOCK:Array = [125,250,375,500,625,750,875,1000];
      
      private var m_list:Array = [];
      
      public function ThirteenHoursPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("AUTUMN_HARVEST_FRUIT");
         m_rewardMallList = String(_loc1_["Param3"]).split(",");
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage3"];
         m_mc3 = m_mainView["fla_mcPage2"];
         m_mc4 = m_mainView["fla_mcPage4"];
         m_mc2.visible = false;
         m_mc3.visible = false;
         m_mc4.visible = false;
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_mcBg = m_mainView["fla_mcAnimationMain"];
         m_mcBg.gotoAndStop(m_mcBg.totalFrames);
         m_firstList = new Vector.<CardItem>();
         m_seconedList = new Vector.<ChangleItem>();
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            m_firstList.push(new CardItem(m_mc1["fla_mcCard" + (_loc6_ + 1)],_loc6_ + 1));
            m_seconedList.push(new ChangleItem(m_mc3["fla_mcChangle" + (_loc6_ + 1)],_loc6_ + 1));
            _loc6_++;
         }
         m_btnPass1 = m_mc1["fla_btnPass1"];
         m_btnPass1.addEventListener("click",onPass1);
         m_btnPass2 = m_mc1["fla_btnPass2"];
         m_btnPass2.addEventListener("click",onPass2);
         m_btnPass3 = m_mc1["fla_btnPass3"];
         m_btnPass3.addEventListener("click",onPass3);
         m_mcProgress = m_mc3["fla_mcProgress"];
         m_starList = new Vector.<MovieClip>();
         m_fireList = new Vector.<MovieClip>();
         m_redPointList = new Vector.<MovieClip>();
         _loc7_ = 0;
         while(_loc7_ < 7)
         {
            m_starList.push(m_mc3["fla_mcStar" + _loc7_]);
            m_starList[_loc7_].gotoAndStop(1);
            m_starList[_loc7_].addEventListener("click",onSignReward1);
            m_fireList.push(m_mc3["fla_mcFire" + _loc7_]);
            m_fireList[_loc7_].gotoAndStop(1);
            m_redPointList.push(m_mc3["fla_mSignRedPoint" + _loc7_]);
            m_redPointList[_loc7_].visible = false;
            _loc7_++;
         }
         m_gridSignReward = new F_absGrid(0,m_mc3["fla_gridGetReward"]);
         var _loc4_:Object = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         var _loc8_:Array = StringUtil.extractStringToArray(_loc4_["SignReward"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_loc8_[0]);
         m_gridSignReward.addOrUpdateIcon(_loc2_);
         m_btnSignReward = m_mc3["fla_btnGetReward"];
         m_btnSignReward.addEventListener("click",onSignReward);
         m_mcHad = m_mc3["fla_mcHad"];
         m_mcHad.visible = false;
         this.initPage3();
         m_rewardVec = new Vector.<ExchangeItem>();
         _loc5_ = 0;
         while(_loc5_ < this.m_pageSize)
         {
            m_rewardVec.push(new ExchangeItem(m_mc4["fla_mcExchangeItem" + _loc5_],_loc5_));
            _loc5_++;
         }
         m_btnPrePage = m_mc4["fla_mcPage"]["fla_btnPrePage"];
         m_btnNextPage = m_mc4["fla_mcPage"]["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mc4["fla_mcPage"]["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "";
         m_tip.visible = false;
         m_mcMaterial = m_mainView["fla_mcMaterial"];
         m_txtMaterial1 = m_mcMaterial["fla_txtMaterial1"];
         m_txtMaterial1.text = "0";
         m_txtMaterial2 = m_mcMaterial["fla_txtMaterial2"];
         m_txtMaterial2.text = "0";
         m_btnAdd = m_mcMaterial["fla_btnAdd1"];
         m_btnAdd.addEventListener("click",onOpenDiscount);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[1]);
         var _loc9_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[0]);
         m_icon1 = new F_absGrid(0,m_mcMaterial["fla_mcIcon1"]);
         m_icon2 = new F_absGrid(0,m_mcMaterial["fla_mcIcon2"]);
         m_icon1.addOrUpdateIcon(_loc3_);
         m_icon2.addOrUpdateIcon(_loc9_);
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function initPage3() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         m_gridClock = new F_absGrid(0,m_mc2["fla_gridMaterial"]);
         m_btnFix = m_mc2["fla_btnFix"];
         m_btnFix.addEventListener("click",onFix);
         m_gridVec1 = new Vector.<F_absGrid>();
         m_gridEffVec1 = new Vector.<MovieClip>();
         m_gridBuildStateVec = new Vector.<MovieClip>();
         m_mcHadList1 = [];
         var _loc1_:Object = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            m_gridVec1.push(new F_absGrid(0,m_mc2["fla_grid" + _loc3_]));
            m_gridVec1[_loc3_ - 1].buttonMode = true;
            m_gridVec1[_loc3_ - 1].addEventListener("click",onGridClick);
            _loc2_ = CommonUtils.readRewardArrFromXML(_loc1_["ProgressReward" + _loc3_]);
            m_gridVec1[_loc3_ - 1].addOrUpdateIcon(_loc2_[0]);
            m_gridEffVec1.push(m_mc2["fla_mcEff" + _loc3_]);
            m_gridEffVec1[_loc3_ - 1].gotoAndStop(1);
            m_gridBuildStateVec.push(m_mc2["fla_mcState" + _loc3_]);
            m_gridBuildStateVec[_loc3_ - 1].gotoAndStop(1);
            m_mcHadList1.push(m_mc2["fla_mcHad" + _loc3_]);
            m_mcHadList1[_loc3_ - 1].visible = false;
            _loc3_++;
         }
         m_mcProgress1 = m_mc2["fla_mcProgress"];
         m_mcProgress1.gotoAndStop(1);
      }
      
      private function updateGold(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridVec1.indexOf(F_absGrid(param1.currentTarget));
         AutumnHarvestFruitSend.requestAutumnHarvestFruitReward(_loc2_ + 1);
      }
      
      private function onSignReward(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(8);
      }
      
      private function onSignReward1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_starList.indexOf(MovieClip(param1.currentTarget));
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(_loc2_ + 1);
      }
      
      private function onPass1(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(200981);
         ThirteenHoursControl.getInstance().closePanel();
      }
      
      private function onPass2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(182062);
         ThirteenHoursControl.getInstance().closePanel();
      }
      
      private function onPass3(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(182072);
         ThirteenHoursControl.getInstance().closePanel();
      }
      
      private function onOpenDiscount(param1:MouseEvent) : void
      {
         ThirteenHoursControl.getInstance().openDiscountPanel();
      }
      
      private function onGetStone(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataById(23001);
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      private function onFix(param1:MouseEvent) : void
      {
         ThirteenHoursControl.getInstance().openFixPanel();
      }
      
      public function AnimationBgEnter() : void
      {
         m_mcBg.addEventListener("enterFrame",onEnterFrameBg);
         m_mcBg.gotoAndStop(1);
         frameBg = 1;
      }
      
      protected function onEnterFrameBg(param1:Event) : void
      {
         if(frameBg == m_mcBg.totalFrames)
         {
            m_mcBg.gotoAndStop(m_mcBg.totalFrames);
            m_mcBg.removeEventListener("enterFrame",onEnterFrameBg);
         }
         else
         {
            frameBg += 1;
            m_mcBg.gotoAndStop(frameBg);
         }
      }
      
      public function AnimationClock() : void
      {
         m_clockAnimation.addEventListener("enterFrame",onEnterFrameClock);
         m_clockAnimation.gotoAndStop(1);
         frameClock = 1;
         m_clockProgress.visible = false;
      }
      
      protected function onEnterFrameClock(param1:Event) : void
      {
         if(frameClock == m_clockAnimation.totalFrames)
         {
            m_clockAnimation.gotoAndStop(m_clockAnimation.totalFrames);
            m_clockAnimation.removeEventListener("enterFrame",onEnterFrameClock);
            m_clockProgress.visible = true;
         }
         else
         {
            frameClock += 1;
            m_clockAnimation.gotoAndStop(frameClock);
         }
      }
      
      public function AnimationSign() : void
      {
         m_mcProgress.addEventListener("enterFrame",onEnterFrameSign);
         m_mcProgress.gotoAndStop(1);
         frameSign = 1;
      }
      
      protected function onEnterFrameSign(param1:Event) : void
      {
         if(frameSign == int(m_signCount * 10))
         {
            if(ThirteenHoursControl.getInstance().m_signReward)
            {
               m_mcProgress.gotoAndStop(m_mcProgress.totalFrames);
            }
            else
            {
               m_mcProgress.gotoAndStop(int(m_signCount * 10));
            }
            m_mcProgress.removeEventListener("enterFrame",onEnterFrameSign);
         }
         else
         {
            frameSign += 1;
            m_mcProgress.gotoAndStop(frameSign);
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
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         AnimationBgEnter();
         this.upCurrent(m_currentPage);
         ThirteenHoursControl.getInstance()._curPage = m_currentPage;
         ThirteenHoursControl.getInstance()._isShow = false;
      }
      
      public function upCurrent(param1:int = 1) : void
      {
         m_currentPage = param1;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               m_mc4.visible = false;
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               m_mc4.visible = false;
               break;
            case 3:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = true;
         }
         m_mcMaterial.visible = m_currentPage == 2 || m_currentPage == 4;
         this.update();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc13_:int = ThirteenHoursControl.getInstance().getExchangeDataLength();
         this.m_maxPage = 0;
         if(_loc13_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc13_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc13_ / this.m_pageSize) + 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         m_mcRedPoint.visible = ThirteenHoursControl.getInstance().m_canSignToday;
         this.updatePage1();
         this.updatePage2();
         this.refreshPage();
         var _loc7_:TextField = m_mcProgress1["fla_mcPercentage"];
         var _loc3_:int = ThirteenHoursControl.getInstance().m_progressClock;
         if(_loc3_ < 1000)
         {
            _loc7_.text = int(_loc3_ / 1000 * 100) + "%";
            m_mcProgress1.gotoAndStop(int(_loc3_ / 1000 * 100));
         }
         else
         {
            _loc7_.text = "100%";
            m_mcProgress1.gotoAndStop(100);
         }
         var _loc2_:Array = [250,500,750,1000];
         var _loc11_:int = 0;
         var _loc4_:Array = ThirteenHoursControl.getInstance().m_clockList;
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            m_gridVec1[_loc5_].content.filters = ColorTool.FILTER_GREY_COLOR;
            if(int(_loc2_[_loc5_]) <= _loc3_)
            {
               m_gridEffVec1[_loc5_].gotoAndStop(2);
               m_gridBuildStateVec[_loc5_].gotoAndStop(2);
               m_gridVec1[_loc5_].content.filters = null;
               _loc11_ += 1;
            }
            else
            {
               m_gridEffVec1[_loc5_].gotoAndStop(1);
               m_gridBuildStateVec[_loc5_].gotoAndStop(1);
            }
            m_mcHadList1[_loc5_].visible = false;
            if(_loc4_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc4_.length)
               {
                  if(_loc4_[_loc8_][0] == _loc5_ + 1)
                  {
                     m_mcHadList1[_loc5_].visible = _loc4_[_loc8_][1];
                     m_gridEffVec1[_loc5_].gotoAndStop(1);
                  }
                  _loc8_++;
               }
            }
            _loc5_++;
         }
         _loc11_ -= _loc4_.length;
         m_mcRedPoint1.visible = _loc11_ > 0;
         var _loc6_:TextField = m_mcRedPoint1["fla_txtRedPointCounts"];
         _loc6_.text = _loc11_;
         var _loc9_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[0]);
         var _loc10_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[1]);
         var _loc1_:Array = ThirteenHoursControl.getInstance().m_materialArr;
         if(_loc1_.length > 0)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc1_.length)
            {
               if(_loc9_.id == _loc1_[_loc12_][0])
               {
                  _loc9_.curHeapNum = _loc1_[_loc12_][1];
                  m_txtMaterial2.text = _loc1_[_loc12_][1];
               }
               if(_loc10_.id == _loc1_[_loc12_][0])
               {
                  m_txtMaterial1.text = _loc1_[_loc12_][1];
               }
               _loc12_++;
            }
         }
         m_gridClock.addOrUpdateIcon(_loc9_);
      }
      
      private function updatePage1() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_firstList[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function updatePage2() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         frameSign = 1;
         m_mcProgress.gotoAndStop(1);
         m_signCount = ThirteenHoursControl.getInstance().m_signCount;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_seconedList[_loc1_].update();
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_starList[_loc2_].gotoAndStop(1);
            m_fireList[_loc2_].gotoAndStop(1);
            if(m_signCount >= _loc2_ + 1)
            {
               m_starList[_loc2_].gotoAndStop(2);
               m_fireList[_loc2_].gotoAndStop(2);
            }
            m_redPointList[_loc2_].visible = false;
            _loc2_++;
         }
         if(m_signCount < 7)
         {
            m_redPointList[m_signCount].visible = ThirteenHoursControl.getInstance().m_canSignToday;
         }
         m_mcHad.visible = ThirteenHoursControl.getInstance().m_signReward;
         m_btnSignReward.visible = !ThirteenHoursControl.getInstance().m_signReward;
         if(ThirteenHoursControl.getInstance().m_signCount >= 7)
         {
            m_btnSignReward.filters = null;
         }
         else
         {
            m_btnSignReward.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(m_signCount > 0)
         {
            AnimationSign();
         }
      }
      
      private function updatePage3() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_clockProgress.visible = false;
         var _loc2_:int = ThirteenHoursControl.getInstance().m_progressClock;
         m_txtCurProgress.text = _loc2_ + "/1000";
         if(_loc2_ >= 1000)
         {
            m_clockProgress.gotoAndStop(9);
         }
         _loc3_ = 0;
         while(_loc3_ < CLOCK.length)
         {
            if(_loc2_ >= CLOCK[_loc3_])
            {
               m_clockProgress.gotoAndStop(_loc3_ + 2);
            }
            _loc3_++;
         }
         var _loc1_:PropBaseData = GameData.g_propList.getProp(23001);
         _loc1_.curHeapNum = ThirteenHoursControl.getInstance().m_num;
         m_gridClock.addOrUpdateIcon(_loc1_);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            m_thirdList[_loc4_].update();
            _loc4_++;
         }
         if(ThirteenHoursControl.getInstance()._isShow)
         {
            AnimationClock();
         }
         else
         {
            m_clockAnimation.gotoAndStop(m_clockAnimation.totalFrames);
            m_clockProgress.visible = true;
         }
      }
      
      private function refreshView() : void
      {
         var _loc4_:ExchangeItem = null;
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_rewardVec[_loc3_];
            _loc1_ = AutumnHarvestFruitControl.getInstance().getExchangeDataById(_loc3_ + 1 + _loc2_);
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         m_mcTip.visible = false;
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         m_mcTip.visible = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ThirteenHoursPanel";
         mainViewClass = "SJ_ThirteenHours_Mian";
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

