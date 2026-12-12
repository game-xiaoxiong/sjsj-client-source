package newFunc.mentalMethod
{
   import cfg.Global;
   import data.GameData;
   import data.mentalMethod.MentalMethodData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.backpack.BackpackControl;
   import ui.commonComponent.CommonMouseZoom;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_GridPack;
   import utils.DateManage;
   
   public class MentalMethodBagPanel
   {
      
      private var m_gridVec:Vector.<F_GridPack>;
      
      private var m_tabBtnVec:Vector.<F_button>;
      
      private var m_tabGroup:F_tabBar;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_splitButton:F_button;
      
      private var m_txtPageNum:TextField;
      
      private var m_mainView:MovieClip;
      
      private var m_mentalMethodList:Array = [];
      
      private var m_batchList:Array = [];
      
      private var m_lastClickTime:Number = 0;
      
      private var m_lastClickGridID:int = 0;
      
      private var m_mcCut:MovieClip;
      
      private var m_mouseZoom:CommonMouseZoom;
      
      private var isShowCut:Boolean = false;
      
      private var m_curPage:int = 1;
      
      private var m_curLevel:int = 0;
      
      private var m_lastClickGridItemId:int;
      
      public function MentalMethodBagPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         initGrids();
         initTabBar();
         m_btnPrePage = m_mainView["fla_btnPrePage"];
         m_btnNextPage = m_mainView["fla_btnNextPage"];
         m_btnGet = m_mainView["fla_btnGet"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnGet.addEventListener("click",onGetClick);
         m_txtPageNum = m_mainView["fla_textPageNum"];
         m_splitButton = new F_button(m_mainView["fla_btnSplit"]);
         m_splitButton.visible = true;
         this.m_splitButton.addEventListener("click",this.onButtonClickHandler);
         m_mcCut = Global.g_ResourcesManager.getResForDisObj("SJ_MentalMethod_SplitIcon") as MovieClip;
         m_mouseZoom = new CommonMouseZoom(m_mainView,m_mcCut,false);
         m_mouseZoom.showCursor(false);
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         BackpackControl.getInstance().showAlert(6610000,true);
         if(MentslMethodGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
         this.closeShowCut();
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         isShowCut = true;
         m_mouseZoom.showCursor(isShowCut);
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         updateBy_Level_Page(m_curLevel,m_curPage - 1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         updateBy_Level_Page(m_curLevel,m_curPage + 1);
      }
      
      public function isShowBtnResolve(param1:Boolean) : void
      {
         m_splitButton.visible = param1;
      }
      
      public function closeShowCut() : void
      {
         isShowCut = false;
         m_mouseZoom.showCursor(isShowCut);
      }
      
      public function refreshData() : void
      {
         this.updateBy_Level_Page(this.m_curLevel,this.m_curPage);
      }
      
      public function updateBy_Level_Page(param1:int = 0, param2:int = 1) : void
      {
         var _loc3_:MentalMethodData = null;
         var _loc4_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc7_:PropBaseData = null;
         m_mentalMethodList = MentalMethodControl.getInstance().getShowMentalMethodList(param1);
         this.setPage(param2);
         var _loc5_:int;
         _loc6_ = _loc5_ = (param2 - 1) * 48;
         while(_loc6_ < _loc5_ + 48)
         {
            m_gridVec[_loc6_ - _loc5_].showGridLockEffect(false);
            m_gridVec[_loc6_ - _loc5_].funDoubleClcik = null;
            if(_loc6_ >= m_mentalMethodList.length)
            {
               m_gridVec[_loc6_ - _loc5_].removeIcon();
            }
            else if(m_mentalMethodList[_loc6_] as MentalMethodData)
            {
               _loc3_ = m_mentalMethodList[_loc6_];
               _loc7_ = GameData.g_propList.getProp(_loc3_.itemId);
               _loc7_.quality = _loc3_.quality;
               _loc7_.mentalMethodEntryList = _loc3_.entryList;
               _loc7_.specId = _loc3_.specId;
               m_gridVec[_loc6_ - _loc5_].addOrUpdateIcon(_loc7_);
               if(MentalMethodControl.getInstance().selectData)
               {
                  if(MentalMethodControl.getInstance().selectData.specId == _loc3_.specId)
                  {
                     m_gridVec[_loc6_ - _loc5_].showGridLockEffect(true);
                  }
               }
            }
            else
            {
               _loc4_ = m_mentalMethodList[_loc6_];
               m_gridVec[_loc6_ - _loc5_].addOrUpdateIcon(_loc4_);
            }
            _loc6_++;
         }
         this.closeShowCut();
      }
      
      private function onGridDoubleClicked(param1:PropBaseData) : void
      {
         trace("当前双击选中格子物品id ====>" + param1.itemId);
         if(!isShowCut)
         {
            if(param1.itemId >= 6610001 && param1.itemId <= 6610002)
            {
               MentalMethodControl.getInstance().openComposePanel(param1);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText(param1.name + "不可进行合成");
            }
         }
         m_lastClickGridItemId = param1.itemId;
      }
      
      private function onGridSplitClicked(param1:PropBaseData) : void
      {
         trace("当前单击选中格子物品id ====>" + param1.itemId);
         if(isShowCut)
         {
            if(param1.itemId >= 6610002 && param1.itemId <= 6610004)
            {
               MentalMethodControl.getInstance().openWenZhangSplitPanel(param1);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText(param1.name + "不可被分解,只有黄阶及其以上的纹章才可被分解");
               this.closeShowCut();
            }
         }
         m_lastClickGridItemId = param1.itemId;
      }
      
      private function setPage(param1:int) : void
      {
         var _loc2_:int = Math.ceil(m_mentalMethodList.length / 48);
         if(_loc2_ == 0)
         {
            _loc2_ = 1;
         }
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(param1 > _loc2_)
         {
            param1 = _loc2_;
         }
         m_curPage = param1;
         m_txtPageNum.text = param1 + "/" + _loc2_;
      }
      
      private function onGridClick(param1:Event) : void
      {
         var _loc2_:MentalMethodData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(MentslMethodGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
         var _loc5_:F_GridPack = param1.currentTarget as F_GridPack;
         if(_loc5_.getGridIcon())
         {
            _loc3_ = (m_curPage - 1) * 48 + _loc5_.gridID - 1;
            if(this.m_mentalMethodList[_loc3_] is MentalMethodData)
            {
               _loc2_ = this.m_mentalMethodList[_loc3_];
               if(_loc2_ is MentalMethodData)
               {
                  if(MentalMethodControl.getInstance().checkIsResolve() && _loc2_.quality == 5)
                  {
                  }
                  if(!_loc5_.gridLockEffectShow())
                  {
                     if(!MentalMethodControl.getInstance().isBatchResolve)
                     {
                        clearAllGridLock();
                        if(this.m_lastClickGridID > 0 && _loc2_.itemId >= 6601001 && _loc2_.itemId <= 6608004)
                        {
                           if(m_lastClickGridItemId >= 6601001 && m_lastClickGridItemId <= 6608004)
                           {
                              MentalMethodControl.getInstance().selectMentalMethodData(this.m_mentalMethodList[this.m_lastClickGridID - 1],false);
                           }
                        }
                     }
                     _loc5_.showGridLockEffect(true);
                     MentalMethodControl.getInstance().selectMentalMethodData(this.m_mentalMethodList[_loc3_]);
                  }
                  else
                  {
                     _loc5_.showGridLockEffect(false);
                     MentalMethodControl.getInstance().selectMentalMethodData(this.m_mentalMethodList[_loc3_],false);
                  }
               }
            }
            else
            {
               _loc4_ = int(DateManage.getInstance().getTime().time);
               if(_loc5_.gridID == this.m_lastClickGridID)
               {
                  if(_loc4_ - this.m_lastClickTime < 300)
                  {
                     onGridDoubleClicked(PropBaseData(_loc5_.getGridIcon().absIconData));
                  }
                  else
                  {
                     onGridSplitClicked(PropBaseData(_loc5_.getGridIcon().absIconData));
                  }
               }
               else
               {
                  onGridSplitClicked(PropBaseData(_loc5_.getGridIcon().absIconData));
               }
               this.m_lastClickTime = _loc4_;
            }
            this.m_lastClickGridID = _loc5_.gridID;
         }
      }
      
      public function seletcMentalMethod(param1:Array) : void
      {
         var _loc2_:MentalMethodData = null;
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         clearAllGridLock();
         m_mentalMethodList = param1;
         var _loc3_:int = 1;
         this.setPage(_loc3_);
         var _loc4_:int;
         _loc5_ = _loc4_ = (_loc3_ - 1) * 48;
         while(_loc5_ < _loc4_ + 48)
         {
            if(_loc5_ >= m_mentalMethodList.length)
            {
               m_gridVec[_loc5_ - _loc4_].removeIcon();
            }
            else
            {
               _loc2_ = m_mentalMethodList[_loc5_];
               _loc6_ = GameData.g_propList.getProp(_loc2_.itemId);
               _loc6_.quality = _loc2_.quality;
               _loc6_.mentalMethodEntryList = _loc2_.entryList;
               _loc6_.specId = _loc2_.specId;
               m_gridVec[_loc5_ - _loc4_].addOrUpdateIcon(_loc6_);
               m_gridVec[_loc5_ - _loc4_].addEventListener("click",onGridClick);
               m_gridVec[_loc5_ - _loc4_].showGridLockEffect(true);
            }
            _loc5_++;
         }
         m_tabGroup.selectIndex = 1;
      }
      
      private function clearAllGridLock() : void
      {
         var _loc2_:F_GridPack = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_gridVec.length)
         {
            _loc2_ = m_gridVec[_loc1_];
            _loc2_.showGridLockEffect(false);
            _loc1_++;
         }
      }
      
      private function initTabBar() : void
      {
         var _loc1_:int = 0;
         m_tabBtnVec = new Vector.<F_button>();
         m_tabGroup = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ <= 5)
         {
            m_tabBtnVec.push(new F_button(m_mainView["fla_btnTab" + _loc1_]));
            m_tabGroup.pushButton(m_tabBtnVec[_loc1_]);
            m_tabBtnVec[_loc1_].addEventListener("click",onTabBtnClick);
            _loc1_++;
         }
         m_tabGroup.selectIndex = 1;
      }
      
      private function onTabBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_tabBtnVec.indexOf(F_button(param1.currentTarget));
         m_curLevel = _loc2_;
         updateBy_Level_Page(m_curLevel,1);
         if(MentalMethodControl.getInstance().isBatchResolve)
         {
            MentalMethodControl.getInstance().updateResolveInfo();
         }
         this.closeShowCut();
      }
      
      public function setTabIndex(param1:int = 0) : void
      {
         m_curLevel = param1;
         m_tabGroup.selectIndex = param1 + 1;
      }
      
      private function initGrids() : void
      {
         var _loc3_:F_GridPack = null;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         m_gridVec = new Vector.<F_GridPack>();
         _loc2_ = 1;
         while(_loc2_ <= 48)
         {
            _loc1_ = "fla_mcGrid" + _loc2_.toString();
            _loc3_ = new F_GridPack(_loc2_,m_mainView[_loc1_]);
            _loc3_.buttonMode = true;
            m_gridVec.push(_loc3_);
            _loc3_.addEventListener("click",onGridClick);
            _loc2_++;
         }
      }
      
      protected function onMouseUpHandler(param1:MouseEvent) : void
      {
      }
   }
}

