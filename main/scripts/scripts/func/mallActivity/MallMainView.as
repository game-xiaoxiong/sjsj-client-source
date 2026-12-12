package func.mallActivity
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.gradualOpen.GradualOpenModule;
   import func.mallActivity.tryFashion.MallTryFashionControl;
   import func.mission.MissionModule;
   import func.soulStarSplendor.SoulStarSplendorControl;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.mall.MallSend;
   import newFunc.soulInstallment.SoulInstallmentControl;
   import ui.commonComponent.CommonSearchText;
   import ui.soul.SoulControl;
   import ui.soul.soulInfo.SoulShopControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class MallMainView extends F_window
   {
      
      private var m_enabledArr:Array = [true,true,true,true,true,true,false,false,false];
      
      private var m_mainPageName:Array = ["Rec","Prop","Dressup","Money","GP","Emoji","Token","Skin","Discount"];
      
      private var m_subPageName:Array = [["Hot"],["Common","Strength","Orbment","WeaponSoul","DWeaponSoul"],["Hair","Face","Fashion","Handheld","Background","Suit","KingdomBg"],["Copper","CatCoin"],["Day","Week","GP"],["Classic","Soul"],["Token"],["Wu"],["Discount"]];
      
      private var m_mainTabs:F_tabBar;
      
      private var m_subTabs:F_tabBar;
      
      private var m_mcSubTabs:Array;
      
      private var m_SubTabBars:Array;
      
      private var m_mcPropItems:Array;
      
      private var m_mcDiscountItems:Array;
      
      private var m_btnSealLottery:SimpleButton;
      
      private var m_btnRewardLottery:SimpleButton;
      
      private var m_discountPage:Boolean;
      
      private var m_textMoney:F_label;
      
      private var m_textBindMoney:F_label;
      
      private var m_textGold:F_label;
      
      private var m_textBindGold:F_label;
      
      private var m_textCatCoin:F_label;
      
      private var m_recharge:SimpleButton;
      
      private var m_textPageNum:F_label;
      
      private var m_btnPageDown:F_button;
      
      private var m_btnPageUp:F_button;
      
      private var m_mcNormal:MovieClip;
      
      private var m_mcDiscount:MovieClip;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_curMainIndex:int;
      
      private var m_curSubIndex:int;
      
      private var m_index:int = 1;
      
      private var m_subIndex:int = 1;
      
      private var m_mcShow:MovieClip;
      
      private var m_btnShow:SimpleButton;
      
      private var m_btnSoulStarSplendor:SimpleButton;
      
      private var m_btnSoulShop:SimpleButton;
      
      private var m_txtSearch:TextField;
      
      private var isStr:Boolean = false;
      
      private var strContent:String;
      
      private var m_arr:Array = [];
      
      private var m_mcSearch:MovieClip;
      
      public function MallMainView()
      {
         super();
      }
      
      override protected function pushAllMovingObjects() : void
      {
         super.pushAllMovingObjects();
         pushMovingObject(m_recharge);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = ["Mall_Main_Res","MallActivityMovie"];
         initData();
      }
      
      private function initData() : void
      {
         m_curPage = 1;
         m_maxPage = 10;
         m_curMainIndex = 1;
         m_curSubIndex = 1;
      }
      
      override public function show() : void
      {
         MissionModule.getInstance().openOrCloseTaskList(false);
         GradualOpenModule.getInstance().setPreOpenVisible(false);
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         resetMoney();
         MallTryFashionControl.getInstance().clearData();
         MallActivityControl.getInstance().refresh();
      }
      
      override protected function initializationComplete() : void
      {
         super.initializationComplete();
         resetMoney();
      }
      
      override protected function createChildren() : void
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:F_button = null;
         var _loc10_:F_tabBar = null;
         var _loc11_:MallPropItem = null;
         var _loc3_:MallDiscountPropItem = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Mall_Main_Res") as MovieClip;
         MallActivityControl.getInstance().initPanel(m_mainView["fla_mcMallActivityPanel"]);
         pushMovingObject(m_mainView["fla_mcMallActivityPanel"]);
         MallHotRankControl.getInstance().initPanel(m_mainView["fla_mcHotRank"] as MovieClip);
         MallTryFashionControl.getInstance().initPanel(m_mainView["fla_mcTryFashion"] as MovieClip);
         this.pushMovingObject(m_mainView["fla_mcMallActivityPanel"]["fla_mcGold"]);
         addSearchText();
         m_arr = this.getAllDataInpropMallPage();
         m_mcSearch = m_mainView["fla_mcSearch"];
         m_mcSearch.visible = true;
         m_txtSearch.visible = true;
         var _loc1_:MovieClip = m_mainView["fla_mcCountDown"];
         if(_loc1_)
         {
            _loc6_ = 11 - (28 - DateManage.getInstance().getTime().date);
            _loc1_.gotoAndStop(_loc6_);
         }
         m_mcShow = m_mainView["fla_mcShow"];
         m_btnShow = m_mainView["fla_mcShow"]["fla_btnOpen"];
         m_btnShow.addEventListener("click",onOpen);
         m_textMoney = new F_label(m_mainView["fla_txtCopper"] as TextField);
         m_textBindMoney = new F_label(m_mainView["fla_txtBondCopper"] as TextField);
         m_textGold = new F_label(m_mainView["fla_txtGold"] as TextField);
         m_textBindGold = new F_label(m_mainView["fla_txtToken"] as TextField);
         m_textCatCoin = new F_label(m_mainView["fla_txtCatcoin"] as TextField);
         m_recharge = m_mainView["fla_btnFastRecharge"];
         m_recharge.addEventListener("click",onClickRecharge);
         m_btnRewardLottery = m_mainView["fla_mcSealLottery"]["fla_mcRewardLottery"]["fla_btnGetReward"];
         m_btnRewardLottery.addEventListener("click",onClickSealLotteryTips);
         m_btnSealLottery = m_mainView["fla_mcSealLottery"]["fla_btnLottery"];
         m_btnSealLottery.addEventListener("click",onClickSealLottery);
         SpecialRewardControl.getInstance().pushMovieClip(m_mainView["fla_mcSealLottery"]["fla_mcRewardLottery"],39);
         m_btnSoulStarSplendor = m_mainView["fla_btnSoulStarSplendor"];
         m_btnSoulStarSplendor.addEventListener("click",onClickSoulStarSplendorLottery);
         m_btnSoulShop = m_mainView["fla_btnSoulShop"];
         m_btnSoulShop.addEventListener("click",onClickSoulShop);
         m_btnPageDown = new F_button(m_mainView["fla_btnPageDown"]);
         m_btnPageDown.addEventListener("click",onClickPageDown);
         m_btnPageUp = new F_button(m_mainView["fla_btnPageUp"]);
         m_btnPageUp.addEventListener("click",onClickPageUp);
         m_textPageNum = new F_label(m_mainView["fla_txtPageNum"]);
         var _loc9_:int = int(m_mainPageName.length);
         m_mainTabs = new F_tabBar();
         m_subTabs = new F_tabBar();
         m_mcSubTabs = [];
         m_SubTabBars = [];
         _loc7_ = 0;
         while(_loc7_ < _loc9_)
         {
            _loc2_ = new F_button(m_mainView["fla_btnIndex" + m_mainPageName[_loc7_]]);
            m_mainTabs.pushButton(_loc2_);
            _loc2_.enabled = m_enabledArr[_loc7_];
            _loc2_.visible = m_enabledArr[_loc7_];
            _loc4_ = m_mainView["fla_mcSubIndex" + (_loc7_ + 1)] as MovieClip;
            _loc4_.visible = false;
            m_mcSubTabs.push(_loc4_);
            _loc5_ = int(m_subPageName[_loc7_].length);
            _loc10_ = new F_tabBar();
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc2_ = new F_button(_loc4_["fla_btnSubIndex" + m_subPageName[_loc7_][_loc8_]]);
               _loc10_.pushButton(_loc2_);
               _loc8_++;
            }
            if(_loc7_ == 2)
            {
               _loc10_.selectIndex = 3;
            }
            else
            {
               _loc10_.selectIndex = 1;
            }
            _loc10_.addEventListener("itemClick",onSwitchSubTabs);
            m_SubTabBars.push(_loc10_);
            _loc7_++;
         }
         m_mainTabs.addEventListener("itemClick",onSwitchMainTabs);
         m_mcSubTabs[0].visible = true;
         m_mcNormal = m_mainView["fla_mcNormal"];
         m_mcDiscount = m_mainView["fla_mcDiscount"];
         m_mcPropItems = [];
         _loc7_ = 1;
         while(_loc7_ < 13)
         {
            _loc11_ = new MallPropItem(m_mcNormal["fla_mcPropItem" + _loc7_] as MovieClip);
            m_mcPropItems.push(_loc11_);
            _loc7_++;
         }
         m_mcDiscountItems = [];
         _loc7_ = 1;
         while(_loc7_ < 9)
         {
            _loc3_ = new MallDiscountPropItem(m_mcDiscount["fla_mcPropItem" + _loc7_] as MovieClip);
            m_mcDiscountItems.push(_loc3_);
            _loc7_++;
         }
         super.createChildren();
         pushAllMovingObjects();
         m_mainTabs.selectIndex = m_index;
         this.changeSubTabs(this.m_subIndex);
         MallActivityControl.getInstance().initSpringPanel(m_mainView["fla_mcSpringBack"]);
      }
      
      private function addSearchText() : void
      {
         m_txtSearch = new TextField();
         m_txtSearch.type = "input";
         m_txtSearch.width = 105;
         m_txtSearch.height = 25;
         m_txtSearch.x = 815;
         m_txtSearch.y = 108;
         m_txtSearch.textColor = 16777215;
         m_txtSearch.autoSize = "none";
         m_txtSearch.maxChars = 8;
         m_mainView.addChild(m_txtSearch);
         var _loc1_:CommonSearchText = new CommonSearchText(m_txtSearch,"搜索...");
         _loc1_.strDefault = "搜索...";
         _loc1_.updateCallback = updateItems;
      }
      
      private function onOpen(param1:MouseEvent) : void
      {
         SoulInstallmentControl.getInstance().openNormalPanel();
      }
      
      public function changeMainTabs(param1:int) : void
      {
         if(m_loadCompleted)
         {
            m_mainTabs.selectIndex = param1;
         }
         else
         {
            m_index = param1;
         }
      }
      
      public function changeSubTabs(param1:int) : void
      {
         if(m_loadCompleted)
         {
            (m_SubTabBars[m_curMainIndex - 1] as F_tabBar).setSelectIndexWithoutDispatchEvent(param1);
            m_curSubIndex = param1;
            m_curPage = 1;
            updateItems("");
         }
         else
         {
            m_subIndex = param1;
         }
      }
      
      private function onClickRecharge(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_Mall]));
         AddictionCheck.showPayViewCheck();
         MallSend.sendMallChargeClick(0);
      }
      
      private function onClickSoulStarSplendorLottery(param1:MouseEvent) : void
      {
         SoulStarSplendorControl.getInstance().openFrom = 1;
         SoulStarSplendorControl.getInstance().openPanel();
      }
      
      private function onClickSoulShop(param1:MouseEvent) : void
      {
         SoulShopControl.getInstance().openPanel();
      }
      
      private function onClickSealLottery(param1:MouseEvent) : void
      {
         SoulControl.getInstance().openSealLotteryPanel();
      }
      
      private function onClickSealLotteryTips(param1:MouseEvent) : void
      {
         SoulControl.getInstance().fromMall = 1;
         SoulControl.getInstance().openSealLotteryPanel();
      }
      
      private function onSwitchMainTabs(param1:ItemClickEvent) : void
      {
         var _loc2_:MovieClip = null;
         m_curMainIndex = param1.index;
         m_curSubIndex = m_SubTabBars[m_curMainIndex - 1].selectIndex;
         m_curPage = 1;
         for each(_loc2_ in m_mcSubTabs)
         {
            _loc2_.visible = false;
         }
         m_mcSubTabs[m_curMainIndex - 1].visible = true;
         m_mcSearch.visible = m_curMainIndex == 1;
         m_txtSearch.visible = m_curMainIndex == 1;
         updateItems("");
      }
      
      private function onSwitchSubTabs(param1:ItemClickEvent) : void
      {
         m_curSubIndex = param1.index;
         m_curPage = 1;
         updateItems("");
      }
      
      private function onClickPageDown(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
            return;
         }
         if(isStr)
         {
            updateItems(strContent);
         }
         else
         {
            updateItems("");
         }
      }
      
      private function onClickPageUp(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 1)
         {
            m_curPage = 1;
            return;
         }
         if(isStr)
         {
            updateItems(strContent);
         }
         else
         {
            updateItems("");
         }
      }
      
      private function updateItems(param1:String = "") : void
      {
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:Array = null;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 4;
         if(m_curMainIndex == 1)
         {
            _loc4_ = 2;
            MallActivityControl.getInstance().panelVisible = false;
            MallHotRankControl.getInstance().visible = true;
            MallActivityControl.getInstance().springPanelVisible = true;
         }
         else
         {
            _loc4_ = 3;
            MallActivityControl.getInstance().panelVisible = false;
            MallHotRankControl.getInstance().visible = false;
            MallActivityControl.getInstance().springPanelVisible = false;
         }
         if(m_curMainIndex == 3)
         {
            MallTryFashionControl.getInstance().setvisible(true);
            MallMainViewControl.getInstance().canTryFashion = true;
         }
         else
         {
            MallTryFashionControl.getInstance().setvisible(false);
            MallMainViewControl.getInstance().canTryFashion = false;
         }
         m_discountPage = m_curMainIndex == 5 && (m_curSubIndex == 1 || m_curSubIndex == 2);
         m_mcNormal.visible = !m_discountPage;
         m_mcDiscount.visible = m_discountPage;
         if(m_discountPage)
         {
            _loc4_ = 2;
         }
         var _loc15_:int = _loc2_ * _loc4_;
         var _loc3_:MallPageItemData = MallPageDataControl.getInstance().getPageData(m_curMainIndex,m_curSubIndex);
         var _loc13_:int = int(_loc3_.itemList.length);
         m_maxPage = int((_loc13_ - 1) / _loc15_) + 1;
         var _loc8_:int = 3;
         m_textPageNum.text = m_curPage + "/" + m_maxPage;
         if(m_discountPage)
         {
            updateDiscountItem(_loc3_.itemList);
         }
         else if(param1 != "")
         {
            _loc7_ = 0;
            while(_loc7_ < 4)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  updateItem(_loc7_,_loc9_);
                  _loc9_++;
               }
               _loc7_++;
            }
            _loc6_ = MallDataControl.getInstance().getMallDataIndexByName(param1,m_arr);
            _loc11_ = 0;
            while(_loc11_ < _loc15_ && _loc11_ < _loc6_.length - _loc15_ * (m_curPage - 1))
            {
               _loc10_ = _loc11_ / _loc4_;
               _loc14_ = _loc11_ % _loc4_;
               updateItem(_loc10_,_loc14_,MallDataControl.getInstance().getMallDataByIndex(_loc6_[_loc11_ + _loc15_ * (m_curPage - 1)]));
               _loc11_++;
            }
            strContent = param1;
            isStr = true;
            m_textPageNum.text = m_curPage + "/" + (int(int((_loc6_.length - 1) / _loc15_) + 1));
         }
         else
         {
            if(m_txtSearch && m_txtSearch.text != "")
            {
               m_txtSearch.text = "搜索...";
            }
            strContent = "";
            isStr = false;
            _loc7_ = 0;
            while(_loc7_ < 4)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  updateItem(_loc7_,_loc9_);
                  _loc9_++;
               }
               _loc7_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc15_ && _loc7_ < _loc13_ - _loc15_ * (m_curPage - 1))
            {
               _loc12_ = _loc7_ / _loc4_;
               _loc5_ = _loc7_ % _loc4_;
               updateItem(_loc12_,_loc5_,MallDataControl.getInstance().getMallDataByIndex(_loc3_.itemList[_loc7_ + _loc15_ * (m_curPage - 1)]));
               _loc7_++;
            }
         }
      }
      
      private function getAllDataInpropMallPage() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         var _loc4_:Array = MallPageDataControl.getInstance().getAllData();
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc2_];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc5_.push(_loc1_[_loc3_]);
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc5_;
      }
      
      private function updateDiscountItem(param1:Array) : void
      {
         var _loc2_:MallData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            if(param1[_loc3_])
            {
               _loc2_ = MallDataControl.getInstance().getMallDataByIndex(param1[_loc3_]);
            }
            else
            {
               _loc2_ = null;
            }
            m_mcDiscountItems[_loc3_].setData(_loc2_);
            _loc3_++;
         }
      }
      
      private function updateItem(param1:int, param2:int, param3:MallData = null) : void
      {
         var _loc4_:int = param1 * 3 + param2;
         m_mcPropItems[_loc4_].setData(param3);
      }
      
      override public function hide() : void
      {
         super.hide();
         updateItems("");
         MissionModule.getInstance().openOrCloseTaskList(true);
         GradualOpenModule.getInstance().setPreOpenVisible(true);
         Global.g_LocalEvents.removeEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function resetMoney() : void
      {
         this.onUpdateMoney(null);
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_textMoney.text = MoneyControl.getInstance().getFormatSycee();
         this.m_textBindMoney.text = MoneyControl.getInstance().getFormatStore();
         this.m_textGold.text = MoneyControl.getInstance().getFormatGold();
         this.m_textBindGold.text = MoneyControl.getInstance().getFormatTael();
         this.m_textCatCoin.text = MoneyControl.getInstance().getFormatcatCoin();
      }
      
      private function onCLickCatchGhos(param1:MouseEvent) : void
      {
      }
   }
}

