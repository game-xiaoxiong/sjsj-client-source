package func.handBook.ui.soulLog
{
   import cfg.Global;
   import event.GameEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import func.handBook.SoulSectGuideControl;
   import net.protocol.handBook.Send;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class SoulSectInfoPanel extends CommonWindow
   {
      
      private var m_txtPageNum:TextField;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 12;
      
      private var m_soulVec:Vector.<SoulHeadItem>;
      
      private var m_gridVec:Vector.<SoulHeadGrid>;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_sectAttr:SectAttrList;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcSectItem1:MovieClip;
      
      private var m_mcSectItem2:MovieClip;
      
      private var m_bitmapSect1:Bitmap;
      
      private var m_bitmapSect2:Bitmap;
      
      private var m_mcSectInfo1:MovieClip;
      
      private var m_txtSectLvl1:F_label;
      
      private var m_mcSectInfo2:MovieClip;
      
      private var m_txtSectLvl2:F_label;
      
      private var m_bitmapSectTitle1:Bitmap;
      
      private var m_bitmapSectTitle2:Bitmap;
      
      private var m_mcSelectItem:MovieClip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_txtSectName1:F_label;
      
      private var m_txtSectName2:F_label;
      
      private var m_list:Array;
      
      private var m_nation:int = 1;
      
      public var soulId:int;
      
      private var m_enableIndex:int = 1;
      
      private var m_sectXmlList:Array = [];
      
      public function SoulSectInfoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 30;
         this.m_soulVec = new Vector.<SoulHeadItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(_loc1_ > 3)
            {
               this.m_soulVec.push(new SoulHeadItem(this.m_mainView["fla_mcSectItem2"]["fla_mcSoulHead" + _loc1_],_loc1_,1));
            }
            else
            {
               this.m_soulVec.push(new SoulHeadItem(this.m_mainView["fla_mcSectItem1"]["fla_mcSoulHead" + _loc1_],_loc1_,1));
            }
            _loc1_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         this.m_gridVec = new Vector.<SoulHeadGrid>();
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            this.m_gridVec.push(new SoulHeadGrid(_loc2_["fla_mcSoulItem" + _loc1_]));
            _loc1_++;
         }
         this.m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         m_tip.tipContent = HandBookModule.getInstance().getSoulSectTips();
         m_sectAttr = new SectAttrList(this.m_mainView["fla_mcSectAttr"]);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(_loc2_["fla_btnAll"] as SimpleButton);
         m_tabBar.pushSimpleBtn(_loc2_["fla_btnCountry3"] as SimpleButton);
         m_tabBar.pushSimpleBtn(_loc2_["fla_btnCountry1"] as SimpleButton);
         m_tabBar.pushSimpleBtn(_loc2_["fla_btnCountry2"] as SimpleButton);
         m_tabBar.pushSimpleBtn(_loc2_["fla_btnCountry4"] as SimpleButton);
         m_tabBar.selectIndex = 1;
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_mcSectItem1 = this.m_mainView["fla_mcSectItem1"];
         m_mcSectItem2 = this.m_mainView["fla_mcSectItem2"];
         m_mcSectInfo1 = m_mcSectItem1["fla_mcSectInfo"];
         m_txtSectLvl1 = new F_label(m_mcSectInfo1["fla_txtSectLvl"]);
         m_txtSectLvl1.text = "";
         m_bitmapSect1 = new Bitmap();
         m_bitmapSect1.x = -36;
         m_bitmapSect1.y = -60;
         m_mcSectInfo1.addChildAt(m_bitmapSect1,0);
         m_bitmapSectTitle1 = new Bitmap();
         m_bitmapSectTitle1.x = -14;
         m_bitmapSectTitle1.y = -30;
         m_mcSectInfo1.addChildAt(m_bitmapSectTitle1,1);
         m_mcSectInfo2 = m_mcSectItem2["fla_mcSectInfo"];
         m_txtSectLvl2 = new F_label(m_mcSectInfo2["fla_txtSectLvl"]);
         m_txtSectLvl2.text = "";
         m_bitmapSect2 = new Bitmap();
         m_bitmapSect2.x = -36;
         m_bitmapSect2.y = -60;
         m_mcSectInfo2.addChildAt(m_bitmapSect2,0);
         m_bitmapSectTitle2 = new Bitmap();
         m_bitmapSectTitle2.x = -14;
         m_bitmapSectTitle2.y = -30;
         m_mcSectInfo2.addChildAt(m_bitmapSectTitle2,1);
         m_mcSelectItem = this.m_mainView["fla_mcSelectSect"];
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcSelectItem["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_txtSectName1 = new F_label(m_mcSelectItem["fla_txtSectName1"]);
         m_txtSectName2 = new F_label(m_mcSelectItem["fla_txtSectName2"]);
         if(SoulSectGuideControl.isInGuide)
         {
            Global.g_LocalEvents.addEventListener("Orbment_Guide_End",onGuideEnd);
            m_mainView.addEventListener("click",onClickPanel);
         }
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.removeEventListener("click",onClickPanel);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         if(param1)
         {
            param1.stopPropagation();
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_enableIndex != _loc2_)
         {
            m_enableIndex = _loc2_;
            Send.sendActiveSoulSect(this.soulId,int(m_sectXmlList[m_enableIndex - 1]["Id"]));
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.switchTab(param1.index);
      }
      
      public function switchTab(param1:int) : void
      {
         m_tabBar.setSelectIndexWithoutDispatchEvent(param1);
         this.m_nation = param1;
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
         this.m_btnNextPage.filters = null;
         this.m_btnPrePage.filters = null;
         if(this.m_curPage == 1)
         {
            this.m_btnPrePage.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(this.m_curPage == this.m_maxPage)
         {
            this.m_btnNextPage.filters = ColorTool.FILTER_GREY_COLOR;
         }
         this.refreshView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HandBookPanel";
         mainViewClass = "Fla_SoulSectInfo_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_curPage = 1;
         if(SoulSectGuideControl.isInGuide)
         {
            onClickPanel(null);
         }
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
      
      private function refreshView() : void
      {
         var _loc3_:SoulHeadGrid = null;
         var _loc2_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc3_ = this.m_gridVec[_loc2_];
            _loc3_.resetData(m_list[_loc2_ + _loc1_]);
            _loc2_++;
         }
      }
      
      private function getSoulPage(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:* = 0;
         _loc3_ = 0;
         while(_loc3_ < this.m_list.length)
         {
            if(param1 == this.m_list[_loc3_])
            {
               _loc2_ = _loc3_;
               break;
            }
            _loc3_++;
         }
         return _loc2_ / this.m_pageSize + 1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         this.m_list = HandBookModule.getInstance().soulEnableSectList[this.m_nation - 1];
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
            if(this.soulId == 0)
            {
               this.soulId = this.m_list[0];
            }
            else
            {
               this.m_curPage = this.getSoulPage(this.soulId);
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 1;
            }
            if(this.m_curPage > this.m_maxPage)
            {
               this.m_curPage = this.m_maxPage;
            }
            this.setSoul(this.soulId);
            this.refreshPage();
         }
      }
      
      public function forceSelectSoul(param1:int) : void
      {
         this.soulId = param1;
         this.switchTab(1);
      }
      
      private function setSectInfo1(param1:int) : void
      {
         var _loc2_:String = "SJ_Soul_Sect_low_" + param1;
         var _loc3_:int = HandBookModule.getInstance().getSoulSectLevel(param1);
         if(_loc3_ == 4)
         {
            _loc2_ = "SJ_Soul_Sect_high_" + param1;
         }
         if(_loc3_ > 0)
         {
            m_bitmapSect1.filters = null;
            m_bitmapSectTitle1.filters = null;
            this.m_txtSectLvl1.text = "Lv." + _loc3_;
         }
         else
         {
            m_bitmapSect1.filters = ColorTool.FILTER_GREY_COLOR;
            m_bitmapSectTitle1.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_txtSectLvl1.text = "";
         }
         m_bitmapSect1.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc2_);
         m_bitmapSectTitle1.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Sect_Title_" + param1);
      }
      
      private function setSectInfo2(param1:int) : void
      {
         var _loc2_:String = "SJ_Soul_Sect_low_" + param1;
         var _loc3_:int = HandBookModule.getInstance().getSoulSectLevel(param1);
         if(_loc3_ == 4)
         {
            _loc2_ = "SJ_Soul_Sect_high_" + param1;
         }
         if(_loc3_ > 0)
         {
            m_bitmapSect2.filters = null;
            m_bitmapSectTitle2.filters = null;
            this.m_txtSectLvl2.text = "Lv." + _loc3_;
         }
         else
         {
            m_bitmapSect2.filters = ColorTool.FILTER_GREY_COLOR;
            m_bitmapSectTitle2.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_txtSectLvl2.text = "";
         }
         m_bitmapSect2.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc2_);
         m_bitmapSectTitle2.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Sect_Title_" + param1);
      }
      
      public function setSoul(param1:int) : void
      {
         var _loc3_:Object = null;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc7_:Boolean = false;
         var _loc9_:int = 0;
         _loc6_ = 0;
         this.soulId = param1;
         m_sectXmlList = HandBookModule.getInstance().getSoulSectXmlData(param1);
         var _loc8_:int = int(m_sectXmlList.length);
         this.m_mcSectItem2.visible = _loc8_ > 1;
         this.setSectInfo1(int(m_sectXmlList[0]["Id"]));
         if(_loc8_ > 1)
         {
            this.m_mcSectItem1.x = 66;
            this.setSectInfo2(int(m_sectXmlList[1]["Id"]));
         }
         else
         {
            this.m_mcSectItem1.x = 173;
         }
         var _loc11_:Array = [];
         var _loc4_:int = 0;
         var _loc12_:int = 0;
         var _loc5_:SoulSectData = HandBookModule.getInstance().getSoulSectData(this.soulId);
         if(_loc5_)
         {
            _loc4_ = _loc5_.sectId;
         }
         _loc11_.push(this.soulId);
         _loc6_ = 0;
         while(_loc6_ < _loc8_)
         {
            _loc3_ = m_sectXmlList[_loc6_];
            _loc2_ = StringUtil.extractStringToIntArray(_loc3_["SoulList"]);
            _loc7_ = false;
            _loc9_ = 0;
            while(_loc9_ < _loc2_.length)
            {
               if(int(_loc2_[_loc9_]) != this.soulId)
               {
                  _loc11_.push(int(_loc2_[_loc9_]));
               }
               if(HandBookModule.getInstance().getSoulSectData(int(_loc2_[_loc9_])))
               {
                  if(!_loc7_)
                  {
                     _loc12_++;
                     _loc7_ = true;
                  }
               }
               _loc9_++;
            }
            if(_loc4_ == int(_loc3_["Id"]))
            {
               m_enableIndex = _loc6_ + 1;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < this.m_soulVec.length)
         {
            if(_loc11_[_loc6_])
            {
               if(_loc6_ > 3)
               {
                  this.m_soulVec[_loc6_].resetData(_loc11_[_loc6_],m_sectXmlList[1]["Id"]);
               }
               else
               {
                  this.m_soulVec[_loc6_].resetData(_loc11_[_loc6_],m_sectXmlList[0]["Id"]);
               }
            }
            _loc6_++;
         }
         var _loc10_:Object = HandBookModule.getInstance().getSoulEnableSect(this.soulId);
         m_sectAttr.resetData(_loc10_);
         this.m_mcSelectItem.visible = _loc8_ > 1 && _loc12_ > 1;
         if(_loc8_ > 1)
         {
            this.m_txtSectName1.text = "启用" + m_sectXmlList[0]["Name"];
            this.m_txtSectName2.text = "启用" + m_sectXmlList[1]["Name"];
            this.m_checkboxGroup.selectItem(m_enableIndex);
         }
      }
   }
}

