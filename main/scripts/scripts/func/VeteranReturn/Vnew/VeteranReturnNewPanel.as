package func.VeteranReturn.Vnew
{
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.VeteranReturn.Vnew.jiJing.VnewJJData;
   import func.VeteranReturn.Vnew.jiJing.VnewJJRender;
   import func.VeteranReturn.Vnew.jiJing.VnewJJScrollPanel;
   import func.VeteranReturn.Vnew.sign.VnewScrollPanel;
   import func.VeteranReturn.Vnew.sign.VnewSignData;
   import func.VeteranReturn.Vnew.sign.VnewSignRender;
   import func.VeteranReturn.Vnew.yangcheng.VnewYangChengData;
   import func.VeteranReturn.Vnew.yangcheng.VnewYangChengRender;
   import func.VeteranReturn.Vnew.yangcheng.VnewYangChengScrollPanel;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DateManage;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class VeteranReturnNewPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_mc5:MovieClip;
      
      private var m_mc6:MovieClip;
      
      private var m_mcPageTitle:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_redPointVec:Vector.<MovieClip>;
      
      private var m_mcLeftTime:MovieClip;
      
      private var m_signPanel:VnewScrollPanel;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_itemList:Vector.<VnewSignData>;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtTotalCount:TextField;
      
      private var m_gridVec:Vector.<VnewGridItem>;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var PROGRESS_FULI:Array = [];
      
      private var m_tip1:F_itemTip;
      
      private var m_taskVec:Vector.<VnewTaskItem>;
      
      private var m_tip2:F_itemTip;
      
      private var m_yangChengPanel:VnewYangChengScrollPanel;
      
      private var m_yangChengList:Vector.<VnewYangChengData>;
      
      private var m_jJPanel:VnewJJScrollPanel;
      
      private var m_jJlist:Vector.<VnewJJData>;
      
      private var m_txtTotalScore:TextField;
      
      private var m_gridJiJingVec:Vector.<F_absGrid>;
      
      private var m_btnBuyJiJing:SimpleButton;
      
      private var m_rewardMallList:Array;
      
      private var m_txtPrice:TextField;
      
      private var m_txtGoldNum:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_discountVec:Vector.<VnewDiscountItem>;
      
      public function VeteranReturnNewPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn5"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn6"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc2 = m_mainView["fla_mc2"];
         m_mc3 = m_mainView["fla_mc3"];
         m_mc4 = m_mainView["fla_mc4"];
         m_mc5 = m_mainView["fla_mc5"];
         m_mc6 = m_mainView["fla_mc6"];
         m_mcPageTitle = m_mainView["fla_mcTitle"];
         m_mcPageTitle.gotoAndStop(1);
         m_mcLeftTime = m_mainView["fla_mcLeftTime"];
         m_mcLeftTime.visible = false;
         m_redPointVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_redPointVec.push(m_mainView["fla_mcRedPoint" + (_loc1_ + 1)]);
            m_redPointVec[_loc1_].visible = false;
            _loc1_++;
         }
         this.initPage1();
         this.initPage2();
         this.initPage3();
         this.initPage4();
         this.initPage5();
         this.initPage6();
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
         m_mcLeftTime.visible = m_currentPage != 1;
         var _loc4_:TextField = m_mcLeftTime["fla_txtLeftTime"];
         var _loc3_:MovieClip = m_mcLeftTime["fla_txtLeftTimeBg"] as MovieClip;
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = VeteranReturnNewControl.getInstance().m_leftTime - _loc5_;
         _loc3_.gotoAndStop(1);
         if(m_currentPage == 3)
         {
            _loc1_ = DateManage.getInstance().getHourTimest(23) - _loc5_;
            _loc3_.gotoAndStop(2);
         }
         var _loc2_:int = _loc1_ < 86400 ? 2 : 2;
         _loc4_.text = CommonUtils.getChangeTimeFormat(_loc1_,2,_loc2_);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               this.updatePage1();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               this.updatePage2();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               this.updatePage3();
               break;
            case 3:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = true;
               m_mc5.visible = false;
               m_mc6.visible = false;
               this.updatePage4();
               break;
            case 4:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = true;
               m_mc6.visible = false;
               this.updatePage5();
               break;
            case 5:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = true;
               this.updatePage6();
         }
      }
      
      public function updatePage1() : void
      {
         var _loc1_:int = 0;
         VeteranReturnNewControl.getInstance().updateSignItemData();
         m_itemList = VeteranReturnNewControl.getInstance().m_signItemList;
         if(!m_itemList)
         {
            return;
         }
         m_dataProvider = new ArrayCollection();
         _loc1_ = 0;
         while(_loc1_ < m_itemList.length)
         {
            m_dataProvider.addItem(m_itemList[_loc1_]);
            _loc1_++;
         }
         m_signPanel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
      }
      
      public function updatePage2() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         m_txtTotalCount.text = VeteranReturnNewControl.getInstance().m_jiDian;
         var _loc1_:Array = VeteranReturnNewControl.getInstance().m_receiveFuLiArr;
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            m_gunziEffVec[_loc4_].gotoAndStop(1);
            m_gridVec[_loc4_].update();
            _loc2_ = VeteranReturnNewControl.getInstance().getRewardDataById(_loc4_ + 1);
            PROGRESS_FULI[_loc4_] = int(_loc2_["Score"]);
            if(VeteranReturnNewControl.getInstance().m_jiDian >= PROGRESS_FULI[_loc4_])
            {
               m_mcProgress.gotoAndStop((_loc4_ + 1) * 10);
               m_gunziEffVec[_loc4_].gotoAndStop(2);
            }
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc5_] - 1;
            m_gunziEffVec[_loc3_].gotoAndStop(1);
            _loc5_++;
         }
      }
      
      public function updatePage3() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_taskVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updatePage4() : void
      {
         var _loc1_:int = 0;
         VeteranReturnNewControl.getInstance().updateYangChengItemData();
         m_yangChengList = VeteranReturnNewControl.getInstance().m_yangChengItemList;
         if(!m_yangChengList)
         {
            return;
         }
         var _loc2_:ArrayCollection = new ArrayCollection();
         _loc1_ = 0;
         while(_loc1_ < m_yangChengList.length)
         {
            _loc2_.addItem(m_yangChengList[_loc1_]);
            _loc1_++;
         }
         m_yangChengPanel.dataProvider = _loc2_;
         m_isDataChanged = true;
      }
      
      public function updatePage5() : void
      {
         var _loc1_:int = 0;
         VeteranReturnNewControl.getInstance().updateJiJingItemData();
         m_jJlist = VeteranReturnNewControl.getInstance().m_jiJingItemList;
         if(!m_jJlist)
         {
            return;
         }
         var _loc2_:ArrayCollection = new ArrayCollection();
         _loc1_ = 0;
         while(_loc1_ < m_jJlist.length)
         {
            _loc2_.addItem(m_jJlist[_loc1_]);
            _loc1_++;
         }
         m_jJPanel.dataProvider = _loc2_;
         m_isDataChanged = true;
         m_txtTotalScore.text = VeteranReturnNewControl.getInstance().m_jiDian;
         if(VeteranReturnNewControl.getInstance().m_isBuyJiJing)
         {
            m_btnBuyJiJing.visible = false;
            m_txtPrice.visible = false;
         }
         else
         {
            m_btnBuyJiJing.visible = true;
            m_txtPrice.visible = true;
         }
      }
      
      public function updatePage6() : void
      {
         var _loc1_:int = 0;
         m_txtGoldNum.text = MoneyControl.getInstance().getFormatGold();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_discountVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function initPage1() : void
      {
         m_signPanel = new VnewScrollPanel(m_mc1["fla_mcOutputLayer"],m_mc1["fla_mcScroll"]);
         m_signPanel.visible = true;
         m_signPanel.itemRenderer = new VnewSignRender();
      }
      
      private function initPage2() : void
      {
         var _loc1_:int = 0;
         m_gridVec = new Vector.<VnewGridItem>();
         m_gunziEffVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_gridVec.push(new VnewGridItem(m_mc2["fla_mcGrid" + (_loc1_ + 1)],_loc1_ + 1));
            m_gunziEffVec.push(m_mc2["fla_mcEff" + (_loc1_ + 1)]);
            m_gunziEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_mcProgress = m_mc2["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_txtTotalCount = m_mc2["fla_txtTotalCount"];
         m_txtTotalCount.text = "0";
      }
      
      private function initPage3() : void
      {
         var _loc1_:int = 0;
         m_tip1 = new F_itemTip(m_mc3["fla_btnTip"]);
         m_tip1.tipWidth = 420;
         m_taskVec = new Vector.<VnewTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_taskVec.push(new VnewTaskItem(m_mc3["fla_mcTask" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_tip1.tipContent = "<font color=\'#00FF00\'>回归日常活动说明：</font>\n<font color=\'#00FF00\'>1.</font>活动时间持续到该回归活动结束。\n<font color=\'#00FF00\'>2.</font>日常任务每日会重置。\n<font color=\'#00FF00\'>3.</font>任务完成后奖励自动发放，如背包空间不足则发放至邮箱。";
      }
      
      private function initPage4() : void
      {
         m_tip2 = new F_itemTip(m_mc4["fla_btnTip"]);
         m_tip2.tipWidth = 420;
         m_yangChengPanel = new VnewYangChengScrollPanel(m_mc4["fla_mcOutputLayer"],m_mc4["fla_mcScroll"]);
         m_yangChengPanel.visible = true;
         m_yangChengPanel.itemRenderer = new VnewYangChengRender();
         m_tip2.tipContent = "<font color=\'#00FF00\'>回归养成活动说明：</font>\n<font color=\'#00FF00\'>1.</font>养成返利分为多个阶段，完成当前阶段后可解锁下一阶段。\n<font color=\'#00FF00\'>2.</font>解锁下一阶段返利并不会刷新当前养成进度。";
      }
      
      private function initPage5() : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         m_jJPanel = new VnewJJScrollPanel(m_mc5["fla_mcOutputLayer"],m_mc5["fla_mcScroll"]);
         m_jJPanel.visible = true;
         m_jJPanel.itemRenderer = new VnewJJRender();
         m_txtTotalScore = m_mc5["fla_txtTotalScore"];
         m_btnBuyJiJing = m_mc5["fla_btnBuyJiJing"];
         m_btnBuyJiJing.addEventListener("click",onBuyJiJing);
         var _loc1_:Object = VeteranReturnNewControl.getInstance().getRewardDataById(1);
         m_rewardMallList = CommonUtils.readRewardArrFromXML(_loc1_["FundShow"]);
         m_gridJiJingVec = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_gridJiJingVec.push(new F_absGrid(0,m_mc5["fla_grid" + (_loc2_ + 1)]));
            _loc3_ = m_rewardMallList[_loc2_];
            m_gridJiJingVec[_loc2_].addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
         m_txtPrice = m_mc5["fla_txtPrice"];
         m_txtPrice.mouseEnabled = false;
      }
      
      private function initPage6() : void
      {
         var _loc1_:int = 0;
         m_txtGoldNum = m_mc6["fla_txtGold"];
         m_txtGoldNum.text = "0";
         m_btnAdd = m_mc6["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onAdd);
         m_discountVec = new Vector.<VnewDiscountItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_discountVec.push(new VnewDiscountItem(m_mc6["fla_mcDiscount" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(m_redPointVec == null)
         {
            return;
         }
         m_redPointVec[0].visible = param1 > 0;
         m_redPointVec[1].visible = param2 > 0;
         m_redPointVec[2].visible = false;
         m_redPointVec[3].visible = param3 > 0;
         m_redPointVec[4].visible = param4 > 0;
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onBuyJiJing(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1654);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc2_.prop.itemId);
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "VeteranReturnNew";
         mainViewClass = "SJ_VeteranReturnNew_Main";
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

