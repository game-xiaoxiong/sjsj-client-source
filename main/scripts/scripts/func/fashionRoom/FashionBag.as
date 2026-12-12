package func.fashionRoom
{
   import animation.ITween;
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import control.mouse.IMIMoveAcceptItem;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.IconPackage;
   import control.ui.ChatControl;
   import data.GameData;
   import data.gp.GPLevelData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import net.protocol.goods.Send;
   import ui.backpack.BackPackSellHint;
   import ui.commonComponent.CommonSearchText;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class FashionBag extends UIComponent implements ITween, IMIMoveAcceptItem
   {
      
      private const m_tabNames:Array = ["All","Face","Fashion","HandHold","BackGround","Shoes","Back"];
      
      private const STAUS:int = 1;
      
      private const m_maxNum:int = 42;
      
      private var m_maxPage:int = 6;
      
      private var m_mainView:MovieClip;
      
      private var m_tab:F_tabBar;
      
      private var m_curPage:int;
      
      private var m_curGrid:int;
      
      private var m_itemList:Array = [[],[],[],[],[],[],[],[]];
      
      private var m_gridList:Vector.<F_GridPack>;
      
      private var m_btnPre:F_button;
      
      private var m_btnNext:F_button;
      
      private var m_bagNum:F_label;
      
      private var m_tidyButton:F_button;
      
      private var m_tidyMovie:MovieClip;
      
      private var m_sellButton:F_button;
      
      private var m_sellHint:BackPackSellHint;
      
      private var m_enabled:Boolean;
      
      private var m_txtSearch:TextField;
      
      public function FashionBag(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         initTabBar();
         initGrids();
         m_bagNum = new F_label(m_mainView["fla_textPageNum"] as TextField);
         m_btnPre = new F_button(m_mainView["fla_btnPrePage"] as SimpleButton);
         m_btnNext = new F_button(m_mainView["fla_btnNextPage"] as SimpleButton);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         m_tidyButton = new F_button(m_mainView["fla_btnTidy"] as SimpleButton);
         m_tidyMovie = m_mainView["fla_mcTidyEff"] as MovieClip;
         m_tidyMovie.gotoAndStop(1);
         m_tidyMovie.visible = false;
         m_tidyMovie.addFrameScript(m_tidyMovie.totalFrames - 1,onTidyTimerComplete);
         m_sellButton = new F_button(m_mainView["fla_btnSell"] as SimpleButton);
         m_sellHint = new BackPackSellHint(m_mainView["fla_mcSell"] as MovieClip,5);
         addSearchText();
         popInit();
         m_curPage = 1;
         updateBag();
      }
      
      private function onTidyTimerComplete() : void
      {
         m_tidyMovie.gotoAndStop(1);
         m_tidyMovie.visible = false;
         m_tidyButton.button.mouseEnabled = true;
         m_tidyButton.enabled = true;
      }
      
      private function initTabBar() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_button = null;
         var _loc3_:int = int(m_tabNames.length);
         m_tab = new F_tabBar();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc1_ = new F_button(m_mainView["fla_btnTab" + m_tabNames[_loc2_]] as SimpleButton);
            m_tab.pushButton(_loc1_);
            _loc2_++;
         }
         m_tab.selectIndex = 1;
      }
      
      private function initGrids() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:F_GridPack = null;
         m_gridList = new Vector.<F_GridPack>();
         _loc2_ = 0;
         while(_loc2_ < 42)
         {
            _loc1_ = _loc2_ + 1;
            _loc3_ = new F_GridPack(_loc1_,m_mainView["fla_mcGrid" + _loc1_] as MovieClip);
            _loc3_.parentMoveAccept = this;
            _loc3_.addEventListener("mouseDown",onMouseUpHandler);
            m_gridList.push(_loc3_);
            _loc2_++;
         }
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         clearGridSelect();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      public function popInit() : void
      {
         m_tidyButton.addEventListener("click",onButtonClickHandler);
         m_sellButton.addEventListener("click",onShowSell);
         m_tab.addEventListener("itemClick",onItemClickHandler);
         m_mainView.addEventListener("click",onClickHandler);
         m_mainView.addEventListener("mouseDown",onMouseDownHandler);
         m_mainView.addEventListener("doubleClick",onDoubleClickHandler);
         m_sellHint.clear();
         initAllIcons(true);
      }
      
      public function removeInit() : void
      {
         m_tab.removeEventListener("itemClick",onItemClickHandler);
         m_sellButton.removeEventListener("click",onShowSell);
         m_mainView.removeEventListener("click",onClickHandler);
         m_mainView.removeEventListener("mouseDown",onMouseDownHandler);
         m_mainView.removeEventListener("doubleClick",onDoubleClickHandler);
      }
      
      private function onShowSell(param1:MouseEvent) : void
      {
         m_sellHint.visible = !m_sellHint.visible;
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:Object = param1.target;
         if(m_tidyButton === _loc2_)
         {
            tidyBag();
         }
      }
      
      private function tidyBag() : void
      {
         m_tidyMovie.play();
         m_tidyMovie.visible = true;
         m_tidyButton.button.mouseEnabled = false;
         FashionDataControl.getInstance().tidyBag();
      }
      
      private function addSearchText() : void
      {
         m_txtSearch = new TextField();
         m_txtSearch.type = "input";
         m_txtSearch.width = 95;
         m_txtSearch.height = 25;
         m_txtSearch.x = 460;
         m_txtSearch.y = 270;
         m_txtSearch.autoSize = "none";
         m_txtSearch.maxChars = 8;
         m_mainView.addChild(m_txtSearch);
         var _loc1_:CommonSearchText = new CommonSearchText(m_txtSearch,"搜索...");
         _loc1_.strDefault = "搜索...";
         _loc1_.updateCallback = updateBackpack;
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = null;
         param1.stopPropagation();
         if(param1.shiftKey)
         {
            if(param1.target is IconPackage)
            {
               _loc2_ = IconPackage(param1.target).absIconData as PropBaseData;
               _loc2_.bagType = 5;
               ChatControl.getInstance().addInputGoods(_loc2_);
            }
            return;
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
      
      private function onDoubleClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IconPackage && Boolean((param1.target as IMIMoveable).moveable))
         {
            IconPackage(param1.target).parentType = 5;
            IconPackage(param1.target).doubleClickUse();
         }
      }
      
      public function initAllIcons(param1:Boolean) : void
      {
         if(param1)
         {
            updateItemList();
         }
         updateBag();
      }
      
      private function updateItemList() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:Dictionary = null;
         _loc3_ = FashionDataControl.getInstance().dic;
         this.m_itemList[0] = [];
         this.m_itemList[1] = [];
         this.m_itemList[2] = [];
         this.m_itemList[3] = [];
         this.m_itemList[4] = [];
         this.m_itemList[5] = [];
         this.m_itemList[6] = [];
         for each(var _loc1_:String in _loc3_)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc1_);
            if(!_loc2_)
            {
               continue;
            }
            this.m_itemList[0][_loc2_.index - 1] = _loc2_;
            if(_loc2_.ItemKind1 == 7)
            {
               this.m_itemList[7].push(_loc2_);
               _loc2_.mapIndex = this.m_itemList[7].length;
            }
            else if(_loc2_.ItemKind1 != 1)
            {
               continue;
            }
            switch(int(_loc2_.ItemKind2) - 9)
            {
               case 0:
                  this.m_itemList[3].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[3].length;
                  break;
               case 1:
                  this.m_itemList[6].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[6].length;
                  break;
               case 11:
                  this.m_itemList[1].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[1].length;
                  break;
               case 13:
                  this.m_itemList[5].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[5].length;
                  break;
               case 14:
                  this.m_itemList[4].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[4].length;
                  break;
               default:
                  this.m_itemList[2].push(_loc2_);
                  _loc2_.mapIndex = this.m_itemList[2].length;
            }
         }
      }
      
      public function updateBag() : void
      {
         this.checkMaxPage();
         clearGridSelect();
         m_bagNum.text = m_curPage + "/" + m_maxPage;
         updateIconCurPage();
      }
      
      public function updateBackpack(param1:String = "") : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1 != "")
         {
            m_curPage = 1;
         }
         else if(m_txtSearch && m_txtSearch.text != "")
         {
            m_txtSearch.text = "搜索...";
         }
         if(this.m_tab.selectIndex == 1)
         {
            _loc2_ = DataBackpackControl.getInstance().maxPage;
            _loc3_ = ((this.m_itemList[this.m_tab.selectIndex - 1] as Array).length + 42 - 1) / 42;
            if(_loc3_ > _loc2_)
            {
               _loc2_ = _loc3_;
            }
            if(m_curPage < 1)
            {
               m_curPage = 1;
               return;
            }
            if(m_curPage > _loc2_)
            {
               m_curPage = _loc2_;
               return;
            }
            m_bagNum.text = m_curPage.toString() + "/" + _loc2_;
         }
         else
         {
            _loc2_ = ((this.m_itemList[this.m_tab.selectIndex - 1] as Array).length + 42 - 1) / 42;
            if(_loc2_ < 1)
            {
               _loc2_ = 1;
            }
            if(m_curPage < 1)
            {
               m_curPage = 1;
               return;
            }
            if(m_curPage > _loc2_)
            {
               m_curPage = _loc2_;
               return;
            }
            m_bagNum.text = m_curPage.toString() + "/" + _loc2_;
         }
         this.clearGridSelect();
         this.updateIconCurPage(param1);
      }
      
      private function checkMaxPage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GPLevelData = GPControl.getInstance().getGPLevelData(GameData.me.vipLevel);
         if(_loc1_)
         {
            _loc2_ = int(_loc1_.clothBag);
         }
         m_maxPage = (FashionDataControl.getInstance().maxItemNum - 1) / 42 + 1;
         if(m_maxPage < 3)
         {
            m_maxPage = 3;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            updateBag();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            updateBag();
         }
      }
      
      private function onItemClickHandler(param1:ItemClickEvent) : void
      {
         m_curPage = 1;
         updateBag();
      }
      
      private function updateIconCurPage(param1:String = "") : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc10_:F_GridPack = null;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:PropBaseData = null;
         _loc9_ = null;
         var _loc4_:SoulSlotXmlData = null;
         _loc3_ = int(FashionDataControl.getInstance().maxItemNum);
         var _loc11_:Array = m_itemList[this.m_tab.selectIndex - 1];
         if(param1 != "")
         {
            _loc11_ = [];
            _loc8_ = 0;
            while(_loc8_ < m_itemList[this.m_tab.selectIndex - 1].length)
            {
               _loc5_ = m_itemList[this.m_tab.selectIndex - 1][_loc8_];
               if(_loc5_ && _loc5_.name.indexOf(param1) != -1)
               {
                  _loc11_.push(_loc5_);
               }
               _loc8_++;
            }
         }
         _loc7_ = 0;
         while(_loc7_ < 42)
         {
            _loc6_ = _loc7_ + (m_curPage - 1) * 42;
            if(_loc6_ >= _loc3_)
            {
               _loc2_ = true;
            }
            else
            {
               _loc2_ = false;
            }
            _loc9_ = _loc11_[_loc6_];
            _loc10_ = m_gridList[_loc7_];
            if(_loc9_)
            {
               _loc9_.father = 1;
            }
            _loc10_.addOrUpdateIcon(_loc9_,6,true);
            if(_loc9_)
            {
               _loc10_.showSkinTips(_loc9_.soulSkinItem > 0);
            }
            else
            {
               _loc10_.showSkinTips(false);
            }
            if(_loc9_)
            {
               _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc9_.id);
               if(_loc4_)
               {
                  if(_loc4_.rebirth == 1 && _loc9_.soulBallQuality >= 98)
                  {
                     if(_loc9_.soulRebirth > 0)
                     {
                        _loc10_.showmlimitZhuan(true,1);
                     }
                     else
                     {
                        _loc10_.showmlimitZhuan(true);
                     }
                  }
                  else
                  {
                     _loc10_.showmlimitZhuan(false);
                  }
               }
               else
               {
                  _loc10_.showmlimitZhuan(false);
               }
            }
            else
            {
               _loc10_.showmlimitZhuan(false);
            }
            if(_loc9_ && _loc9_.isStagePay)
            {
               if(_loc9_.stagePayOver)
               {
                  _loc10_.showStagePay(true);
                  _loc10_.addGrey = true;
               }
               else
               {
                  _loc10_.addGrey = false;
                  _loc10_.showStagePay(true,1);
               }
            }
            else
            {
               _loc10_.showStagePay(false);
               _loc10_.addGrey = false;
            }
            _loc10_.visible = true;
            if(m_tab.selectIndex == 1)
            {
               _loc10_.moveable = true;
            }
            else
            {
               _loc10_.moveable = false;
            }
            if(m_curPage <= 2 || m_curPage >= 9)
            {
               _loc10_.tipContent = "";
            }
            else
            {
               _loc10_.tipContent = "开通GP开启";
            }
            _loc10_.lock = _loc2_;
            _loc7_++;
         }
      }
      
      private function clearGridSelect() : void
      {
         if(m_curGrid > 0)
         {
            m_gridList[m_curGrid - 1].setUnSelectEffect();
         }
      }
      
      public function getIndexByGridId(param1:int) : int
      {
         if(param1 < 1 || param1 > 42)
         {
            PromptControl.getInstance().autoDestroyText("格子ID不正确");
            return -1;
         }
         var _loc2_:F_GridPack = m_gridList[param1 - 1];
         if(m_tab.selectIndex == 1)
         {
            return (m_curPage - 1) * 42 + param1;
         }
         if(_loc2_.isOccupied())
         {
            return (_loc2_.getGridIcon().absIconData as PropBaseData).index;
         }
         return -2;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:AbsIconMove = null;
         var _loc4_:PropBaseData = null;
         trace("accept");
         if(!(param1.parentMoveAccept is IMIMoveAcceptItem))
         {
            return;
         }
         if(param1.parentMoveAccept is FashionBag)
         {
            _loc5_ = getIndexByGridId(param1.orgIndex);
            _loc2_ = getIndexByGridId(param1.toIndex);
            if(_loc5_ < 0 || _loc2_ < 0 || _loc5_ == _loc2_)
            {
               return;
            }
            FashionDataControl.getInstance().changeStation(5,5,_loc5_,_loc2_);
         }
         else if(param1.parentMoveAccept is FashionShow)
         {
            _loc3_ = param1 as AbsIconMove;
            _loc4_ = _loc3_.absIconData as PropBaseData;
            if(_loc3_)
            {
               if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
               {
                  HintTextControl.getInstance().showMsgById(805);
               }
               else
               {
                  Send.takeoffFit(_loc4_.ItemKind2,0);
               }
            }
         }
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
         trace("doubleAccept");
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
         trace("pickup");
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
         trace("pickupfinish");
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         trace("throwAway");
      }
      
      public function get enabled() : Boolean
      {
         return m_enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_enabled = param1;
      }
   }
}

