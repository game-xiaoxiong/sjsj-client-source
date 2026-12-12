package func.zhenZhangLiao
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.stormSoonCome.StormSoonExchangeData;
   import func.stormSoonCome.StormSoonExchangeItem;
   import func.yuanxiao.YuanXiaoControl;
   import func.yuanxiao.YuanXiaoData;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   
   public class ZhenZhangLiaoPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_openPage:int;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_btnAdd1:SimpleButton;
      
      private var m_btnAdd2:SimpleButton;
      
      private var m_btnGift:SimpleButton;
      
      private var m_btnQiYuan:SimpleButton;
      
      private var m_btnCloseMc:SimpleButton;
      
      private var m_tab1:SimpleButton;
      
      private var m_tab2:SimpleButton;
      
      private var m_tab3:SimpleButton;
      
      private var m_tab4:SimpleButton;
      
      private var m_txtDate:TextField;
      
      private var m_btnPass1:SimpleButton;
      
      private var m_btnPass2:SimpleButton;
      
      private var m_btnPass3:SimpleButton;
      
      private var m_data:Object;
      
      private var magnifying:int = 1000;
      
      private var m_gridList:Array;
      
      private var m_mcHadList:Array;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_proVec:Vector.<MovieClip>;
      
      private var rewardProgressList:Array;
      
      private var rewardTageList:Array = [];
      
      private var LIGHT_BG:Array = [100,200,300,400,500,600,700,800,1000];
      
      private var m_arr:Array;
      
      private var costIdList:Array;
      
      private var m_mcPercentage:TextField;
      
      private var m_gridMaterial:F_absGrid;
      
      private var m_btnCost:SimpleButton;
      
      private var m_mcState:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_pointVec:Vector.<MovieClip>;
      
      private var m_mcProgress1:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_tip1:F_itemTip;
      
      private var m_list:Array;
      
      private var m_itemList:Array;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 10;
      
      private var m_materialId1:int;
      
      private var m_materialId2:int;
      
      public function ZhenZhangLiaoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 0;
         m_mainView.x = -15;
         m_currentPage = m_openPage;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc1.visible = false;
         m_mc2 = m_mainView["fla_mc2"];
         m_mc2.visible = false;
         m_mc3 = m_mainView["fla_mc3"];
         m_mc3.visible = false;
         m_txtMaterial1 = m_mainView["fla_mcMaterial1"]["fla_txtMaterial"];
         m_txtMaterial2 = m_mainView["fla_mcMaterial2"]["fla_txtMaterial"];
         m_btnAdd1 = m_mainView["fla_mcMaterial1"]["fla_btnAdd"];
         m_btnAdd1.visible = false;
         m_btnAdd2 = m_mainView["fla_mcMaterial2"]["fla_btnAdd"];
         m_btnAdd2.visible = false;
         m_btnGift = m_mainView["fla_btnGift"];
         m_btnGift.addEventListener("click",onClickDiscount);
         m_btnCloseMc = m_mainView["fla_btnCloseMc"];
         m_btnCloseMc.addEventListener("click",onCloseMc);
         m_btnCloseMc.visible = false;
         m_tab1 = m_mainView["fla_btnPage1"];
         m_tab1.addEventListener("click",onOpenMc1);
         m_tab2 = m_mainView["fla_btnPage2"];
         m_tab2.addEventListener("click",onOpenMc2);
         m_tab3 = m_mainView["fla_btnPage3"];
         m_tab3.addEventListener("click",onOpenMc3);
         m_tab4 = m_mainView["fla_btnPage4"];
         m_tab4.addEventListener("click",onOpenMc4);
         m_txtDate = m_mainView["fla_txtDate"];
         var _loc10_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("COLLECT_ZHANGLIAO");
         var _loc13_:String = _loc10_["Param1"];
         var _loc9_:String = _loc10_["Param3"];
         var _loc2_:Array = _loc13_.split(";");
         var _loc8_:Array = _loc9_.split(",");
         _loc11_ = [];
         _loc12_ = [];
         _loc11_ = _loc2_[0].split(",");
         _loc12_ = _loc2_[1].split(",");
         m_txtDate.text = "活动时间: " + _loc11_[0] + "." + _loc11_[1] + "-" + _loc12_[0] + "." + _loc12_[1];
         m_materialId1 = _loc8_[0];
         m_materialId2 = _loc8_[1];
         m_btnPass1 = m_mc1["fla_btnPass1"];
         m_btnPass1.addEventListener("click",onGo1);
         m_btnPass2 = m_mc1["fla_btnPass2"];
         m_btnPass2.addEventListener("click",onGo2);
         m_btnPass3 = m_mc1["fla_btnPass3"];
         m_btnPass3.addEventListener("click",onGo3);
         m_gridList = [];
         m_mcHadList = [];
         List = [];
         m_gunziEffVec = new Vector.<MovieClip>();
         m_proVec = new Vector.<MovieClip>();
         m_data = ZhenZhangLiaoControl.getInstance().getRewardDataById(1);
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = CommonUtils.readRewardArrFromXML(m_data["ProR" + (_loc3_ + 1)]);
            m_gunziEffVec.push(m_mc2["fla_mcEff" + (_loc3_ + 1)]);
            m_gunziEffVec[_loc3_].gotoAndStop(1);
            m_gridList.push(new F_absGrid(_loc3_,m_mc2["fla_grid" + (_loc3_ + 1)]));
            m_mcHadList.push(m_mc2["fla_mcHad" + (_loc3_ + 1)]);
            m_mcHadList[_loc3_].visible = false;
            _loc6_ = _loc1_[0];
            m_gridList[_loc3_].addOrUpdateIcon(_loc6_);
            m_gridList[_loc3_].addEventListener("click",onReward);
            _loc5_ = m_data["ProArr"];
            rewardTageList = _loc5_.split(",");
            _loc3_++;
         }
         rewardProgressList = ToNumberArray(m_data["ProArr"]);
         m_btnCost = m_mc2["fla_btnCost"];
         m_btnCost.addEventListener("click",onCost);
         m_gridMaterial = new F_absGrid(0,m_mc2["fla_gridMaterial"]);
         m_mcProgress = m_mc2["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_mcProgress["fla_mcPercentage"];
         m_mcPercentage.text = "0/" + magnifying;
         m_mcState = m_mc2["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_itemList = [];
         _loc4_ = 0;
         while(_loc4_ < m_pageSize)
         {
            m_itemList.push(new StormSoonExchangeItem(m_mc3["fla_mcExchangeItem" + _loc4_] as MovieClip,StormSoonExchangeData.getExchangeDataByIndex(_loc4_)));
            _loc4_++;
         }
         var _loc7_:MovieClip = m_mc3["fla_mcPage"];
         m_btnPrePage = _loc7_["fla_btnPrePage"];
         m_btnNextPage = _loc7_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc7_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_tip1 = new F_itemTip(m_mainView["fla_btnPage4"]);
         m_tip1.tipWidth = 100;
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridList.indexOf(F_absGrid(param1.currentTarget));
         ZhenZhangLiaoSend.requestProgressReward(rewardProgressList[_loc2_]);
      }
      
      private function onSignReward(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(8);
      }
      
      private function onSignReward1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pointVec.indexOf(MovieClip(param1.currentTarget));
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(_loc2_ + 1);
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
      
      private function onOpenMc4(param1:MouseEvent) : void
      {
         this.m_currentPage = 4;
         if(YuanXiaoData.getInstance().iLeaveTime <= 0)
         {
            PromptControl.getInstance().autoDestroyText("今日次数已用完");
            return;
         }
         YuanXiaoControl.getInstance().openGamePanel();
         this.update();
      }
      
      private function onCloseMc(param1:MouseEvent) : void
      {
         this.m_currentPage = 0;
         this.update();
      }
      
      public function openPage(param1:int) : void
      {
         m_openPage = param1;
         this.m_currentPage = param1;
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_arr = ZhenZhangLiaoControl.getInstance().m_proRewardArr;
         m_btnCloseMc.visible = this.m_currentPage != 0 && this.m_currentPage != 4;
         m_btnCloseMc.x = 800;
         m_btnCloseMc.y = 75;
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
               m_btnCloseMc.y = 95;
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               m_btnCloseMc.x = 690;
               m_btnCloseMc.y = 50;
               updateReward();
               break;
            case 3:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               m_btnCloseMc.x = 805;
               m_btnCloseMc.y = 85;
               updateExchange();
               break;
            case 4:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               updateWanFa();
         }
         var _loc1_:Array = ZhenZhangLiaoControl.getInstance().m_materialArr;
         costIdList = CommonUtils.readRewardArrFromXML(m_data["Param"]);
         var _loc2_:PropBaseData = costIdList[0];
         _loc2_.curHeapNum = 0;
         m_gridMaterial.addOrUpdateIcon(_loc2_);
         m_txtMaterial1.text = 0;
         m_txtMaterial2.text = 0;
         if(_loc1_ != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc2_.id == _loc1_[_loc3_][0])
               {
                  _loc2_.curHeapNum = _loc1_[_loc3_][1];
               }
               if(m_materialId1 == _loc1_[_loc3_][0])
               {
                  m_txtMaterial1.text = _loc1_[_loc3_][1];
               }
               if(m_materialId2 == _loc1_[_loc3_][0])
               {
                  m_txtMaterial2.text = _loc1_[_loc3_][1];
               }
               _loc3_++;
            }
            m_gridMaterial.addOrUpdateIcon(_loc2_);
         }
         m_tip1.tipContent = "今日剩余次数:" + YuanXiaoData.getInstance().iLeaveTime + "/3";
      }
      
      private function updateReward() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = ZhenZhangLiaoControl.getInstance().m_progress;
         m_mcPercentage.htmlText = ZhenZhangLiaoControl.getInstance().getPercentStr(_loc1_,magnifying);
         m_mcProgress.gotoAndStop(int(_loc1_ / magnifying * 100));
         m_mcState.gotoAndStop(1);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(rewardTageList[_loc2_] * 10 > _loc1_)
            {
               m_gridList[_loc2_].enabled = false;
               m_gunziEffVec[_loc2_].gotoAndStop(1);
               m_gridList[_loc2_].buttonMode = false;
            }
            else
            {
               m_gridList[_loc2_].enabled = true;
               m_gunziEffVec[_loc2_].gotoAndStop(2);
               m_gridList[_loc2_].buttonMode = true;
               m_mcState.gotoAndStop(_loc2_ + 2);
            }
            m_mcHadList[_loc2_].visible = false;
            _loc2_++;
         }
         if(m_arr != null)
         {
            _loc3_ = 0;
            while(_loc3_ < m_arr.length)
            {
               _loc4_ = 0;
               while(_loc4_ < rewardProgressList.length)
               {
                  if(m_arr[_loc3_] == rewardProgressList[_loc4_])
                  {
                     m_mcHadList[_loc4_].visible = true;
                     m_gunziEffVec[_loc4_].gotoAndStop(1);
                  }
                  _loc4_++;
               }
               _loc3_++;
            }
         }
      }
      
      public function updateExchange() : void
      {
         this.m_list = StormSoonExchangeData.getExchangeList();
         var _loc1_:int = int(m_list.length);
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
      
      public function updateWanFa() : void
      {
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
         var _loc4_:StormSoonExchangeItem = null;
         var _loc1_:StormSoonExchangeData = null;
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
      
      private function onCost(param1:MouseEvent) : void
      {
         ZhenZhangLiaoControl.getInstance().openCommitPanel();
      }
      
      private function onGo1(param1:MouseEvent) : void
      {
         hide();
         AdventureMapContorl.getInstance().openToPass(201261);
      }
      
      private function onGo2(param1:MouseEvent) : void
      {
         hide();
         AdventureMapContorl.getInstance().openToPass(182642);
      }
      
      private function onGo3(param1:MouseEvent) : void
      {
         hide();
         AdventureMapContorl.getInstance().openToPass(182652);
      }
      
      private function onQiYuan(param1:MouseEvent) : void
      {
      }
      
      private function onClickDiscount(param1:MouseEvent) : void
      {
         ZhenZhangLiaoControl.getInstance().openDiscountPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ZhenZhangLiao";
         mainViewClass = "ZhenZhangLiaoPanel";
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

