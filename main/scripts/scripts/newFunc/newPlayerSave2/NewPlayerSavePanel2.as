package newFunc.newPlayerSave2
{
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fireWork.FireWorkControl;
   import net.protocol.mall.MallSend;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.newPlayerSave.NewPlayerSaveRewardItem;
   import newFunc.newPlayerSave.NewPlayerSaveSend;
   import newFunc.newPlayerSave2.scroll.NPSLvData;
   import newFunc.newPlayerSave2.scroll.NPSRender;
   import newFunc.newPlayerSave2.scroll.NPSScorllPanel;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class NewPlayerSavePanel2 extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_mc5:MovieClip;
      
      private var m_mc6:MovieClip;
      
      private var m_mc7:MovieClip;
      
      private var m_mcPageTitle:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_redPointVec:Vector.<MovieClip>;
      
      private var m_mcLeftTime:MovieClip;
      
      private var m_txtLeftTime:TextField;
      
      private var m_txtOnlineTime:TextField;
      
      private var m_onlineVec:Vector.<NewPlayerSaveRewardItem>;
      
      private var m_dayVec:Vector.<NewPlayerSaveRewardItem>;
      
      private var m_taskTabBar:F_tabBar;
      
      private var m_taskCurrentPage:int;
      
      private var m_taskVec:Vector.<NPSTaskItem>;
      
      private var m_rewardVec:Vector.<NPSRewardItem>;
      
      private var m_redPointTabVec:Vector.<MovieClip>;
      
      private var m_gridVec1:Vector.<NPSGridItem>;
      
      private var m_gunziEffVec1:Vector.<MovieClip>;
      
      private var m_mcProgress1:MovieClip;
      
      private var m_txtTotalCount:TextField;
      
      private var m_gridVec2:Vector.<NPSGridItem>;
      
      private var m_gunziEffVec2:Vector.<MovieClip>;
      
      private var m_txtProVec:Vector.<TextField>;
      
      private var m_mcProgress2:MovieClip;
      
      private var m_btnOpen1:SimpleButton;
      
      private var m_btnOpen5:SimpleButton;
      
      private var STONE_NEED_LOTTRY:Array = [];
      
      private var FRAME_PROGRESS2:Array = [10,20,30,35,45,55,65,75,85,100];
      
      private var m_txtTotalStoneDesc:TextField;
      
      private var m_stoneVec:Vector.<MovieClip>;
      
      private var m_txtGold1:TextField;
      
      private var m_btnAdd1:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_txtCurrentLv:TextField;
      
      private var m_txtTotalExp:TextField;
      
      private var m_btnUpLv:SimpleButton;
      
      private var m_mcLock:MovieClip;
      
      private var m_btnUnLock:SimpleButton;
      
      private var m_mcProgressLv:MovieClip;
      
      private var m_scrollPanel:NPSScorllPanel;
      
      private var m_lvData:Vector.<NPSLvData>;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_soulVec:Vector.<MovieClip>;
      
      private var m_gridSoulVec:Vector.<F_absGrid>;
      
      private var m_chargeVec:Vector.<NewPlayerSaveRewardItem>;
      
      private var m_txtTotalCharge:TextField;
      
      private var m_txtGold2:TextField;
      
      private var m_discountVec:Vector.<NPSDiscountItem>;
      
      private var m_btnAdd2:SimpleButton;
      
      private var ONLINE_REWARD:int = 2;
      
      private var DAY_REWARD:int = 1;
      
      private var CHARGE_REWARD:int = 3;
      
      public function NewPlayerSavePanel2()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 340;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn5"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn6"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn7"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc2 = m_mainView["fla_mc2"];
         m_mc3 = m_mainView["fla_mc3"];
         m_mc4 = m_mainView["fla_mc4"];
         m_mc5 = m_mainView["fla_mc5"];
         m_mc6 = m_mainView["fla_mc6"];
         m_mc7 = m_mainView["fla_mc7"];
         m_mcPageTitle = m_mainView["fla_mcTitle"];
         m_mcPageTitle.gotoAndStop(1);
         m_mcLeftTime = m_mainView["fla_mcLeftTime"];
         m_txtLeftTime = m_mcLeftTime["fla_txtLeftTime"];
         m_redPointVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 7)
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
         this.initPage7();
      }
      
      private function initPage1() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_onlineVec = new Vector.<NewPlayerSaveRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_onlineVec.push(new NewPlayerSaveRewardItem(m_mc1["fla_mcOnlineItem" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1,ONLINE_REWARD));
            _loc1_++;
         }
         m_dayVec = new Vector.<NewPlayerSaveRewardItem>();
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            m_dayVec.push(new NewPlayerSaveRewardItem(m_mc1["fla_mcDayItem" + (_loc2_ + 1)] as MovieClip,this,_loc2_ + 1,DAY_REWARD));
            _loc2_++;
         }
         m_txtOnlineTime = m_mc1["fla_txtOnlineTime"];
      }
      
      private function initPage2() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_taskTabBar = new F_tabBar();
         m_taskTabBar.pushSimpleBtn(m_mc2["fla_btnTab1"]);
         m_taskTabBar.pushSimpleBtn(m_mc2["fla_btnTab2"]);
         m_taskTabBar.pushSimpleBtn(m_mc2["fla_btnTab3"]);
         m_taskTabBar.pushSimpleBtn(m_mc2["fla_btnTab4"]);
         m_taskTabBar.pushSimpleBtn(m_mc2["fla_btnTab5"]);
         m_taskTabBar.addEventListener("itemClick",onTaskItemClick);
         m_taskCurrentPage = 1;
         m_taskVec = new Vector.<NPSTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_taskVec.push(new NPSTaskItem(m_mc2["fla_mcTaskItem" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_rewardVec = new Vector.<NPSRewardItem>();
         m_redPointTabVec = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_rewardVec.push(new NPSRewardItem(m_mc2["fla_mcRewardItem" + (_loc2_ + 1)] as MovieClip,_loc2_ + 1));
            m_redPointTabVec.push(m_mc2["fla_mcRedPoint" + (_loc2_ + 1)]);
            m_redPointTabVec[_loc2_].visible = false;
            _loc2_++;
         }
      }
      
      private function initPage3() : void
      {
         var _loc1_:int = 0;
         m_gridVec1 = new Vector.<NPSGridItem>();
         m_gunziEffVec1 = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_gridVec1.push(new NPSGridItem(m_mc3["fla_mcGrid" + (_loc1_ + 1)],_loc1_ + 1,1));
            m_gunziEffVec1.push(m_mc3["fla_mcEff" + (_loc1_ + 1)]);
            m_gunziEffVec1[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_mcProgress1 = m_mc3["fla_mcProgress"];
         m_mcProgress1.gotoAndStop(1);
         m_txtTotalCount = m_mc3["fla_txtTotalCount"];
         m_txtTotalCount.text = "0";
      }
      
      private function initPage4() : void
      {
         var _loc5_:int = 0;
         var _loc1_:TextField = null;
         var _loc2_:Object = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         m_gridVec2 = new Vector.<NPSGridItem>();
         m_gunziEffVec2 = new Vector.<MovieClip>();
         m_txtProVec = new Vector.<TextField>();
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            m_gridVec2.push(new NPSGridItem(m_mc4["fla_mcGrid" + (_loc5_ + 1)],_loc5_ + 1,2));
            m_gunziEffVec2.push(m_mc4["fla_mcEff" + (_loc5_ + 1)]);
            m_gunziEffVec2[_loc5_].gotoAndStop(1);
            _loc1_ = m_mc4["fla_txtProgress" + (_loc5_ + 1)];
            m_txtProVec.push(_loc1_);
            _loc2_ = NewPlayerSaveControl.getInstance().getRewardCFG5(33 + (_loc5_ + 1));
            m_txtProVec[_loc5_].text = _loc2_["Cond"];
            _loc5_++;
         }
         m_mcProgress2 = m_mc4["fla_mcProgress"];
         m_mcProgress2.gotoAndStop(1);
         m_btnOpen1 = m_mc4["fla_btnStart1"];
         m_btnOpen1.addEventListener("click",onOpen1);
         m_btnOpen5 = m_mc4["fla_btnStart5"];
         m_btnOpen5.addEventListener("click",onOpen2);
         m_txtTotalStoneDesc = m_mc4["fla_txtDesc"];
         m_txtTotalStoneDesc.text = "开启0/80次必得星魂好礼";
         m_stoneVec = new Vector.<MovieClip>();
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            m_stoneVec.push(m_mc4["fla_mcStone" + (_loc6_ + 1)]);
            m_stoneVec[_loc6_].gotoAndStop((_loc6_ + 1) * 3);
            _loc6_++;
         }
         m_txtGold1 = m_mc4["fla_txtGold"];
         m_txtGold1.text = "0";
         m_btnAdd1 = m_mc4["fla_btnAdd"];
         m_btnAdd1.addEventListener("click",onAdd1);
         var _loc4_:Object = NewPlayerSaveControl.getInstance().getLotteryReward(1);
         var _loc3_:Array = StringUtil.extractStringToArrayInArray(_loc4_["BigReward"]);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            STONE_NEED_LOTTRY.push(_loc3_[_loc7_][2]);
            _loc7_++;
         }
         m_tip = new F_itemTip(m_mc4["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动说明：</font>\n<font color=\'#00FF00\'>1.</font>消耗1把星魂秘钥可开启一次星魂轮转，星魂秘钥可通过快速购买、在线奖励、成长之路获取。\n<font color=\'#00FF00\'>2.</font>每开启80次必出一份星魂好礼，星魂好礼的中奖顺序为<font color=\'#00FF00\'>暗潮石/紫薇石/霜风石</font>。\n<font color=\'#00FF00\'>3.</font>达到对应开启次数可领取进度条上方的奖励。\n<font color=\'#00FF00\'>概率说明：</font>\n" + NewPlayerSaveControl.getInstance().getRatioDesc();
      }
      
      private function initPage6() : void
      {
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc1_:Object = NewPlayerSaveControl.getInstance().getRewardCFG8();
         var _loc2_:Array = CommonUtils.readRewardArrFromXML(_loc1_["RewardList"]);
         m_soulVec = new Vector.<MovieClip>();
         m_gridSoulVec = new Vector.<F_absGrid>();
         m_chargeVec = new Vector.<NewPlayerSaveRewardItem>();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(_loc3_ < 2)
            {
               m_soulVec.push(m_mc6["fla_mcSoul" + (_loc3_ + 1)]);
               m_soulVec[_loc3_].gotoAndStop(1);
               m_soulVec[_loc3_].addEventListener("click",onSelectSoul);
            }
            _loc5_ = _loc2_[_loc3_];
            m_gridSoulVec.push(new F_absGrid(0,m_mc6["fla_mcRewardGrid" + (_loc3_ + 1)]));
            m_gridSoulVec[_loc3_].addOrUpdateIcon(_loc5_);
            _loc3_++;
         }
         m_txtTotalCharge = m_mc6["fla_txtTotalCharge"];
         m_txtTotalCharge.text = "已充值:0";
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            m_chargeVec.push(new NewPlayerSaveRewardItem(m_mc6["fla_mcTotalChargeItem" + (_loc4_ + 1)] as MovieClip,this,_loc4_ + 1,CHARGE_REWARD));
            _loc4_++;
         }
      }
      
      private function initPage7() : void
      {
         var _loc1_:int = 0;
         m_txtGold2 = m_mc7["fla_txtGold"];
         m_txtGold2.text = "0";
         m_discountVec = new Vector.<NPSDiscountItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_discountVec.push(new NPSDiscountItem(m_mc7["fla_mcDiscount" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnAdd2 = m_mc7["fla_btnAdd"];
         m_btnAdd2.addEventListener("click",onAdd2);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      private function onTaskItemClick(param1:ItemClickEvent) : void
      {
         this.m_taskCurrentPage = this.m_taskTabBar.selectIndex;
         NewPlayerSaveControl.getInstance().setCurrentTaskType(this.m_taskCurrentPage);
      }
      
      public function updatePage1() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_onlineVec[_loc3_].update();
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            m_dayVec[_loc4_].update();
            _loc4_++;
         }
         var _loc1_:int = NewPlayerSaveControl.getInstance().m_loginTime + NewPlayerSaveControl.getInstance().m_deltaTime / 1000;
         var _loc2_:int = Math.floor(_loc1_ / 60 / 60 % 24);
         if(_loc2_ < 1)
         {
            m_txtOnlineTime.text = "今日在线时长: " + DateManage.getInstance().getChangeTimeFormatMS(_loc1_);
         }
         else
         {
            m_txtOnlineTime.text = "请及时领取在线奖励";
            if(NewPlayerSaveControl.getInstance().m_point2 == 0)
            {
               m_txtOnlineTime.text = "今日在线奖励已领完";
            }
         }
      }
      
      public function setRedPointTab() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            m_redPointTabVec[_loc3_].visible = false;
            _loc3_++;
         }
         var _loc1_:Array = NewPlayerSaveControl.getInstance().m_redPointTabList;
         if(_loc1_ != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               m_redPointTabVec[_loc2_].visible = _loc1_[_loc2_] > 0;
               _loc2_++;
            }
         }
      }
      
      public function updatePage2() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this.m_taskTabBar.setSelectIndexWithoutDispatchEvent(m_taskCurrentPage);
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_taskVec[_loc1_].update();
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_rewardVec[_loc2_].update();
            _loc2_++;
         }
         this.setRedPointTab();
      }
      
      public function updatePage3() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         this.m_mcProgress1.gotoAndStop(1);
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            m_gunziEffVec1[_loc2_].gotoAndStop(1);
            m_gridVec1[_loc2_].update();
            _loc1_ = NewPlayerSaveControl.getInstance().getRewardCFG4(23 + (_loc2_ + 1));
            if(NewPlayerSaveControl.getInstance().m_lv >= int(_loc1_["Cond"]))
            {
               this.m_mcProgress1.gotoAndStop(this.FRAME_PROGRESS2[_loc2_]);
            }
            _loc2_++;
         }
         m_txtTotalCount.text = NewPlayerSaveControl.getInstance().m_lv;
      }
      
      public function updatePage4() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc4_:int = 0;
         this.m_mcProgress2.gotoAndStop(1);
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            m_gunziEffVec2[_loc3_].gotoAndStop(1);
            m_gridVec2[_loc3_].update();
            _loc1_ = NewPlayerSaveControl.getInstance().getRewardCFG5(33 + (_loc3_ + 1));
            if(NewPlayerSaveControl.getInstance().m_totalLotteryCount >= int(_loc1_["Cond"]))
            {
               this.m_mcProgress2.gotoAndStop(this.FRAME_PROGRESS2[_loc3_]);
            }
            _loc3_++;
         }
         var _loc2_:int = int(STONE_NEED_LOTTRY[0]);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            if(NewPlayerSaveControl.getInstance().m_totalLotteryCount > STONE_NEED_LOTTRY[_loc4_])
            {
               _loc2_ = int(STONE_NEED_LOTTRY[_loc4_ + 1]);
            }
            _loc4_++;
         }
         if(NewPlayerSaveControl.getInstance().m_totalLotteryCount > STONE_NEED_LOTTRY[2])
         {
            _loc2_ = int(STONE_NEED_LOTTRY[2]);
            m_txtTotalStoneDesc.visible = false;
         }
         m_txtTotalStoneDesc.text = "开启" + NewPlayerSaveControl.getInstance().m_totalLotteryCount + "/" + _loc2_ + "次必得星魂好礼";
         m_txtGold1.text = NewPlayerSaveControl.getInstance().m_lotteryMaterialCount;
         if(NewPlayerSaveControl.getInstance().m_stone1State)
         {
            m_stoneVec[0].gotoAndStop(4);
            m_stoneVec[1].gotoAndStop(2);
            if(NewPlayerSaveControl.getInstance().m_stone2State)
            {
               m_stoneVec[0].gotoAndStop(7);
               m_stoneVec[2].gotoAndStop(5);
               if(NewPlayerSaveControl.getInstance().m_stone3State)
               {
                  m_stoneVec[0].gotoAndStop(8);
                  m_txtTotalStoneDesc.text = "星魂好礼已全部获取";
               }
            }
         }
      }
      
      public function updatePage5() : void
      {
         var _loc1_:int = 0;
         NewPlayerSaveControl.getInstance().updateLvItemData();
         m_lvData = NewPlayerSaveControl.getInstance().m_lvItemList;
         if(!m_lvData)
         {
            return;
         }
         m_dataProvider = new ArrayCollection();
         _loc1_ = 0;
         while(_loc1_ < m_lvData.length)
         {
            m_dataProvider.addItem(m_lvData[_loc1_]);
            _loc1_++;
         }
         m_scrollPanel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
         m_txtCurrentLv.text = NewPlayerSaveControl.getInstance().m_lv;
         m_txtTotalExp.text = NewPlayerSaveControl.getInstance().m_exp + "/100";
         m_mcLock.visible = NewPlayerSaveControl.getInstance().m_isBuy != 1;
         m_btnUnLock.visible = NewPlayerSaveControl.getInstance().m_isBuy != 1;
         var _loc2_:int = NewPlayerSaveControl.getInstance().m_exp / 100 * 100;
         m_mcProgressLv.gotoAndStop(_loc2_);
         if(NewPlayerSaveControl.getInstance().m_lv >= 20)
         {
            m_txtTotalExp.text = "已满级";
            m_mcProgressLv.gotoAndStop(100);
         }
      }
      
      public function updatePage6() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_chargeVec[_loc2_].update();
            _loc2_++;
         }
         m_txtTotalCharge.text = "已充值:" + NewPlayerSaveControl.getInstance().m_chargeGold;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            m_soulVec[_loc3_].gotoAndStop(1);
            _loc3_++;
         }
         var _loc1_:int = NewPlayerSaveControl.getInstance().m_selectSoulIndex;
         if(_loc1_ != 0)
         {
            m_soulVec[_loc1_ - 1].gotoAndStop(2);
         }
      }
      
      public function updatePage7() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_discountVec[_loc1_].update();
            _loc1_++;
         }
         m_txtGold2.text = MoneyControl.getInstance().getFormatGold();
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         if(m_redPointVec == null)
         {
            return;
         }
         m_redPointVec[0].visible = param1 > 0;
         m_redPointVec[1].visible = param2 > 0;
         m_redPointVec[2].visible = param3 > 0;
         m_redPointVec[3].visible = param4 > 0;
         m_redPointVec[4].visible = param5 > 0;
         m_redPointVec[5].visible = param6 > 0;
      }
      
      private function onOpen1(param1:MouseEvent) : void
      {
         FireWorkControl.getInstance().lotteryType = 1;
         NewPlayerSaveSend.requestLottery(1);
      }
      
      private function onOpen2(param1:MouseEvent) : void
      {
         FireWorkControl.getInstance().lotteryType = 5;
         NewPlayerSaveSend.requestLottery(5);
      }
      
      private function onAdd1(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1549);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc2_.prop.itemId);
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      private function onAdd2(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         if(NewPlayerSaveControl.getInstance().m_lv >= 20)
         {
            PromptControl.getInstance().autoDestroyText("当前等级已满");
            return;
         }
         ShopControl.getInstance().openBuyAndUseWindowByMallId(1550,true);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var doLevelUp:* = function():void
         {
            MallSend.buyItem(0,_mallData.index,1);
         };
         var _mallData:MallData = MallDataControl.getInstance().getMallDataByIndex(1540);
         var _prompt:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否花费" + _mallData.price + "元宝自动解锁筑梦远航奖励？","系统提示",4);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         _prompt.yesCallBack = doLevelUp;
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onSelectSoul(param1:MouseEvent) : void
      {
         var _loc2_:int = m_soulVec.indexOf(MovieClip(param1.currentTarget));
         NewPlayerSaveControl.getInstance().setSoulIndex(_loc2_ + 1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewPlayerSave2";
         mainViewClass = "SJ_NewPlayer2_Main";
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
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = NewPlayerSaveControl.getInstance().m_finishTime - _loc3_;
         var _loc2_:int = _loc1_ < 86400 ? 2 : 2;
         m_txtLeftTime.text = CommonUtils.getChangeTimeFormat(_loc1_,2,_loc2_);
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_mcPageTitle.gotoAndStop(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               m_mc7.visible = false;
               this.updatePage1();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               m_mc7.visible = false;
               this.updatePage2();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               m_mc7.visible = false;
               this.updatePage3();
               break;
            case 3:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = true;
               m_mc5.visible = false;
               m_mc6.visible = false;
               m_mc7.visible = false;
               this.updatePage4();
               break;
            case 4:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = true;
               m_mc6.visible = false;
               m_mc7.visible = false;
               this.updatePage5();
               break;
            case 5:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = true;
               m_mc7.visible = false;
               this.updatePage6();
               break;
            case 6:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = false;
               m_mc4.visible = false;
               m_mc5.visible = false;
               m_mc6.visible = false;
               m_mc7.visible = true;
               this.updatePage7();
         }
      }
      
      private function initPage5() : void
      {
         m_txtCurrentLv = m_mc5["fla_txtCurrentLv"];
         m_txtCurrentLv.text = "0";
         m_txtTotalExp = m_mc5["fla_txtTotalExp"];
         m_txtTotalExp.text = "0";
         m_btnUpLv = m_mc5["fla_btnUpLv"];
         m_btnUpLv.addEventListener("click",onUp);
         m_mcLock = m_mc5["fla_mcLock"];
         m_btnUnLock = m_mc5["fla_btnOpen"];
         m_btnUnLock.addEventListener("click",onBuy);
         m_mcProgressLv = m_mc5["fla_mcBar"];
         m_mcProgressLv.gotoAndStop(1);
         m_scrollPanel = new NPSScorllPanel(m_mc5["fla_mcOutputLayer"],m_mc5["fla_mcScroll"]);
         m_scrollPanel.visible = true;
         m_scrollPanel.itemRenderer = new NPSRender();
      }
   }
}

