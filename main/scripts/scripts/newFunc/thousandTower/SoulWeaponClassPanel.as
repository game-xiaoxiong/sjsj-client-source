package newFunc.thousandTower
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import wx.events.ItemClickEvent;
   
   public class SoulWeaponClassPanel extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 60;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_tabBar:F_tabBar;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_nation:int = 1;
      
      private var m_weaponType:int;
      
      private var m_soulList:Array;
      
      private var m_dataList:Array;
      
      public function SoulWeaponClassPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 215;
         this.m_mainView.y = -90;
         this.m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < this.m_pageSize)
         {
            _loc3_ = new F_absGrid(_loc1_,m_mainView["fla_mcGrid" + _loc1_]);
            this.m_gridVec.push(_loc3_);
            _loc3_.buttonMode = true;
            _loc3_.addEventListener("click",onGridClick);
            _loc1_++;
         }
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnNation0"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnNation3"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnNation1"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnNation2"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnNation4"] as SimpleButton);
         m_tabBar.selectIndex = 1;
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
      }
      
      protected function onGridClick(param1:MouseEvent) : void
      {
         if((param1.currentTarget as F_absGrid).Icon == null)
         {
            return;
         }
         var _loc2_:PropBaseData = this.m_dataList[(param1.currentTarget as F_absGrid).gridID + (this.m_curPage - 1) * this.m_pageSize];
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.stagePayOver || Boolean(_loc2_.veteranOver))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂已过期");
            return;
         }
         if(_loc2_.lockState == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂已被嵌入到禁武魂身上");
            return;
         }
         if(_loc2_.lockState3 == 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂被在搜寻中");
            return;
         }
         SoulControl.getInstance().equipSoulBall(_loc2_,ThousandTowerControl.getInstance().clickSlotId);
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
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_weaponType != _loc2_)
         {
            this.m_weaponType = _loc2_;
         }
         else
         {
            m_checkboxGroup.cleanSelected();
            this.m_weaponType = 0;
         }
         this.update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.switchTab(param1.index);
      }
      
      public function switchTab(param1:int) : void
      {
         m_tabBar.setSelectIndexWithoutDispatchEvent(param1);
         if(this.m_nation != param1)
         {
            this.m_nation = param1;
            this.update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ThousandTower";
         mainViewClass = "FlaClassSoulType";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_soulList = null;
         this.m_checkboxGroup.cleanSelected();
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
      
      private function initSoulList() : void
      {
         var _loc2_:PropBaseData = null;
         m_soulList = [];
         var _loc3_:Dictionary = DataBackpackControl.getInstance().dic;
         for each(var _loc1_:String in _loc3_)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc1_);
            if(_loc2_)
            {
               if(_loc2_.ItemKind1 == 1 && _loc2_.ItemKind2 == 16)
               {
                  m_soulList.push(_loc2_);
               }
            }
         }
      }
      
      public function updateSoulList() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:SoulSlotXmlData = null;
         var _loc3_:int = 0;
         this.m_dataList = [];
         _loc3_ = 0;
         while(_loc3_ < this.m_soulList.length)
         {
            _loc2_ = this.m_soulList[_loc3_];
            _loc1_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc2_.itemId);
            if((this.m_nation == 1 || _loc1_.country == this.m_nation - 1) && (this.m_weaponType == 0 || this.m_weaponType == _loc1_.weaponType))
            {
               this.m_dataList.push(_loc2_);
            }
            _loc3_++;
         }
         this.m_dataList.sort(compare);
      }
      
      private function compare(param1:PropBaseData, param2:PropBaseData) : int
      {
         if(param1.quality == param2.quality)
         {
            return param1.itemId - param2.itemId;
         }
         return param2.quality - param1.quality;
      }
      
      private function refreshView() : void
      {
         var _loc4_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = this.m_gridVec[_loc3_];
            _loc1_ = this.m_dataList[_loc3_ + _loc2_];
            _loc4_.addOrUpdateIcon(_loc1_);
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         if(!this.m_soulList)
         {
            this.initSoulList();
         }
         this.updateSoulList();
         var _loc1_:int = int(m_dataList.length);
         this.m_maxPage = 0;
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
         }
         if(this.m_curPage == 0)
         {
            this.m_curPage = 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         else if(this.m_curPage > this.m_maxPage)
         {
            this.m_curPage = 1;
         }
         this.refreshPage();
      }
   }
}

