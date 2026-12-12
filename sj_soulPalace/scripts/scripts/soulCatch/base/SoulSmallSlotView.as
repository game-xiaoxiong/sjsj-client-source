package soulCatch.base
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataSoulPalace;
   import data.CatchSoulData;
   import data.GameData;
   import data.soul.CatchData;
   import data.soul.SoulSlotXmlData;
   import event.SoulPalaceEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import soulCatch.CatchControl;
   import soulCatch.CatchDataModel;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGridSoul;
   import uiComponent.movieClip.F_page;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class SoulSmallSlotView extends F_displayPlugin
   {
      
      public static var selectSlotId:int = 1;
      
      public static var curItemId:int = 10080;
      
      private static var MaxRows:int = 4;
      
      private static var MaxColumns:int = 8;
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_frame:MovieClip;
      
      private var m_slotList:Vector.<F_absGridSoul>;
      
      private var m_soulPropList:Vector.<CatchData>;
      
      private var m_curSlot:F_absGridSoul;
      
      private var m_select:Boolean;
      
      private var m_currPoint:int;
      
      private var m_evaluate:Array;
      
      private var m_keyEnable:Boolean;
      
      private var m_openTimeTxt:F_label;
      
      private var m_show:int = 3;
      
      private var max_stage:int = 3;
      
      private var m_soulPropPage:Array;
      
      private var m_curPage:int = 1;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcPage:F_page;
      
      private var showZhangBao:Boolean;
      
      public function SoulSmallSlotView(param1:MovieClip)
      {
         super(param1);
         this.m_frame = param1;
         this.initUI();
         this.initSoulData();
         Global.g_Stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.m_currPoint = 0;
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.SoulSmallSlotUpdate,this.updateGrids);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.DisableKeys,this.disableKeys);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.EnableKeys,this.enableKeys);
         this.m_keyEnable = true;
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.SoulSmallSlotChange,this.updateModule);
      }
      
      public function updateModule(param1:Event) : void
      {
         var _loc2_:CatchData = this.getCurSlotData();
         if(!_loc2_)
         {
            return;
         }
      }
      
      public function disableKeys(param1:Event) : void
      {
         this.m_keyEnable = false;
      }
      
      public function enableKeys(param1:Event) : void
      {
         this.m_keyEnable = true;
      }
      
      public function getCurSlotData() : CatchData
      {
         var _loc1_:int = int(this.m_soulPropPage[this.m_curPage].length);
         var _loc2_:int = selectSlotId + (this.m_mcPage.currentPage - 1) * 32 - 1;
         if(_loc2_ < _loc1_)
         {
            return this.m_soulPropPage[this.m_curPage][_loc2_];
         }
         return null;
      }
      
      private function initSoulData() : void
      {
         var _loc3_:CatchData = null;
         this.m_soulPropList = CatchDataModel.getInstance().getList();
         this.m_soulPropPage = [];
         var _loc1_:* = 0;
         while(_loc1_ < this.m_soulPropList.length)
         {
            if(this.m_soulPropList[_loc1_].itemId == 10195 || this.m_soulPropList[_loc1_].itemId == 10196 || this.m_soulPropList[_loc1_].itemId == 10197)
            {
               this.m_soulPropList.splice(_loc1_,1);
               _loc1_--;
            }
            _loc1_++;
         }
         var _loc2_:int = 1;
         while(_loc2_ <= this.max_stage)
         {
            this.m_soulPropPage[_loc2_] = new Vector.<CatchData>();
            _loc2_++;
         }
         for each(_loc3_ in this.m_soulPropList)
         {
            if(!this.m_soulPropPage[_loc3_.soulStage])
            {
               this.m_soulPropPage[_loc3_.soulStage] = new Vector.<CatchData>();
            }
            this.m_soulPropPage[_loc3_.soulStage].push(_loc3_);
         }
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGridSoul = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc7_:SimpleButton = null;
         _loc4_ = -1;
         var _loc5_:String = "fla_mc_soulSlot_";
         this.m_slotList = new Vector.<F_absGridSoul>();
         _loc1_ = 0;
         while(_loc1_ < 32)
         {
            _loc6_ = _loc5_ + _loc1_;
            _loc2_ = new F_absGridSoul(this.m_frame[_loc6_]);
            _loc2_.setSlotId(_loc1_ + 1);
            if(_loc1_ == 8 || _loc1_ == 16 || _loc1_ == 24)
            {
               _loc4_ = 0;
               _loc3_ += 1;
            }
            else
            {
               _loc4_ += 1;
            }
            _loc2_.addEventListener(MouseEvent.CLICK,this.onSlotClickHandler);
            this.m_slotList.push(_loc2_);
            _loc1_++;
         }
         this.m_openTimeTxt = new F_label(this.m_frame["fla_openTimeTxt"]);
         this.m_show = CatchSoulData.getInstance().m_max_stage;
         this.max_stage = CatchSoulData.getInstance().m_max_stage;
         this.m_openTimeTxt.text = "活动时间：" + CatchSoulData.getInstance().m_timeDes;
         this.m_openTimeTxt.visible = this.m_show == 4;
         this.m_mcPage = new F_page(this.m_frame["fla_mcPage"] as MovieClip);
         this.m_mcPage.addEventListener(Event.CHANGE,this.onPageChange);
         this.m_tabBar = new F_tabBar();
         this.max_stage = 1;
         while(true)
         {
            _loc7_ = this.m_frame["fla_btnPage" + this.max_stage];
            if(!_loc7_)
            {
               break;
            }
            this.m_tabBar.pushSimpleBtn(_loc7_);
            _loc7_.visible = this.max_stage <= this.m_show;
            ++this.max_stage;
         }
         --this.max_stage;
         this.m_tabBar.selectIndex = this.m_curPage;
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshList();
         this.onSlotClickHandler();
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         this.m_curPage = param1.index;
         this.m_mcPage.maxPage = (this.m_soulPropPage[this.m_curPage].length + 31) / 32;
         this.refreshList();
         this.onSlotClickHandler();
      }
      
      private function onSlotClickHandler(param1:MouseEvent = null) : void
      {
         var _loc2_:F_absGridSoul = null;
         if(param1)
         {
            _loc2_ = param1.currentTarget as F_absGridSoul;
         }
         else
         {
            _loc2_ = this.m_slotList[0] as F_absGridSoul;
         }
         if(this.m_curSlot)
         {
            this.m_curSlot.selected = false;
         }
         this.m_curSlot = _loc2_;
         this.m_curSlot.selected = true;
         selectSlotId = this.m_curSlot.m_slotId;
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.SoulSmallSlotChange));
         this.m_currPoint = this.m_curSlot.m_slotId - 1;
      }
      
      public function openInit() : void
      {
         this.m_tabBar.addEventListener(ItemClickEvent.ITEM_CLICK,this.onSwitchTab);
         this.refreshList();
      }
      
      private function refreshList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGridSoul = null;
         var _loc3_:CatchData = null;
         var _loc5_:int = 0;
         var _loc6_:SoulSlotXmlData = null;
         this.m_openTimeTxt.visible = this.m_curPage == 4;
         var _loc4_:Boolean = true;
         _loc1_ = 0;
         while(_loc1_ < 32)
         {
            _loc2_ = this.m_slotList[_loc1_];
            _loc5_ = _loc1_ + (this.m_mcPage.currentPage - 1) * 32;
            if(this.m_soulPropPage[this.m_curPage].length > _loc5_)
            {
               _loc3_ = this.m_soulPropPage[this.m_curPage][_loc5_];
               if(_loc3_.evaluation > 0 && _loc3_.token < 100)
               {
                  _loc2_.enabled = true;
                  if(_loc3_.itemId == 10010)
                  {
                     _loc2_.enabled = false;
                  }
               }
               else
               {
                  _loc2_.enabled = false;
               }
               _loc2_.update(_loc3_);
               _loc6_ = GameData.g_soulKeyBox.getValue(_loc3_.itemId);
               if(_loc6_)
               {
                  _loc2_.showTravelerHint(_loc6_.iWalkerOpen == 1);
               }
            }
            else
            {
               _loc2_.enabled = false;
               _loc2_.clear();
            }
            _loc1_++;
         }
      }
      
      public function updateGrids(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc5_:F_absGridSoul = null;
         var _loc6_:CatchData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         this.m_soulPropList = CatchDataModel.getInstance().getList();
         var _loc3_:int = 0;
         while(_loc3_ < this.m_soulPropList.length)
         {
            if(this.m_soulPropList[_loc3_].itemId == 10197)
            {
               this.m_soulPropList.splice(_loc3_,1);
            }
            _loc3_++;
         }
         if(!this.showZhangBao)
         {
            this.showZhangBao = true;
            _loc5_ = this.m_slotList[0];
            _loc5_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         var _loc4_:int = int(DataSoulPalace.getInstance().SoulId);
         if(DataSoulPalace.getInstance().isChangedSoulId)
         {
            _loc7_ = 1;
            while(_loc7_ <= this.max_stage)
            {
               _loc8_ = int(this.m_soulPropPage[_loc7_].length);
               _loc2_ = 0;
               while(_loc2_ < _loc8_)
               {
                  _loc6_ = this.m_soulPropPage[_loc7_][_loc2_];
                  if(_loc6_.itemId == _loc4_)
                  {
                     this.m_curPage = _loc6_.soulStage;
                     this.m_tabBar.setSelectIndexWithoutDispatchEvent(this.m_curPage);
                     break;
                  }
                  _loc2_++;
               }
               _loc7_++;
            }
         }
         this.m_mcPage.maxPage = (this.m_soulPropPage[this.m_curPage].length + 31) / 32;
         this.refreshList();
         if(DataSoulPalace.getInstance().isChangedSoulId)
         {
            DataSoulPalace.getInstance().isChangedSoulId = false;
            _loc8_ = int(this.m_soulPropPage[this.m_curPage].length);
            _loc2_ = 0;
            while(_loc2_ < _loc8_)
            {
               _loc5_ = this.m_slotList[_loc2_ % 32];
               _loc6_ = this.m_soulPropPage[this.m_curPage][_loc2_];
               if(!_loc6_)
               {
                  break;
               }
               if(_loc4_ == _loc6_.itemId)
               {
                  this.m_mcPage.changePage(_loc2_ / 32 + 1);
                  _loc5_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(this.m_keyEnable == false)
         {
            return;
         }
         if(staticCFG.guideStopKey == true)
         {
            return;
         }
         var _loc2_:int = int(param1.keyCode);
         switch(_loc2_)
         {
            case GameSetMemoryData.s_down_keyCode:
               this.m_currPoint += 8;
               if(this.m_currPoint >= 32)
               {
                  this.m_currPoint -= 32;
               }
               break;
            case GameSetMemoryData.s_up_keyCode:
               this.m_currPoint -= 8;
               if(this.m_currPoint < 0)
               {
                  this.m_currPoint += 32;
               }
               break;
            case GameSetMemoryData.s_left_keyCode:
               --this.m_currPoint;
               if(this.m_currPoint < 0)
               {
                  this.m_currPoint += 32;
                  if(this.m_mcPage.currentPage > 1)
                  {
                     this.m_mcPage.changePage(this.m_mcPage.currentPage - 1);
                  }
               }
               break;
            case GameSetMemoryData.s_right_keyCode:
               this.m_currPoint += 1;
               if(this.m_currPoint >= 32)
               {
                  this.m_currPoint -= 32;
                  if(this.m_mcPage.currentPage < this.m_mcPage.maxPage)
                  {
                     this.m_mcPage.changePage(this.m_mcPage.currentPage + 1);
                  }
               }
               break;
            default:
               return;
         }
         if(this.m_curSlot)
         {
            this.m_curSlot.selected = false;
         }
         this.m_curSlot = this.m_slotList[this.m_currPoint];
         this.m_curSlot.selected = true;
         selectSlotId = this.m_curSlot.m_slotId;
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.SoulSmallSlotChange));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_Stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         CatchControl.getInstance().removeEventListener(SoulPalaceEvent.SoulSmallSlotUpdate,this.updateGrids);
         this.m_tabBar.removeEventListener(ItemClickEvent.ITEM_CLICK,this.onSwitchTab);
      }
   }
}

