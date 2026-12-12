package func.summerSea
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.ThirteenHours.ChangleItem;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.panel.DongzhuoExchangeItem;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.driveYearBeast.DriveYearBeastExchangePanel;
   import func.driveYearBeast.DriveYearBeastSend;
   import func.driveYearBeast.DriveYearBeastTaskNewPanel;
   import func.sportGameThird.SportGameThirdControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class SummerSeaPanel extends CommonWindow
   {
      
      private static var COUNT_PROGRESS:Array = [20,40,60,80,100];
      
      private static var PASS_ID:Array = [200871,181902,181912];
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcStory:MovieClip;
      
      private var m_btnStory:SimpleButton;
      
      private var m_btnPass1:SimpleButton;
      
      private var m_btnPass2:SimpleButton;
      
      private var m_mcProgress1:MovieClip;
      
      private var m_txtFixCount:TextField;
      
      private var m_btnCollect:SimpleButton;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_mcState:MovieClip;
      
      private var m_gridVec1:Vector.<F_absGrid>;
      
      private var m_gridEffVec1:Vector.<MovieClip>;
      
      private var m_mcHadList1:Array;
      
      private var m_gridVec2:Vector.<F_absGrid>;
      
      private var m_gridEffVec2:Vector.<MovieClip>;
      
      private var m_mcHadList2:Array;
      
      private var m_mcProgress2:MovieClip;
      
      private var m_txtKillCount:F_label;
      
      private var m_btnKill:SimpleButton;
      
      private var m_seconedList:Vector.<ChangleItem>;
      
      private var frameSign:int = 1;
      
      private var m_signCount:int = 0;
      
      private var m_mcProgress:MovieClip;
      
      private var m_starList:Vector.<MovieClip>;
      
      private var m_fireList:Vector.<MovieClip>;
      
      private var m_redPointList:Vector.<MovieClip>;
      
      private var m_btnSignReward:SimpleButton;
      
      private var m_gridSignReward:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnFix:SimpleButton;
      
      private var m_txtMaterial:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_icon:F_absGrid;
      
      private var m_txtMaterial1:TextField;
      
      private var m_btnAdd1:SimpleButton;
      
      private var m_icon1:F_absGrid;
      
      private var m_list:Array;
      
      private var m_data:Object;
      
      private var rewardIdList:Array;
      
      private var m_materialList:Array;
      
      private var magnifying:int = 1000;
      
      private var rewardIndex:int = 0;
      
      private var curFrame:int;
      
      private var frame:int;
      
      private var COUNT:Array = [2,5,9,14,20];
      
      private var m_rewardMallList:Array;
      
      private var m_bigRewardPanel:DriveYearBeastTaskNewPanel;
      
      private var m_exchangePanel:DriveYearBeastExchangePanel;
      
      private var m_tip:F_itemTip;
      
      public function SummerSeaPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         super.abs_initChildrenName();
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(33);
         m_rewardMallList = String(_loc1_["Param3"]).split(",");
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_mc4 = m_mainView["fla_mcPage4"];
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
         m_mcTitle.visible = false;
         m_mcStory = m_mc1["fla_mcSorty"];
         m_mcStory.gotoAndStop(1);
         m_mcStory.visible = false;
         m_btnStory = m_mc1["fla_btnSorty"];
         m_btnStory.addEventListener("click",onPass1);
         m_btnPass1 = m_mc1["fla_btnGoPass1"];
         m_btnPass1.addEventListener("click",onPass2);
         m_btnPass2 = m_mc1["fla_btnGoPass2"];
         m_btnPass2.addEventListener("click",onPass3);
         m_mcProgress1 = m_mc2["fla_mcProgress"];
         m_mcProgress1.gotoAndStop(1);
         m_txtFixCount = m_mcProgress1["fla_mcPercentage"];
         m_txtFixCount.text = "0%";
         m_btnCollect = m_mc2["fla_btnCollect"];
         m_btnCollect.addEventListener("click",onCollect);
         m_btnBuy = m_mc2["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBtnAddClick4);
         m_grid = new F_absGrid(0,m_mc2["fla_gridMaterial"] as MovieClip);
         m_mcState = m_mc2["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcHadList1 = [];
         m_gridVec1 = new Vector.<F_absGrid>();
         m_gridEffVec1 = new Vector.<MovieClip>();
         m_mcHadList2 = [];
         m_gridVec2 = new Vector.<F_absGrid>();
         m_gridEffVec2 = new Vector.<MovieClip>();
         var _loc3_:Object = SummerSeaControl.getInstance().getRewardDataById1(2);
         var _loc2_:Object = SummerSeaControl.getInstance().getRewardDataById1(1);
         _loc6_ = 1;
         while(_loc6_ <= 5)
         {
            if(_loc6_ <= 4)
            {
               m_gridVec1.push(new F_absGrid(0,m_mc2["fla_grid" + _loc6_]));
               m_gridVec1[_loc6_ - 1].buttonMode = true;
               m_gridVec1[_loc6_ - 1].addEventListener("click",onGridClick);
               _loc5_ = CommonUtils.readRewardArrFromXML(_loc3_["ProR" + _loc6_]);
               m_gridVec1[_loc6_ - 1].addOrUpdateIcon(_loc5_[0]);
               m_gridEffVec1.push(m_mc2["fla_mcEff" + _loc6_]);
               m_gridEffVec1[_loc6_ - 1].gotoAndStop(1);
               m_mcHadList1.push(m_mc2["fla_mcHad" + _loc6_]);
               m_mcHadList1[_loc6_ - 1].visible = false;
            }
            _loc6_++;
         }
         COUNT = String(_loc2_["ProArr"]).split(",");
         this.initPageTask();
         m_btnFix = m_mc2["fla_btnFix"];
         m_btnFix.addEventListener("click",onOpenFix);
         m_exchangePanel = new DriveYearBeastExchangePanel(m_mc4["fla_BeastExchange"] as MovieClip);
         m_txtMaterial = m_mc4["fla_txtMaterial1"];
         m_txtMaterial.text = "0";
         m_btnAdd = m_mc4["fla_btnAdd1"];
         m_btnAdd.visible = false;
         m_btnAdd.addEventListener("click",onBtnAddClick4);
         m_icon = new F_absGrid(0,m_mc4["fla_mcIcon1"]);
         var _loc7_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[0]);
         m_icon.addOrUpdateIcon(_loc7_);
         m_txtMaterial1 = m_mc4["fla_txtMaterial2"];
         m_txtMaterial1.text = "0";
         m_btnAdd1 = m_mc4["fla_btnAdd2"];
         m_btnAdd1.visible = false;
         m_btnAdd1.addEventListener("click",onBtnAddClick4);
         m_icon1 = new F_absGrid(0,m_mc4["fla_mcIcon2"]);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(m_rewardMallList[1]);
         m_icon1.addOrUpdateIcon(_loc4_);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 320;
         m_tip.visible = false;
         if(m_currentPage == 0)
         {
            m_tabBar.selectIndex = 1;
         }
         else
         {
            m_tabBar.selectIndex = m_currentPage;
         }
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function updateGold(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onOpenFix(param1:MouseEvent) : void
      {
         DriveYearBeastControl.getInstance().openCommit();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.upCurrent(m_currentPage);
      }
      
      public function upCurrent(param1:int = 1) : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_currentPage = param1;
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_mcTitle.gotoAndStop(m_currentPage);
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
         this.update();
      }
      
      public function update() : void
      {
         m_materialList = DriveYearBeastControl.getInstance().m_materialList;
         if(!m_mainView)
         {
            return;
         }
         this.updatePage2();
         this.updateTask();
         this.updateExchange();
      }
      
      private function updatePage2() : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         var _loc7_:int = 0;
         var _loc11_:Object = DriveYearBeastControl.getInstance().getExchangeDataById(2);
         var _loc9_:int = int(String(_loc11_["Param"]).split(",")[0]);
         var _loc10_:PropBaseData = GameData.g_propList.getProp(_loc9_);
         var _loc1_:Array = DriveYearBeastControl.getInstance().m_materialList;
         var _loc8_:int = 0;
         if(_loc1_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               if(_loc9_ == _loc1_[_loc5_][0])
               {
                  _loc8_ = int(_loc1_[_loc5_][1]);
               }
               _loc5_++;
            }
         }
         _loc10_.curHeapNum = _loc8_;
         m_grid.addOrUpdateIcon(_loc10_);
         m_mcState.gotoAndStop(1);
         var _loc3_:int = DriveYearBeastControl.getInstance().m_progress1;
         if(_loc3_ == 0)
         {
            m_txtFixCount.htmlText = "<font color=\'#FFFFFF\'>0%</font>";
         }
         else
         {
            m_txtFixCount.htmlText = "<font color=\'#FFFFFF\'>" + (_loc3_ / magnifying * 100).toFixed(1) + "%</font>";
         }
         if(_loc3_ >= magnifying)
         {
            m_txtFixCount.htmlText = "<font color=\'#FFFFFF\'>100%</font>";
         }
         m_mcProgress1.gotoAndStop(int(_loc3_ / magnifying * 100));
         var _loc6_:Array = DriveYearBeastControl.getInstance().m_proArr1;
         var _loc2_:Object = SummerSeaControl.getInstance().getRewardDataById1(2);
         var _loc4_:Array = String(_loc2_["ProArr"]).split(",");
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            m_gridVec1[_loc5_].content.filters = ColorTool.FILTER_GREY_COLOR;
            if(int(_loc4_[_loc5_]) <= _loc3_)
            {
               m_gridEffVec1[_loc5_].gotoAndStop(2);
               m_gridVec1[_loc5_].content.filters = null;
               m_mcState.gotoAndStop(_loc5_ + 2);
            }
            else
            {
               m_gridEffVec1[_loc5_].gotoAndStop(1);
            }
            m_mcHadList1[_loc5_].visible = false;
            if(_loc6_)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  if(_loc6_[_loc7_] == _loc5_ + 1)
                  {
                     m_mcHadList1[_loc5_].visible = true;
                     m_gridEffVec1[_loc5_].gotoAndStop(1);
                  }
                  _loc7_++;
               }
            }
            _loc5_++;
         }
      }
      
      private function updatePage3() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_mcProgress2.gotoAndStop(1);
         var _loc1_:int = DriveYearBeastControl.getInstance().m_progress2;
         var _loc2_:Array = DriveYearBeastControl.getInstance().m_proArr2;
         m_txtKillCount.text = _loc1_ + "/" + COUNT[4];
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            m_gridVec2[_loc3_].content.filters = ColorTool.FILTER_GREY_COLOR;
            if(COUNT[_loc3_] <= _loc1_)
            {
               m_mcProgress2.gotoAndStop(COUNT_PROGRESS[_loc3_]);
               m_gridEffVec2[_loc3_].gotoAndStop(2);
               m_gridVec2[_loc3_].content.filters = null;
            }
            else
            {
               m_gridEffVec2[_loc3_].gotoAndStop(1);
            }
            m_mcHadList2[_loc3_].visible = false;
            if(_loc2_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  if(_loc2_[_loc4_] == _loc3_ + 1)
                  {
                     m_mcHadList2[_loc3_].visible = true;
                     m_gridEffVec2[_loc3_].gotoAndStop(1);
                  }
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         if(_loc1_ >= COUNT[4])
         {
            m_btnKill.enabled = false;
            m_btnKill.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnKill.enabled = true;
            m_btnKill.filters = null;
         }
      }
      
      private function updateExchange() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = m_rewardMallList;
         if(m_materialList.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < m_materialList.length)
            {
               if(m_materialList[_loc1_][0] == _loc2_[0])
               {
                  m_txtMaterial.text = m_materialList[_loc1_][1];
               }
               if(m_materialList[_loc1_][0] == _loc2_[1])
               {
                  m_txtMaterial1.text = m_materialList[_loc1_][1];
               }
               _loc1_++;
            }
         }
         m_exchangePanel.update();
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
      
      private function refreshView() : void
      {
         var _loc4_:DongzhuoExchangeItem = null;
         var _loc1_:DongzhuoExchangeData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = m_itemList[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      private function initPageTask() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_seconedList = new Vector.<ChangleItem>();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_seconedList.push(new ChangleItem(m_mc3["fla_mcChangle" + (_loc3_ + 1)],_loc3_ + 1));
            _loc3_++;
         }
         m_mcProgress = m_mc3["fla_mcProgress"];
         m_starList = new Vector.<MovieClip>();
         m_fireList = new Vector.<MovieClip>();
         m_redPointList = new Vector.<MovieClip>();
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            m_starList.push(m_mc3["fla_mcStar" + _loc4_]);
            m_starList[_loc4_].gotoAndStop(1);
            m_starList[_loc4_].addEventListener("click",onSignReward1);
            m_fireList.push(m_mc3["fla_mcFire" + _loc4_]);
            m_fireList[_loc4_].gotoAndStop(1);
            m_redPointList.push(m_mc3["fla_mSignRedPoint" + _loc4_]);
            m_redPointList[_loc4_].visible = false;
            _loc4_++;
         }
         m_gridSignReward = new F_absGrid(0,m_mc3["fla_gridGetReward"]);
         var _loc2_:Object = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         var _loc5_:Array = StringUtil.extractStringToArray(_loc2_["SignReward"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(_loc5_[0]);
         m_gridSignReward.addOrUpdateIcon(_loc1_);
         m_btnSignReward = m_mc3["fla_btnGetReward"];
         m_btnSignReward.addEventListener("click",onSignReward);
         m_mcHad = m_mc3["fla_mcHad"];
         m_mcHad.visible = false;
      }
      
      private function updateTask() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         frameSign = 1;
         m_mcProgress.gotoAndStop(1);
         m_signCount = DriveYearBeastControl.getInstance().m_progress2;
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
         m_mcHad.visible = DriveYearBeastControl.getInstance().m_isGetZhongYi;
         m_btnSignReward.visible = !DriveYearBeastControl.getInstance().m_isGetZhongYi;
         if(m_signCount >= 7)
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
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SummerSeaPanel";
         mainViewClass = "SJ_SummerSea_Main";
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
      
      private function onSignReward(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(8);
      }
      
      private function onSignReward1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_starList.indexOf(MovieClip(param1.currentTarget));
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(_loc2_ + 1);
      }
      
      private function onBtnAddClick4(param1:MouseEvent) : void
      {
         SummerSeaControl.getInstance().openDiscountPanel();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridVec1.indexOf(F_absGrid(param1.currentTarget));
         DriveYearBeastSend.requestBigReward(_loc2_ + 1);
      }
      
      private function onGridClick1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridVec2.indexOf(F_absGrid(param1.currentTarget));
         DriveYearBeastSend.requestBeastReset(_loc2_ + 1);
      }
      
      private function onPass1(param1:MouseEvent) : void
      {
         this.hide();
         AdventureMapContorl.getInstance().openToPass(PASS_ID[0]);
      }
      
      private function onPass2(param1:MouseEvent) : void
      {
         this.hide();
         AdventureMapContorl.getInstance().openToPass(PASS_ID[1]);
      }
      
      private function onPass3(param1:MouseEvent) : void
      {
         this.hide();
         AdventureMapContorl.getInstance().openToPass(PASS_ID[2]);
      }
      
      private function onCollect(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openPanel(5);
         this.hide();
      }
      
      private function onKill(param1:MouseEvent) : void
      {
         if(DriveYearBeastControl.getInstance().m_progress2 >= COUNT[4])
         {
            return PromptControl.getInstance().autoDestroyText("已经完成抵御");
         }
         this.hide();
         AdventureMapContorl.getInstance().openToPass(181822);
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
            if(DriveYearBeastControl.getInstance().m_isGetZhongYi)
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
   }
}

