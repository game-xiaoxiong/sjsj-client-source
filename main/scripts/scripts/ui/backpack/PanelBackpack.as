package ui.backpack
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import control.mouse.IMIMoveAcceptItem;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.grid.AbsGrid;
   import control.mouse.grid.GridPackage;
   import control.mouse.icon.IconPackage;
   import control.prompt.PromptWindowControl;
   import control.ui.ChatControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soul.SoulTreasureBaseXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.extendBag.ExtendBagModule;
   import net.protocol.goods.Send;
   import ui.backpack.Msg.PromptMsgBackpackFull;
   import ui.base.UIFactory;
   import ui.base.XySkinLabel;
   import ui.base.XyTextButton;
   import ui.commonComponent.CommonSearchText;
   import ui.mainUI.MainUIContorl;
   import ui.mainUI.RoleView;
   import ui.prompt.PromptControl;
   import ui.shortcut.ShortcutControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public final class PanelBackpack extends BackPackBase implements ITween, IMIMoveAcceptItem
   {
      
      private var m_itemList:Array = [[],[],[],[],[]];
      
      private var m_gridList:Vector.<F_GridPack>;
      
      private var m_tidyButton:F_button;
      
      private var m_splitButton:F_button;
      
      private var m_sellButton:F_button;
      
      private const m_tabName:Array = ["All","Soul","Equipment","Goods"];
      
      private var m_tab:F_tabBar;
      
      private var m_allBtn:F_button;
      
      private var m_fashionBtn:F_button;
      
      private var m_soulBtn:F_button;
      
      private var m_taskBtn:F_button;
      
      private var m_filters1:Array;
      
      private var m_innerBg:DisplayObject;
      
      private var m_goldLabel:F_label;
      
      private var m_goldBindLabel:F_label;
      
      private var m_syceeLabel:F_label;
      
      private var m_syceeBindLabel:F_label;
      
      private var m_goldImg:Bitmap;
      
      private var m_goldBindImg:Bitmap;
      
      private var m_syceeImg:Bitmap;
      
      private var m_syceeBindImg:Bitmap;
      
      private var m_bagNumLabel:F_label;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_cur_pg:int;
      
      private var m_cur_gird:int;
      
      private var m_vipMenu:ViewEquipMenu;
      
      private var m_clickObj:Object;
      
      private var m_tidyMovie:MovieClip;
      
      private var m_tidyPrompt:MovieClip;
      
      private var m_closeTidy:F_button;
      
      private var m_isShowPrompt:Boolean = true;
      
      private var m_txtSearch:TextField;
      
      private var m_sellHint:BackPackSellHint;
      
      private var m_mcFind:MovieClip;
      
      private var m_btnFind:SimpleButton;
      
      private var m_tabFind:F_tabBar;
      
      private var m_curFindPage:int;
      
      private var m_curFindPg:int;
      
      private var m_findMax:int;
      
      private var m_gridFindList:Vector.<F_GridPack>;
      
      private var m_bagFindNumLabel:F_label;
      
      private var m_preFindPageBtn:F_button;
      
      private var m_nextFindPageBtn:F_button;
      
      private var m_findArr:Array = [[],[],[],[],[],[],[],[]];
      
      private var m_curFindArr:Array;
      
      public function PanelBackpack()
      {
         super();
         Global.g_LocalEvents.addEventListener("VIP_STATUS_CHANGED",onVipStatusChanged);
      }
      
      public function checkSellHintPop() : Boolean
      {
         if(m_sellHint)
         {
            return m_sellHint.visible;
         }
         return false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_allBtn = new F_button(m_mainView["fla_btnTabAll"]);
         m_soulBtn = new F_button(m_mainView["fla_btnTabSoul"]);
         m_taskBtn = new F_button(m_mainView["fla_btnTabEquipment"]);
         m_allBtn.name = m_tabName[0];
         m_soulBtn.name = m_tabName[1];
         m_taskBtn.name = m_tabName[2];
         m_taskBtn.enabled = false;
         m_tab = new F_tabBar();
         m_tab.pushButton(m_allBtn);
         m_tab.pushButton(m_soulBtn);
         m_tab.pushButton(m_taskBtn);
         m_tab.pushSimpleBtn(m_mainView["fla_btnTabGoods"],m_tabName[4]);
         m_tab.selectIndex = 1;
         m_filters1 = [new DropShadowFilter(0,0,3282692,1,2,2,16)];
         m_gridList = new Vector.<F_GridPack>();
         initGrids();
         this.m_bagNumLabel = new F_label(m_mainView["fla_textPageNum"]);
         this.m_bagNumLabel.text += "1";
         this.m_bagNumLabel.text += "/";
         this.m_bagNumLabel.text += DataBackpackControl.getInstance().maxPage.toString();
         m_tidyButton = new F_button(m_mainView["fla_btnTidy"]);
         m_splitButton = new F_button(m_mainView["fla_btnSplit"]);
         m_sellButton = new F_button(m_mainView["fla_btnSell"]);
         this.m_syceeLabel = new F_label(m_mainView["fla_textSyceeLabel"]);
         this.m_syceeBindLabel = new F_label(m_mainView["fla_textSyceeBindLabel"]);
         this.m_goldLabel = new F_label(m_mainView["fla_textGoldLabel"]);
         this.m_goldBindLabel = new F_label(m_mainView["fla_textGoldBindLabel"]);
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         this.m_cur_pg = 1;
         m_tidyPrompt = m_mainView["fla_mcTidyPrompt"];
         m_closeTidy = new F_button(m_tidyPrompt["fla_btnClose"]);
         m_tidyPrompt.visible = false;
         m_closeTidy.addEventListener("click",onCloseTidyPrompt);
         addChild(m_tidyPrompt);
         addSearchText();
         m_sellHint = new BackPackSellHint(m_mainView["fla_mcSellHint"] as MovieClip,1);
         m_tidyMovie = m_mainView["fla_mcTidyEff"];
         m_tidyMovie.gotoAndStop(1);
         m_tidyMovie.visible = false;
         m_tidyMovie.addFrameScript(m_tidyMovie.totalFrames - 1,onTidyTimerComplete);
         initFind();
         ExtendBagModule.getInstance().pushMc(m_mainView["fla_mcExtendBag"] as MovieClip);
      }
      
      private function initFind() : void
      {
         var _loc4_:F_GridPack = null;
         var _loc3_:String = null;
         m_mcFind = m_mainView["fla_mcFind"];
         m_mcFind.visible = false;
         m_btnFind = m_mainView["fla_btnFind"];
         m_btnFind.addEventListener("click",onFindView);
         m_tabFind = new F_tabBar();
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind1"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind2"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind3"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind4"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind5"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind6"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind7"]);
         m_tabFind.pushSimpleBtn(m_mcFind["fla_btnfind8"]);
         m_tabFind.addEventListener("itemClick",onFindItemClick);
         m_curFindPage = 1;
         var _loc2_:int = 1;
         var _loc1_:int = 31;
         m_gridFindList = new Vector.<F_GridPack>();
         while(_loc2_ < _loc1_)
         {
            _loc3_ = "fla_mcGrid" + _loc2_.toString();
            _loc4_ = new F_GridPack(_loc2_,m_mcFind[_loc3_]);
            _loc4_.parentMoveAccept = this;
            _loc4_.addEventListener("mouseDown",onMouseUpHandler);
            m_gridFindList.push(_loc4_);
            _loc2_++;
         }
         m_bagFindNumLabel = new F_label(m_mcFind["fla_textPageNum"]);
         m_preFindPageBtn = new F_button(m_mcFind["fla_btnPrePage"]);
         m_nextFindPageBtn = new F_button(m_mcFind["fla_btnNextPage"]);
         m_preFindPageBtn.addEventListener("click",onFindPreBtnClick);
         m_nextFindPageBtn.addEventListener("click",onFindNextBtnClick);
         m_curFindPg = 1;
      }
      
      private function onFindView(param1:MouseEvent) : void
      {
         m_mcFind.visible = !m_mcFind.visible;
         updateFindGrid();
      }
      
      private function onFindItemClick(param1:ItemClickEvent) : void
      {
         m_curFindPg = 1;
         m_curFindPage = m_tabFind.selectIndex;
         updateFindGrid();
      }
      
      private function onFindPreBtnClick(param1:MouseEvent) : void
      {
         if(m_curFindPg > 1)
         {
            m_curFindPg = m_curFindPg - 1;
            updateFindGrid();
         }
      }
      
      private function onFindNextBtnClick(param1:MouseEvent) : void
      {
         if(m_curFindPg < m_findMax)
         {
            m_curFindPg = m_curFindPg + 1;
            updateFindGrid();
         }
      }
      
      public function updateFind() : void
      {
         var _loc7_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc3_:Vector.<PropBaseData> = undefined;
         var _loc1_:Boolean = false;
         var _loc4_:PropBaseData = null;
         var _loc6_:SoulTreasureBaseXmlData = null;
         var _loc5_:int = 0;
         _loc1_ = false;
         _loc5_ = 0;
         m_findArr[0] = [];
         m_findArr[1] = [];
         m_findArr[2] = [];
         m_findArr[3] = [];
         m_findArr[4] = [];
         m_findArr[5] = [];
         m_findArr[6] = [];
         m_findArr[7] = [];
         _loc2_ = 0;
         while(_loc2_ < m_itemList[1].length)
         {
            _loc7_ = m_itemList[1][_loc2_];
            _loc3_ = _loc7_.getSoulTreasureVec();
            if(_loc3_.length)
            {
               _loc1_ = false;
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = _loc3_[_loc5_];
                  _loc6_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc4_.itemId) as SoulTreasureBaseXmlData;
                  if(_loc6_.Quality == 6)
                  {
                     _loc1_ = true;
                  }
                  _loc5_++;
               }
               if(_loc1_)
               {
                  m_findArr[0].push(_loc7_);
               }
            }
            if(_loc7_.deityWeaponId != "")
            {
               if(_loc7_.deityWeaponQuality == 1)
               {
                  m_findArr[1].push(_loc7_);
               }
            }
            if(_loc7_.footId)
            {
               m_findArr[2].push(_loc7_);
            }
            if(_loc7_.SpecialAct)
            {
               m_findArr[3].push(_loc7_);
            }
            if(_loc7_.SpecialAct2)
            {
               m_findArr[3].push(_loc7_);
            }
            if(_loc7_.maskId)
            {
               m_findArr[4].push(_loc7_);
            }
            if(_loc7_.haloId)
            {
               m_findArr[5].push(_loc7_);
            }
            if(_loc7_.waterId)
            {
               m_findArr[6].push(_loc7_);
            }
            if(_loc7_.mentalMethodQualityList.length)
            {
               _loc1_ = false;
               _loc5_ = 0;
               while(_loc5_ < _loc7_.mentalMethodQualityList.length)
               {
                  if(_loc7_.mentalMethodQualityList[_loc5_] == 5)
                  {
                     _loc1_ = true;
                  }
                  _loc5_++;
               }
               if(_loc1_)
               {
                  m_findArr[7].push(_loc7_);
               }
            }
            _loc2_++;
         }
      }
      
      public function updateFindGrid() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         if(m_mcFind.visible == false)
         {
            return;
         }
         m_tabFind.setSelectIndexWithoutDispatchEvent(m_curFindPage);
         m_curFindArr = m_findArr[m_curFindPage - 1];
         m_findMax = (m_curFindArr.length + 30 - 1) / 30;
         if(m_findMax <= 0)
         {
            m_findMax = 1;
         }
         m_bagFindNumLabel.text = m_curFindPg + "/" + m_findMax;
         _loc3_ = 0;
         while(_loc3_ < 30)
         {
            _loc1_ = (m_curFindPg - 1) * 30 + _loc3_;
            _loc2_ = m_curFindArr[_loc1_];
            m_gridFindList[_loc3_].addOrUpdateIcon(_loc2_,6,true);
            if(_loc2_)
            {
               _loc2_.father = 1;
            }
            else
            {
               m_gridFindList[_loc3_].lock = false;
               m_gridFindList[_loc3_].tipContent = "";
            }
            _loc3_++;
         }
      }
      
      private function addSearchText() : void
      {
         m_txtSearch = new TextField();
         m_txtSearch.type = "input";
         m_txtSearch.width = 75;
         m_txtSearch.height = 25;
         m_txtSearch.x = 230;
         m_txtSearch.y = 60;
         m_txtSearch.autoSize = "none";
         m_txtSearch.maxChars = 8;
         m_mainView.addChild(m_txtSearch);
         var _loc1_:CommonSearchText = new CommonSearchText(m_txtSearch,"搜索...");
         _loc1_.strDefault = "搜索...";
         _loc1_.updateCallback = updateBackpack;
      }
      
      private function onVipStatusChanged(param1:LocalEvent) : void
      {
      }
      
      private function onCloseTidyPrompt(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         m_tidyPrompt.visible = false;
         m_isShowPrompt = false;
      }
      
      private function showTidyPrompt() : void
      {
         if(m_isShowPrompt == false)
         {
            m_tidyPrompt.visible = false;
            return;
         }
         m_tidyPrompt.visible = true;
      }
      
      private function hideTidyPrompt() : void
      {
         m_tidyPrompt.visible = false;
         m_isShowPrompt = true;
      }
      
      override public function show() : void
      {
         super.show();
         selectItem(BackpackControl.getInstance().curPage);
      }
      
      public function updateIndebt() : void
      {
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         m_cur_pg -= 1;
         updateBackpack();
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         m_cur_pg += 1;
         updateBackpack();
      }
      
      public function selectItem(param1:int) : void
      {
         m_tab.selectIndex = param1;
         onItemClickHandler();
      }
      
      private function onItemClickHandler(param1:ItemClickEvent = null) : void
      {
         switch(int(m_tab.selectIndex) - 1)
         {
            case 0:
               break;
            default:
               MainUIContorl.getInstance().selectIndex = 2;
         }
         BackpackControl.getInstance().curPage = m_tab.selectIndex;
         this.clearGridSelect();
         this.m_cur_pg = 1;
         this.updateBackpack();
      }
      
      public function updateBackpack(param1:String = "") : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!this.isPopUp)
         {
            return;
         }
         if(param1 != "")
         {
            m_cur_pg = 1;
         }
         else if(m_txtSearch && m_txtSearch.text != "")
         {
            m_txtSearch.text = "搜索...";
         }
         if(this.m_tab.selectIndex == 1)
         {
            _loc3_ = DataBackpackControl.getInstance().maxItemNum;
            _loc2_ = DataBackpackControl.getInstance().maxPage;
            _loc4_ = ((this.m_itemList[this.m_tab.selectIndex - 1] as Array).length + 36 - 1) / 36;
            if(_loc4_ > _loc2_)
            {
               _loc2_ = _loc4_;
            }
            if(m_cur_pg < 1)
            {
               m_cur_pg = 1;
               return;
            }
            if(m_cur_pg > _loc2_)
            {
               m_cur_pg = _loc2_;
               return;
            }
            m_bagNumLabel.text = m_cur_pg.toString() + "/" + _loc2_;
         }
         else
         {
            _loc2_ = ((this.m_itemList[this.m_tab.selectIndex - 1] as Array).length + 36 - 1) / 36;
            if(_loc2_ < 1)
            {
               _loc2_ = 1;
            }
            if(m_cur_pg < 1)
            {
               m_cur_pg = 1;
               return;
            }
            if(m_cur_pg > _loc2_)
            {
               m_cur_pg = _loc2_;
               return;
            }
            m_bagNumLabel.text = m_cur_pg.toString() + "/" + _loc2_;
         }
         this.clearGridSelect();
         this.updateIconCurPage(param1);
      }
      
      private function onTidyTimerComplete() : void
      {
         BackpackControl.getInstance().updateTidyButtonEnabled();
         m_tidyMovie.gotoAndStop(1);
         m_tidyMovie.visible = false;
         m_tidyButton.button.mouseEnabled = true;
      }
      
      public function popInit() : void
      {
         this.updateButtonState();
         this.updateBackpackMoney(null);
         addEventListener("click",this.onClickHandler);
         addEventListener("mouseDown",this.onMouseDownHandler);
         addEventListener("doubleClick",this.doubleClickHandler);
         Global.g_LocalEvents.addEventListener("updateGameMoney",this.updateBackpackMoney);
         Global.g_LocalEvents.addEventListener("updatePackNum",this.updateBackpackNum);
         this.m_tab.addEventListener("itemClick",this.onItemClickHandler);
         this.m_tidyButton.addEventListener("click",this.onButtonClickHandler);
         this.m_splitButton.addEventListener("click",this.onButtonClickHandler);
         m_sellButton.addEventListener("click",this.onButtonClickHandler);
         m_sellHint.clear();
         initAllIcons(true);
      }
      
      public function removeInit() : void
      {
         removeEventListener("click",this.onClickHandler);
         removeEventListener("mouseDown",this.onMouseDownHandler);
         removeEventListener("doubleClick",this.doubleClickHandler);
         Global.g_LocalEvents.removeEventListener("updateGameMoney",this.updateBackpackMoney);
         Global.g_LocalEvents.removeEventListener("updatePackNum",this.updateBackpackNum);
         this.m_tab.removeEventListener("itemClick",this.onItemClickHandler);
         this.m_tidyButton.removeEventListener("click",this.onButtonClickHandler);
         this.m_splitButton.removeEventListener("click",this.onButtonClickHandler);
         this.m_sellButton.removeEventListener("click",this.onButtonClickHandler);
      }
      
      private function initGrids() : void
      {
         var _loc4_:F_GridPack = null;
         var _loc3_:String = null;
         var _loc2_:int = 1;
         var _loc1_:int = 37;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = "fla_mcGrid" + _loc2_.toString();
            _loc4_ = new F_GridPack(_loc2_,m_mainView[_loc3_]);
            _loc4_.parentMoveAccept = this;
            _loc4_.addEventListener("mouseDown",onMouseUpHandler);
            m_gridList.push(_loc4_);
            _loc2_++;
         }
      }
      
      override protected function measure() : void
      {
         measuredWidth = 360;
         measuredHeight = 470;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      private function getOneButton(param1:String, param2:Number, param3:Number) : XyTextButton
      {
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = param1;
         _loc4_.fontSize = 12;
         _loc4_.setActualSize(param2,param3);
         addElementR(_loc4_);
         return _loc4_;
      }
      
      private function getOneBitmap(param1:String) : Bitmap
      {
         var _loc2_:Bitmap = UIFactory.getBitmap(param1);
         addElementR(_loc2_);
         return _loc2_;
      }
      
      private function getOneSkinLabel(param1:String, param2:int, param3:int) : XySkinLabel
      {
         var _loc4_:XySkinLabel = new XySkinLabel();
         _loc4_.skin = null;
         _loc4_.mouseChildren = false;
         _loc4_.mouseEnabled = false;
         _loc4_.autoSize = false;
         _loc4_.setActualSize(param2,param3);
         _loc4_.font = "宋体";
         _loc4_.fontColor = 16777215;
         _loc4_.fontSize = 13;
         _loc4_.text = param1;
         _loc4_.textField.filters = ColorTool.BLACK_BORDER;
         return _loc4_;
      }
      
      private function getOneMoneyImg(param1:int) : Bitmap
      {
         var _loc2_:Bitmap = null;
         if(param1 == 1)
         {
            _loc2_ = UIFactory.getBitmap("SJ_Common_Icon_yb");
         }
         else if(param1 == 2)
         {
            _loc2_ = UIFactory.getBitmap("SJ_Common_Icon_yb_bd");
         }
         else if(param1 == 3)
         {
            _loc2_ = UIFactory.getBitmap("SJ_Common_Icon_tb");
         }
         else
         {
            _loc2_ = UIFactory.getBitmap("SJ_Common_Icon_tb_bd");
         }
         addElementBottom(_loc2_);
         return _loc2_;
      }
      
      private function clearGridSelect() : void
      {
         if(this.m_cur_gird > 0)
         {
            this.m_gridList[this.m_cur_gird - 1].setUnSelectEffect();
         }
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         this.clearGridSelect();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = null;
         param1.stopPropagation();
         this.m_clickObj = param1.target;
         if(param1.shiftKey)
         {
            if(param1.target is IconPackage)
            {
               _loc2_ = IconPackage(param1.target).absIconData as PropBaseData;
               _loc2_.bagType = 1;
               ChatControl.getInstance().addInputGoods(_loc2_);
            }
         }
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:* = null;
         var _loc3_:PromptMsgBackpackFull = null;
         param1.stopPropagation();
         switch(param1.target)
         {
            case this.m_tidyButton:
               tidyBackpack();
               break;
            case this.m_splitButton:
               if(DataBackpackControl.getInstance().getEmptyStationCount() < 1)
               {
                  _loc3_ = new PromptMsgBackpackFull();
                  PromptWindowControl.getInstance().prompt(_loc3_);
                  return;
               }
               MouseControl.getInstance().enterOrExitState(MouseControl.getInstance().m_stateSplit);
               break;
            case this.m_sellButton:
               onClickSellBtn();
         }
      }
      
      private function onClickSellBtn() : void
      {
         m_sellHint.visible = !m_sellHint.visible;
         hideTidyPrompt();
      }
      
      public function tidyBackpack() : void
      {
         if(m_tidyMovie.visible == true)
         {
            return;
         }
         m_tidyMovie.gotoAndPlay(1);
         m_tidyMovie.visible = true;
         m_tidyButton.button.mouseEnabled = false;
         DataBackpackControl.getInstance().tidyBackpack();
         Global.g_LocalEvents.dispatchEvent(new GameEvent("ADJUST_ITEM_BAG"));
      }
      
      private function updateBackpackMoney(param1:LocalEvent) : void
      {
         this.m_syceeLabel.text = MoneyControl.getInstance().getFormatSycee();
         this.m_syceeBindLabel.text = MoneyControl.getInstance().getFormatStore();
         this.m_goldLabel.text = MoneyControl.getInstance().getFormatGold();
         this.m_goldBindLabel.text = MoneyControl.getInstance().getFormatTael();
      }
      
      private function updateBackpackNum(param1:LocalEvent) : void
      {
         this.upItemList();
         this.updateBackpack();
      }
      
      private function getGridByStation(param1:int) : AbsGrid
      {
         return this.m_gridList[param1 - 1] as AbsGrid;
      }
      
      public function initAllIcons(param1:Boolean) : void
      {
         if(param1)
         {
            this.upItemList();
            updateFind();
         }
         this.updateBackpack();
         updateFindGrid();
         if(DataBackpackControl.getInstance().getEmptyStationCount() < 2)
         {
            showTidyPrompt();
         }
         else
         {
            hideTidyPrompt();
         }
      }
      
      public function upItemList() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:Dictionary = DataBackpackControl.getInstance().dic;
         this.m_itemList[0] = [];
         this.m_itemList[1] = [];
         this.m_itemList[2] = [];
         this.m_itemList[3] = [];
         for each(var _loc1_:String in _loc3_)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc1_);
            if(!_loc2_)
            {
               continue;
            }
            this.m_itemList[0][_loc2_.index - 1] = _loc2_;
            switch(int(_loc2_.ItemKind1) - 1)
            {
               case 0:
                  switch(int(_loc2_.ItemKind2) - 7)
                  {
                     case 0:
                     case 1:
                     case 2:
                     case 3:
                     case 7:
                     case 13:
                     case 14:
                     case 15:
                     case 16:
                        break;
                     case 9:
                        this.m_itemList[1].push(_loc2_);
                        _loc2_.mapIndex = this.m_itemList[1].length;
                        break;
                     default:
                        this.m_itemList[2].push(_loc2_);
                        _loc2_.mapIndex = this.m_itemList[2].length;
                  }
                  break;
               default:
                  this.m_itemList[3].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[3].length;
            }
         }
      }
      
      public function rollBackPG() : void
      {
         this.updateBackpack();
      }
      
      private function updateIconCurPage(param1:String = "") : void
      {
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc8_:SoulSlotXmlData = null;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = DataBackpackControl.getInstance().maxItemNum;
         var _loc13_:Array = m_itemList[this.m_tab.selectIndex - 1];
         if(param1 != "")
         {
            _loc13_ = [];
            _loc6_ = 0;
            while(_loc6_ < m_itemList[this.m_tab.selectIndex - 1].length)
            {
               _loc2_ = m_itemList[this.m_tab.selectIndex - 1][_loc6_];
               if(_loc2_ && _loc2_.name.indexOf(param1) != -1)
               {
                  _loc13_.push(_loc2_);
               }
               _loc6_++;
            }
         }
         _loc4_ = 0;
         while(_loc4_ < 36)
         {
            _loc3_ = (m_cur_pg - 1) * 36 + _loc4_;
            _loc10_ = _loc13_[_loc3_];
            if(_loc10_)
            {
               _loc10_.father = 1;
            }
            m_gridList[_loc4_].addOrUpdateIcon(_loc10_,6,true);
            if(_loc10_)
            {
               m_gridList[_loc4_].showSkinTips(_loc10_.soulSkinItem > 0);
            }
            else
            {
               m_gridList[_loc4_].showSkinTips(false);
            }
            if(_loc10_)
            {
               _loc8_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc10_.id);
               if(_loc8_)
               {
                  if(_loc8_.rebirth == 1 && _loc10_.soulBallQuality >= 98)
                  {
                     if(_loc10_.soulRebirth > 0)
                     {
                        m_gridList[_loc4_].showmlimitZhuan(true,1);
                     }
                     else
                     {
                        m_gridList[_loc4_].showmlimitZhuan(true);
                     }
                  }
                  else
                  {
                     m_gridList[_loc4_].showmlimitZhuan(false);
                  }
               }
               else
               {
                  m_gridList[_loc4_].showmlimitZhuan(false);
               }
            }
            else
            {
               m_gridList[_loc4_].showmlimitZhuan(false);
            }
            m_gridList[_loc4_].addGrey = false;
            m_gridList[_loc4_].showStagePay(false);
            m_gridList[_loc4_].showVeteranFlag(false,false);
            if(_loc10_)
            {
               if(_loc10_.isStagePay)
               {
                  if(_loc10_.stagePayOver)
                  {
                     m_gridList[_loc4_].showStagePay(true);
                     m_gridList[_loc4_].addGrey = true;
                  }
                  else
                  {
                     m_gridList[_loc4_].showStagePay(true,1);
                  }
               }
               else if(_loc10_.veteranSoulLimitTime == 0)
               {
                  m_gridList[_loc4_].showVeteranFlag(false,false);
               }
               else
               {
                  m_gridList[_loc4_].showVeteranFlag(true,_loc10_.veteranOver);
               }
            }
            m_gridList[_loc4_].visible = true;
            if(this.m_tab.selectIndex == 1)
            {
               if(GameData.me.IAmGP)
               {
                  _loc12_ = int(GameData.me.vipLevel);
                  if(GameData.me.vipLevel >= 5)
                  {
                     _loc7_ = 3;
                  }
                  else if(GameData.me.vipLevel >= 3)
                  {
                     _loc7_ = 2;
                  }
                  else if(GameData.me.vipLevel >= 1)
                  {
                     _loc7_ = 1;
                  }
               }
               switch((_loc9_ = (_loc3_ - _loc5_ + _loc7_ * 36 + 36) / 36) - 1)
               {
                  case 0:
                     m_gridList[_loc4_].tipContent = "开通GP1开启";
                     break;
                  case 1:
                     m_gridList[_loc4_].tipContent = "开通GP3开启";
                     break;
                  case 2:
                     m_gridList[_loc4_].tipContent = "开通GP5开启";
                     break;
                  case 3:
                     if(!_loc10_)
                     {
                        m_gridList[_loc4_].visible = false;
                     }
                     break;
                  default:
                     m_gridList[_loc4_].tipContent = "";
               }
               if(_loc3_ >= _loc5_)
               {
                  m_gridList[_loc4_].lock = true;
               }
               else
               {
                  m_gridList[_loc4_].lock = false;
               }
            }
            else
            {
               m_gridList[_loc4_].lock = false;
               m_gridList[_loc4_].tipContent = "";
            }
            _loc4_++;
         }
      }
      
      public function updateIconByStations(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(!param1 || param1.length == 0)
         {
            return;
         }
         for each(_loc2_ in param1)
         {
            this.updateIconByStation(_loc2_);
         }
         ShortcutControl.getInstance().hideGrids();
      }
      
      private function updateIconByStation(param1:int) : void
      {
         var _loc2_:AbsGrid = null;
         var _loc3_:int = (m_cur_pg - 1) * 36 + 1;
         var _loc4_:int = _loc3_ + 35;
         if(Math.ceil(param1 / 36) == m_cur_pg)
         {
            _loc2_ = this.getGridByStation((param1 - 1) % 36 + 1);
            if(_loc2_)
            {
               _loc2_.addOrUpdateIcon(DataBackpackControl.getInstance().getProp(param1),6,true);
            }
         }
      }
      
      public function updateViewByExpand() : void
      {
         this.initGrids();
         invalidateSize();
         invalidateDisplayList();
      }
      
      public function updateButtonState() : void
      {
         this.m_tidyButton.enabled = staticCFG.backpackTidyState <= 0;
         this.m_splitButton.enabled = staticCFG.backpackSplitState <= 0;
      }
      
      public function disabledExpandButton() : void
      {
      }
      
      public function getGridIdByIndex(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:GridPackage = null;
         var _loc2_:PropBaseData = null;
         _loc4_ = 0;
         while(_loc4_ < this.m_gridList.length)
         {
            _loc3_ = this.m_gridList[_loc4_] as GridPackage;
            if(_loc3_.isOccupied())
            {
               _loc2_ = _loc3_.getGridIcon().absIconData as PropBaseData;
               if(_loc2_ && _loc2_.index == param1)
               {
                  return _loc4_ + 1;
               }
            }
            _loc4_++;
         }
         return -2;
      }
      
      public function getProp(param1:int) : PropBaseData
      {
         return this.m_itemList[0][param1 - 1] as PropBaseData;
      }
      
      public function getIndexByGridId(param1:int) : int
      {
         var _loc3_:PropBaseData = null;
         if(param1 < 1 || param1 > 36)
         {
            PromptControl.getInstance().autoDestroyText("格子ID不正确");
            return -1;
         }
         var _loc2_:F_GridPack = this.m_gridList[param1 - 1];
         if(this.m_tab.selectIndex == 1)
         {
            return (m_cur_pg - 1) * 36 + param1;
         }
         if(_loc2_.isOccupied())
         {
            _loc3_ = _loc2_.getGridIcon().absIconData as PropBaseData;
            return _loc3_.index;
         }
         return -2;
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         trace("accept");
         if(!(param1.parentMoveAccept is IMIMoveAcceptItem))
         {
            return;
         }
         if(param1.parentMoveAccept is PanelBackpack)
         {
            _loc3_ = this.getIndexByGridId(param1.orgIndex);
            _loc2_ = this.getIndexByGridId(param1.toIndex);
            if(_loc3_ < 0 || _loc2_ < 0 || _loc3_ == _loc2_)
            {
               return;
            }
            DataBackpackControl.getInstance().changeStation(1,1,_loc3_,_loc2_);
         }
         else if(param1.parentMoveAccept is RoleView)
         {
            _loc2_ = this.getIndexByGridId(param1.toIndex);
            if(_loc2_ == -2)
            {
               _loc2_ = 1;
            }
            if(_loc2_ < 0)
            {
               return;
            }
            Send.takeoffFit((param1.absIconData as PropBaseData).ItemKind2,_loc2_);
         }
      }
      
      public function getIMIMoveableByStation(param1:int) : IMIMoveable
      {
         var _loc2_:AbsGrid = this.getGridByStation(param1);
         if(!_loc2_)
         {
            return null;
         }
         return _loc2_.getGridIcon();
      }
      
      public function updateSuitByStations(param1:Array) : void
      {
      }
      
      public function updatePlayer() : void
      {
      }
      
      public function initSuitIcons() : void
      {
      }
      
      public function showGrids() : void
      {
      }
      
      public function hideGrids() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:F_GridPack = null;
         var _loc3_:PropBaseData = null;
         for each(_loc2_ in this.m_gridList)
         {
            if(_loc2_.isOccupied())
            {
               _loc3_ = _loc2_.getGridIcon().absIconData as PropBaseData;
               if(int(GameData.g_propCool.getValue(_loc3_.itemId)) > 0 || int(GameData.g_propCool.getValue("type" + _loc3_.coolType)) > 0)
               {
                  _loc2_.getGridIcon().iconCooldown();
               }
               else
               {
                  _loc2_.getGridIcon().iconActivate();
               }
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
         trace("pickup");
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         m_sellHint.visible = true;
         hideTidyPrompt();
      }
      
      private function doubleClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IconPackage && Boolean((param1.target as IMIMoveable).moveable))
         {
            staticCFG.backpackDoubleClick = 1;
            IconPackage(param1.target).parentType = 1;
            IconPackage(param1.target).doubleClickUse();
            Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_BACKUP_CLICK_ITEM"));
         }
      }
      
      private function onMouseDownHandler(param1:MouseEvent) : void
      {
         if(param1.target is IconPackage)
         {
            return;
         }
         param1.stopPropagation();
         MouseControl.getInstance().onMouseDown(null);
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
         trace("doubleAccept");
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
         trace("pickupfinish");
         ShortcutControl.getInstance().hideGrids();
      }
      
      public function resetIndex() : void
      {
         if(this.m_cur_gird > 0)
         {
            this.m_gridList[this.m_cur_gird - 1].setUnSelectEffect();
         }
         this.m_tab.selectIndex = 1;
         m_cur_pg = 1;
      }
      
      override public function windowClose() : void
      {
         BackpackControl.getInstance().closePanelBackpack();
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_CLOSE_BACKUP_PANEL"));
      }
      
      override public function showLeftPack() : void
      {
         super.showLeftPack();
         this.invalidateDisplayList();
      }
      
      override public function showAll() : void
      {
         super.showAll();
         this.invalidateDisplayList();
      }
   }
}

