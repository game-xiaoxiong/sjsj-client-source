package func.ZhouYuActivity
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dongzhuoExchange.DongzhuoExchangeControl;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.panel.DongzhuoExchangeItem;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import func.sportGameThird.SportGameThirdControl;
   import func.summerSea.SummerSeaControl;
   import newFunc.dailyQuestioning.DailyQuestioningCallback;
   import newFunc.dailyQuestioning.DailyQuestioningControl;
   import newFunc.scorpion.scorpionControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class ZhouYuActivityPanel extends CommonWindow
   {
      
      private var m_mc2:MovieClip;
      
      private var m_mc1:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_itemList:Array;
      
      private var m_tageList:Array;
      
      private var m_gridList:Array;
      
      private var m_mcHadList:Array;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnCost:SimpleButton;
      
      private var m_btnQiYuan:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var rewardProgressList:Array;
      
      private var m_arr:Array;
      
      private var rewardTageList:Array = [250,500,750,1000];
      
      private var magnifying:int = 1000;
      
      private var m_currentPage:int;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 10;
      
      private var m_list:Array;
      
      private var m_index:int;
      
      private var m_bgState:MovieClip;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_gridReward:F_absGrid;
      
      private var m_gridMaterial:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcAnimationVec:Vector.<MovieClip>;
      
      private var m_btnDiscount:SimpleButton;
      
      private var costIdList:Array;
      
      private var rewardIdList:Array;
      
      private var m_data:Object;
      
      private var m_btnPass1:SimpleButton;
      
      private var m_btnPass2:SimpleButton;
      
      private var m_btnPass3:SimpleButton;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_btnAdd1:SimpleButton;
      
      private var m_btnAdd2:SimpleButton;
      
      private var m_btnGift:SimpleButton;
      
      private var m_btnCloseMc:SimpleButton;
      
      private var m_tab1:SimpleButton;
      
      private var m_tab2:SimpleButton;
      
      private var m_tab3:SimpleButton;
      
      private var m_txtDate:TextField;
      
      public function ZhouYuActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = -55;
         m_mainView.x = -15;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 2;
         m_mc1 = m_mainView["fla_BeastPass"];
         m_mc1.visible = false;
         m_mc2 = m_mainView["fla_BeastBigReward"];
         m_mc2.visible = false;
         m_mc3 = m_mainView["fla_BeastExchange"];
         m_mc3.visible = false;
         m_btnQiYuan = m_mc2["fla_btnQiYuan"];
         m_btnPass1 = m_mc1["fla_btnPass1"];
         m_btnPass1.addEventListener("click",onGo1);
         m_btnPass2 = m_mc1["fla_btnPass2"];
         m_btnPass2.addEventListener("click",onGo);
         m_btnQiYuan.addEventListener("click",onQiYuan);
         m_btnPass3 = m_mc1["fla_btnPass3"];
         m_btnPass3.addEventListener("click",onGo2);
         m_bgState = m_mc2["fla_mcState"];
         m_bgState.gotoAndStop(1);
         m_itemList = [];
         m_tageList = [];
         m_gridList = [];
         m_mcHadList = [];
         m_gunziVec = new Vector.<F_absGrid>();
         m_gunziEffVec = new Vector.<MovieClip>();
         m_data = SummerSeaControl.getInstance().getRewardDataById(1);
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["ProgressReward"]);
         var _loc2_:Array = String(m_data["ProgressReward"]).split(";");
         rewardProgressList = ToNumberArray(m_data["Progress"]);
         m_btnCost = m_mc2["fla_btnCost"];
         m_btnCost.addEventListener("click",onCost);
         m_btnGo = m_mc2["fla_btnGo"];
         m_btnGo.addEventListener("click",onGoClick2);
         m_mcProgress = m_mc2["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_mc2["fla_mcProgress"]["fla_mcPercentage"];
         m_gridReward = new F_absGrid(0,m_mc2["fla_gridReward"]);
         var _loc3_:PropBaseData = rewardIdList[0];
         m_gridReward.addOrUpdateIcon(_loc3_);
         m_gridReward.addEventListener("click",onReward);
         m_gridMaterial = new F_absGrid(0,m_mc2["fla_gridMaterial"]);
         m_mcHad = m_mc2["fla_mcHad"];
         m_mcHad.visible = false;
         magnifying = int(m_data["TotalProgress"]);
         m_btnDiscount = m_mc2["fla_btnBuy"];
         m_btnDiscount.addEventListener("click",onClickDiscount);
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_itemList.push(new DongzhuoExchangeItem(m_mc3["fla_mcExchangeItem" + _loc1_] as MovieClip,DongzhuoExchangeData.getExchangeDataByIndex(_loc1_)));
            _loc1_++;
         }
         var _loc4_:MovieClip = m_mc3["fla_mcPage"];
         m_btnPrePage = _loc4_["fla_btnPrePage"];
         m_btnNextPage = _loc4_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc4_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
      }
      
      private function onOpenMc1(param1:MouseEvent) : void
      {
         this.m_currentPage = 1;
         this.update();
      }
      
      private function onOpenMc2(param1:MouseEvent) : void
      {
         this.m_currentPage = 2;
         this.update();
      }
      
      private function onOpenMc3(param1:MouseEvent) : void
      {
         this.m_currentPage = 3;
         this.update();
      }
      
      private function onCloseMc(param1:MouseEvent) : void
      {
         this.m_currentPage = 0;
         this.update();
      }
      
      private function onClickDiscount(param1:MouseEvent) : void
      {
         ZhouYuActivityControl.getInstance().openDiscountPanel();
      }
      
      private function onClickReward(param1:MouseEvent) : void
      {
         ZhouYuActivitySend.requestReward(100);
      }
      
      private function onGuide(param1:MouseEvent) : void
      {
         ZhouYuGuideControl.getInstance().showGuide(80);
      }
      
      private function onGoClick1(param1:MouseEvent) : void
      {
         ZhouYuActivityControl.getInstance().openInjectPanel();
      }
      
      private function onGoClick2(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openPanel(5);
         scorpionControl.getInstance().closePanel();
         this.hide();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         this.update();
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
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ZhouYuActivity";
         mainViewClass = "ZhouYuActivityPanel";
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
         if(!m_mainView)
         {
            return;
         }
         m_arr = ZhouYuActivityControl.getInstance().arr;
         var _loc2_:int = 3 - ZhouYuActivityControl.getInstance().leftCount;
         var _loc6_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc4_:int = ZhouYuActivityControl.getInstance().time;
         var _loc5_:int = _loc4_ - _loc6_;
         if(_loc5_ > 0)
         {
         }
         var _loc1_:Array = DongzhuoExchangeControl.getInstance().m_resArr;
         costIdList = CommonUtils.readRewardArrFromXML(m_data["ProcessItem"]);
         var _loc3_:PropBaseData = costIdList[0];
         if(_loc1_ != null)
         {
            _loc3_.curHeapNum = _loc1_[_loc3_.id];
         }
         m_gridMaterial.addOrUpdateIcon(_loc3_);
         m_mcHad.visible = ZhouYuActivityControl.getInstance().isGet;
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage)
         {
            case 0:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               break;
            case 1:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               updateReward();
               break;
            case 3:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               updateExchange();
         }
      }
      
      public function updateMaterial() : void
      {
         var _loc1_:Array = null;
         _loc1_ = ZhouYuActivityControl.getInstance().m_arr;
      }
      
      private function updateReward() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = ZhouYuActivityControl.getInstance().progress;
         m_mcPercentage.htmlText = ZhouYuActivityControl.getInstance().getPercentStr(_loc1_,magnifying);
         m_mcProgress.gotoAndStop(int(_loc1_ / magnifying * 100));
         _loc2_ = 0;
         while(_loc2_ < rewardTageList.length)
         {
            if(rewardTageList[_loc2_] <= _loc1_)
            {
               m_bgState.gotoAndStop(_loc2_ + 2);
            }
            _loc2_++;
         }
         if(!ZhouYuActivityControl.getInstance().isGet)
         {
            if(_loc1_ >= magnifying)
            {
               m_gridReward.content.filters = [];
            }
            else
            {
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
      
      private function updateExchange() : void
      {
         var _loc1_:int = 0;
         this.m_list = DongzhuoExchangeData.getExchangeList();
         if(this.m_mainView)
         {
            _loc1_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc1_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc1_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 0;
            }
            this.refreshPage();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         ZhouYuActivityControl.getInstance().showPage(this.m_tabBar.selectIndex);
         update();
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         hide();
         AdventureMapContorl.getInstance().openToPass(182132);
      }
      
      private function onGo1(param1:MouseEvent) : void
      {
         hide();
         AdventureMapContorl.getInstance().openToPass(201021);
      }
      
      private function onGo2(param1:MouseEvent) : void
      {
         hide();
         AdventureMapContorl.getInstance().openToPass(182142);
      }
      
      private function onCost(param1:MouseEvent) : void
      {
         ZhouYuActivityControl.getInstance().openSacrificePanel();
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         DongzhuoSend.requestGetReward();
      }
      
      private function onQiYuan(param1:MouseEvent) : void
      {
         if(DailyQuestioningCallback.judge == 1)
         {
            PromptControl.getInstance().autoDestroyText("今日对答已完成,明天再来");
         }
         else
         {
            DailyQuestioningControl.getInstance().openPanel();
         }
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridList.indexOf(F_absGrid(param1.currentTarget));
         ZhouYuActivitySend.requestReward(100);
      }
      
      public function AnimationStart() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_mcAnimationVec[_loc1_].addEventListener("enterFrame",onEnterFrame);
            m_mcAnimationVec[_loc1_].gotoAndPlay(1);
            m_mcAnimationVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            m_mcAnimationVec[_loc3_].visible = true;
            _loc3_++;
         }
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(_loc2_.totalFrames);
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

