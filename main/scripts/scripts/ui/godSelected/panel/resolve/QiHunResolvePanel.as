package ui.godSelected.panel.resolve
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataWeaponGhostControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import net.protocol.godSelected.Send;
   import ui.commonComponent.CommonWindow;
   import ui.godSelected.GodSelectedControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_page;
   import uiComponent.tip.F_itemTip;
   import utils.DataUtils;
   import wx.events.ItemClickEvent;
   
   public class QiHunResolvePanel extends CommonWindow implements ITween
   {
      
      private const ITEM_NUM:int = 36;
      
      private const TAB_NAMES:Array = [0,"All",2,3];
      
      private var m_tip:F_itemTip;
      
      private var m_txtOwn:TextField;
      
      private var m_txtCost:TextField;
      
      private var m_btnResolve:SimpleButton;
      
      private var m_mcBatch:MovieClip;
      
      private var m_txtBatchCount:TextField;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_gridCost:F_absGrid;
      
      private var m_specIdList:Array = [];
      
      private var m_displayData:Array;
      
      private var m_nowDisplayData:Array;
      
      private var m_itemList:Vector.<QiHunResolveBagItem>;
      
      private var m_page:F_page;
      
      private var m_tabBar:F_tabBar;
      
      private var m_icon:F_absGrid;
      
      public function QiHunResolvePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:QiHunResolveBagItem = null;
         super.abs_initChildrenName();
         m_mainView.x = 100;
         m_mainView.y = 20;
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 250;
         m_tip.tipContent = "<font color=\'#00FF00\'>1</font>.分解后可返还一定数量灵石\n<font color=\'#00FF00\'>2</font>.分解后器魂将会消失\n<font color=\'#00FF00\'>3</font>.可分解蓝色，绿色品质器魂";
         m_txtOwn = m_mainView["fla_txtOwnCount"];
         m_txtOwn.text = "0";
         m_txtCost = m_mainView["fla_txtGetCount"];
         m_txtCost.text = "0";
         m_btnResolve = m_mainView["fla_btnResolve"];
         m_btnResolve.addEventListener("click",onResolve);
         m_mcBatch = m_mainView["fla_mcBatch"];
         m_txtBatchCount = m_mcBatch["fla_txtBatchCount"];
         m_mcBatch.visible = false;
         m_gridCost = new F_absGrid(0,m_mainView["fla_gridCost"] as MovieClip);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 2;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_tabBar = new F_tabBar();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            m_tabBar.pushSimpleBtn(m_mainView["fla_mcBag"]["fla_btnItem" + _loc2_] as SimpleButton);
            _loc2_++;
         }
         m_tabBar.selectIndex = 1;
         m_tabBar.addEventListener("itemClick",onSwitchTab);
         m_itemList = new Vector.<QiHunResolveBagItem>();
         _loc3_ = 1;
         while(_loc3_ <= 36)
         {
            _loc5_ = new QiHunResolveBagItem(m_mainView["fla_mcBag"]["fla_mcGrid" + _loc3_] as MovieClip);
            _loc5_.grid.addEventListener("click",onItemGridClick);
            m_itemList.push(_loc5_);
            _loc3_++;
         }
         var _loc4_:PropBaseData = GameData.g_propList.getProp(100000);
         m_icon = new F_absGrid(0,m_mainView["fla_mcIcon"]);
         m_icon.addOrUpdateIcon(_loc4_);
         m_page = new F_page(m_mainView["fla_mcBag"]["fla_mcPage"] as MovieClip);
         m_page.rollAround = true;
         m_page.addEventListener("change",onPageChange);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         m_specIdList = [];
         var _loc2_:Array = m_checkboxGroup.getSelectedArr();
         if(_loc2_.indexOf(1) != -1)
         {
            appendBatchIndexByTab(2);
         }
         if(_loc2_.indexOf(2) != -1)
         {
            appendBatchIndexByTab(3);
         }
         refreshPage();
         refreshBatchState();
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         refreshPage();
      }
      
      private function onPageChange(param1:Event) : void
      {
         refreshItem();
      }
      
      private function onItemGridClick(param1:MouseEvent) : void
      {
         for each(var _loc2_:QiHunResolveBagItem in m_itemList)
         {
            if(_loc2_.grid == param1.currentTarget)
            {
               toggleSelectedItem(_loc2_.data);
               break;
            }
         }
         refreshItem();
         refreshBatchState();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         refreshAll();
      }
      
      private function refreshItem() : void
      {
         var _loc3_:int = 0;
         var _loc4_:QiHunResolveBagItem = null;
         var _loc2_:int = 0;
         var _loc1_:WeaponGhostData = null;
         _loc3_ = 0;
         while(_loc3_ < 36)
         {
            _loc4_ = m_itemList[_loc3_];
            _loc2_ = (m_page.currentPage - 1) * 36 + _loc3_;
            _loc1_ = m_nowDisplayData ? m_nowDisplayData[_loc2_] : null;
            _loc4_.updateItemData(_loc1_,isBatchSelected(_loc1_));
            _loc3_++;
         }
      }
      
      private function refreshPage() : void
      {
         m_nowDisplayData = m_displayData ? m_displayData[TAB_NAMES[m_tabBar.selectIndex]] : null;
         if(m_nowDisplayData)
         {
            m_page.maxPage = (m_nowDisplayData.length + 36 - 1) / 36;
            refreshItem();
         }
      }
      
      public function refreshAll() : void
      {
         m_tabBar.setSelectIndexWithoutDispatchEvent(m_tabBar.selectIndex);
         initDisplayData();
         refreshPage();
         m_txtOwn.text = GodSelectedControl.getInstance().m_stone1;
         refreshBatchState();
      }
      
      private function initDisplayData() : void
      {
         var _loc3_:int = 0;
         m_displayData = [];
         _loc3_ = 1;
         while(_loc3_ < TAB_NAMES.length)
         {
            m_displayData[TAB_NAMES[_loc3_]] = [];
            _loc3_++;
         }
         var _loc2_:Dictionary = DataWeaponGhostControl.getInstance().dic;
         for each(var _loc1_:WeaponGhostData in _loc2_)
         {
            if(_loc1_.quality <= 3)
            {
               m_displayData[TAB_NAMES[1]].push(_loc1_);
               if(m_displayData[_loc1_.quality])
               {
                  m_displayData[_loc1_.quality].push(_loc1_);
               }
            }
         }
         _loc3_ = 1;
         while(_loc3_ < TAB_NAMES.length)
         {
            m_displayData[TAB_NAMES[_loc3_]].sort(sortWeaponGhostData);
            _loc3_++;
         }
      }
      
      private function sortWeaponGhostData(param1:WeaponGhostData, param2:WeaponGhostData) : Number
      {
         if(param1 == null && param2 == null)
         {
            return 0;
         }
         if(param1 == null)
         {
            return 1;
         }
         if(param2 == null)
         {
            return -1;
         }
         if(param1.quality != param2.quality)
         {
            return param2.quality - param1.quality;
         }
         if(param1.id != param2.id)
         {
            return param1.id - param2.id;
         }
         return param1.index - param2.index;
      }
      
      private function appendBatchIndexByTab(param1:int) : void
      {
         var _loc2_:Array = m_displayData ? m_displayData[TAB_NAMES[param1]] : null;
         if(!_loc2_)
         {
            return;
         }
         for each(var _loc3_:WeaponGhostData in _loc2_)
         {
            if(_loc3_ && m_specIdList.indexOf(_loc3_.index) == -1)
            {
               m_specIdList.push(_loc3_.index);
            }
         }
      }
      
      private function isBatchSelected(param1:WeaponGhostData) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         return m_specIdList.indexOf(param1.index) != -1;
      }
      
      private function canAddToBatchByCheckBox(param1:WeaponGhostData) : Boolean
      {
         var _loc2_:Array = m_checkboxGroup.getSelectedArr();
         if(_loc2_.length == 0)
         {
            return true;
         }
         if(param1.quality == 2 && _loc2_.indexOf(1) != -1)
         {
            return true;
         }
         if(param1.quality == 3 && _loc2_.indexOf(2) != -1)
         {
            return true;
         }
         return false;
      }
      
      private function toggleSelectedItem(param1:WeaponGhostData) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.quality > 3)
         {
            PromptControl.getInstance().autoDestroyText("当前品质器魂不可分解");
            return;
         }
         var _loc2_:int = m_specIdList.indexOf(param1.index);
         if(_loc2_ != -1)
         {
            m_specIdList.splice(_loc2_,1);
         }
         else
         {
            if(!canAddToBatchByCheckBox(param1))
            {
               return;
            }
            m_specIdList.push(param1.index);
         }
      }
      
      private function getResolveExpByData(param1:WeaponGhostData) : int
      {
         var _loc4_:Object = null;
         var _loc2_:Array = null;
         var _loc3_:Array = GodSelectedControl.getInstance().g_expArr;
         if(!param1 || !_loc3_)
         {
            return 0;
         }
         for each(_loc4_ in _loc3_)
         {
            if(int(_loc4_["LV"]) == param1.level)
            {
               _loc2_ = DataUtils.ToNumberArray(_loc4_["Decompose"]);
               if(_loc2_ && _loc2_.length >= param1.quality)
               {
                  return int(_loc2_[param1.quality - 1]);
               }
               return 0;
            }
         }
         return 0;
      }
      
      private function refreshResolveCost() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WeaponGhostData = null;
         var _loc3_:int = 0;
         for each(_loc2_ in m_specIdList)
         {
            _loc1_ = DataWeaponGhostControl.getInstance().getProp(_loc2_);
            _loc3_ += getResolveExpByData(_loc1_);
         }
         m_txtCost.text = String(_loc3_);
      }
      
      private function refreshBatchState() : void
      {
         var _loc1_:WeaponGhostData = null;
         var _loc3_:WeaponGhostData = null;
         var _loc2_:Boolean = m_checkboxGroup.getSelectedArr().length > 0;
         m_mcBatch.visible = _loc2_ || m_specIdList.length > 1;
         m_gridCost.visible = _loc2_ ? false : m_specIdList.length <= 1;
         m_gridCost.addOrUpdateIcon(null);
         if(m_txtBatchCount)
         {
            m_txtBatchCount.text = "共批量选取" + m_specIdList.length + "个器魂";
         }
         if(m_txtBatchCount)
         {
            m_txtBatchCount.text = _loc2_ ? "共批量选取" + m_specIdList.length + "个器魂" : "共勾选" + m_specIdList.length + "个器魂";
         }
         if(!_loc2_ && m_specIdList.length == 1)
         {
            _loc1_ = DataWeaponGhostControl.getInstance().getProp(m_specIdList[0]);
            if(_loc1_)
            {
               _loc3_ = GameData.g_weaponGhostList.getProp(_loc1_.id);
               if(_loc3_)
               {
                  _loc3_.soulId = 0;
                  _loc3_.level = 1;
                  _loc3_.index = _loc1_.index;
                  m_gridCost.addOrUpdateIcon(_loc3_,6,true);
               }
            }
         }
         refreshResolveCost();
      }
      
      private function onResolve(param1:MouseEvent) : void
      {
         if(m_specIdList.length == 0)
         {
            PromptControl.getInstance().autoDestroyText("请先选择要分解的器魂");
            return;
         }
         Send.requestWeaponGhostDiscard(m_specIdList.concat());
      }
      
      private function onUpdateBag(param1:LocalEvent = null) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_:int in m_specIdList)
         {
            if(DataWeaponGhostControl.getInstance().getProp(_loc2_))
            {
               _loc3_.push(_loc2_);
            }
         }
         m_specIdList = _loc3_;
         refreshAll();
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunResolveBagItem in m_itemList)
         {
            _loc2_.grid.render(param1);
         }
         if(m_gridCost && m_gridCost.visible)
         {
            m_gridCost.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeaponGhostSearch";
         mainViewClass = "SJ_WeaponGhost_Search_Resolve";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
         Global.g_LocalEvents.addEventListener("WeaponGhostBagChange",onUpdateBag);
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
         Global.g_LocalEvents.removeEventListener("WeaponGhostBagChange",onUpdateBag);
      }
      
      override public function hide() : void
      {
         m_specIdList = [];
         if(m_checkboxGroup)
         {
            m_checkboxGroup.cleanSelected();
         }
         refreshBatchState();
         refreshItem();
         TweenControl.getInstance().removeTween(this);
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
         TweenControl.getInstance().removeTween(this);
         TweenControl.getInstance().addTween(this);
         update();
      }
   }
}

