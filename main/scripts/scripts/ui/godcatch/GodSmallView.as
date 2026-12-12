package ui.godcatch
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGridGod;
   import uiComponent.movieClip.F_page;
   import wx.events.ItemClickEvent;
   
   public class GodSmallView extends F_displayPlugin
   {
      
      public static var selectSlotId:int = 1;
      
      private static var MaxRows:int = 3;
      
      private static var MaxColumns:int = 8;
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_frame:MovieClip;
      
      private var m_slotList:Vector.<F_absGridGod>;
      
      private var m_soulPropList:Vector.<CatchGodData>;
      
      private var m_curSlot:F_absGridGod;
      
      private var m_select:Boolean;
      
      private var m_currPoint:int;
      
      private var m_evaluate:Array;
      
      private var m_keyEnable:Boolean;
      
      private var max_stage:int = 3;
      
      private var m_soulPropPage:Array;
      
      private var m_curPage:int = 1;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcPage:F_page;
      
      private var m_iAllGrid:int;
      
      public function GodSmallView(param1:MovieClip, param2:int = 1, param3:int = 1, param4:int = 8, param5:Boolean = true)
      {
         super(param1);
         MaxRows = param3;
         max_stage = param2;
         MaxColumns = param4;
         m_iAllGrid = MaxRows * MaxColumns;
         m_keyEnable = param5;
         m_frame = param1;
         initUI();
         initSoulData();
         m_currPoint = 0;
         if(m_keyEnable)
         {
            Global.g_Stage.addEventListener("keyDown",onKeyDown);
         }
      }
      
      private function getCurSlotData() : CatchGodData
      {
         var _loc2_:int = int(m_soulPropPage[m_curPage].length);
         var _loc1_:int = selectSlotId + (m_mcPage.currentPage - 1) * m_iAllGrid - 1;
         if(_loc1_ < _loc2_)
         {
            return m_soulPropPage[m_curPage][_loc1_];
         }
         return null;
      }
      
      private function initSoulData() : void
      {
         var _loc3_:int = 0;
         var _loc4_:CatchGodData = null;
         var _loc2_:SoulSlotXmlData = null;
         var _loc1_:int = 0;
         m_soulPropList = GodCatchControl.instance.getList();
         m_soulPropPage = [];
         _loc3_ = 1;
         while(_loc3_ <= max_stage)
         {
            m_soulPropPage[_loc3_] = new Vector.<CatchGodData>();
            _loc3_++;
         }
         if(m_keyEnable)
         {
            for each(_loc4_ in m_soulPropList)
            {
               if(_loc4_.IsOpen == 1)
               {
                  _loc2_ = GameData.g_soulKeyBox.getValue(_loc4_.itemId);
                  _loc1_ = int(_loc2_.country);
                  if(!m_soulPropPage[1])
                  {
                     m_soulPropPage[1] = new Vector.<CatchGodData>();
                  }
                  if(_loc1_ == 1)
                  {
                     _loc1_ = 2;
                  }
                  else if(_loc1_ == 2)
                  {
                     _loc1_ = 1;
                  }
                  if(!m_soulPropPage[_loc1_ + 1])
                  {
                     m_soulPropPage[_loc1_ + 1] = new Vector.<CatchGodData>();
                  }
                  m_soulPropPage[_loc1_ + 1].push(_loc4_);
                  m_soulPropPage[1].push(_loc4_);
               }
            }
         }
         else
         {
            for each(_loc4_ in m_soulPropList)
            {
               if(!m_soulPropPage[1])
               {
                  m_soulPropPage[1] = new Vector.<CatchGodData>();
               }
               if(_loc4_.isFree)
               {
                  m_soulPropPage[1].push(_loc4_);
               }
            }
         }
         for each(var _loc5_:Vector.<CatchGodData> in m_soulPropPage)
         {
            if(_loc5_)
            {
               _loc5_.sort(compareByItemId);
            }
         }
      }
      
      private function compareByItemId(param1:CatchGodData, param2:CatchGodData) : int
      {
         if(param1.itemId < param2.itemId)
         {
            return -1;
         }
         return 1;
      }
      
      private function rebuildSoulPageData() : void
      {
         initSoulData();
         if(!m_soulPropPage[m_curPage])
         {
            m_curPage = 1;
         }
      }
      
      private function refreshPageData(param1:Boolean = false) : void
      {
         rebuildSoulPageData();
         if(param1)
         {
            m_mcPage.changePageWithoutDispatchEvent(1);
         }
         m_mcPage.maxPage = (m_soulPropPage[m_curPage].length + m_iAllGrid - 1) / m_iAllGrid;
         refreshList();
      }
      
      private function initUI() : void
      {
         var _loc4_:int = 0;
         var _loc1_:F_absGridGod = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:SimpleButton = null;
         _loc6_ = -1;
         var _loc2_:String = "fla_mc_soulSlot_";
         m_slotList = new Vector.<F_absGridGod>();
         _loc4_ = 0;
         while(_loc4_ < m_iAllGrid)
         {
            _loc5_ = _loc2_ + _loc4_;
            _loc1_ = new F_absGridGod(m_frame[_loc5_]);
            _loc1_.setSlotId(_loc4_ + 1);
            if(_loc4_ == 8 || _loc4_ == 16 || _loc4_ == 24)
            {
               _loc6_ = 0;
               _loc7_ += 1;
            }
            else
            {
               _loc6_ += 1;
            }
            _loc1_.addEventListener("click",onSlotClickHandler);
            m_slotList.push(_loc1_);
            _loc4_++;
         }
         m_mcPage = new F_page(m_frame["fla_mcPage"] as MovieClip);
         m_mcPage.addEventListener("change",onPageChange);
         m_tabBar = new F_tabBar();
         max_stage = 1;
         while(true)
         {
            _loc3_ = m_frame["fla_btnPage" + max_stage];
            if(!_loc3_)
            {
               break;
            }
            m_tabBar.pushSimpleBtn(_loc3_);
            max_stage = max_stage + 1;
         }
         max_stage = max_stage - 1;
         m_tabBar.selectIndex = m_curPage;
      }
      
      private function onPageChange(param1:Event) : void
      {
         refreshPageData();
         onSlotClickHandler();
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         m_curPage = param1.index;
         refreshPageData(true);
         onSlotClickHandler();
      }
      
      private function onSlotClickHandler(param1:MouseEvent = null) : void
      {
         var _loc2_:F_absGridGod = null;
         if(param1)
         {
            _loc2_ = param1.currentTarget as F_absGridGod;
         }
         else
         {
            _loc2_ = m_slotList[0] as F_absGridGod;
         }
         if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
         m_curSlot = _loc2_;
         m_curSlot.selected = true;
         selectSlotId = m_curSlot.m_slotId;
         GodCatchControl.instance.isFreeSoulView = m_keyEnable;
         GodCatchControl.instance.getGodCatchPanel().dispatchEvent(new GodCatchEvent("GodWeaponChange",getCurSlotData()));
         m_currPoint = m_curSlot.m_slotId - 1;
      }
      
      public function openInit() : void
      {
         m_tabBar.addEventListener("itemClick",onSwitchTab);
         refreshPageData();
      }
      
      private function refreshList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_absGridGod = null;
         var _loc4_:CatchGodData = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc3_:Boolean = true;
         _loc2_ = 0;
         while(_loc2_ < m_iAllGrid)
         {
            _loc1_ = m_slotList[_loc2_];
            _loc1_.clear();
            _loc5_ = _loc2_ + (m_mcPage.currentPage - 1) * m_iAllGrid;
            if(m_soulPropPage[m_curPage].length > _loc5_)
            {
               _loc4_ = m_soulPropPage[m_curPage][_loc5_];
               _loc6_ = GameData.g_goodsList.getAllItemsByItemId(_loc4_.itemId);
               if(_loc6_.length > 0)
               {
                  _loc1_.enabled = true;
               }
               else
               {
                  _loc1_.enabled = false;
               }
               _loc1_.update(_loc4_,_loc4_.GodName,_loc4_.isFree);
            }
            else
            {
               _loc1_.enabled = false;
               _loc1_.clear();
            }
            _loc2_++;
         }
      }
      
      public function updateGrids(param1:Event) : void
      {
         var _loc6_:int = 0;
         var _loc2_:F_absGridGod = null;
         var _loc8_:Boolean = false;
         var _loc3_:CatchGodData = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = GodCatchControl.instance.iSeletedSoulId;
         if(GodCatchControl.instance.iIsChangeSoul && m_keyEnable)
         {
            _loc4_ = 1;
            while(_loc4_ <= max_stage)
            {
               _loc7_ = int(m_soulPropPage[_loc4_].length);
               _loc6_ = 0;
               while(_loc6_ < _loc7_)
               {
                  _loc3_ = m_soulPropPage[_loc4_][_loc6_];
                  if(_loc3_.itemId == _loc5_)
                  {
                     m_curPage = _loc4_;
                     m_tabBar.setSelectIndexWithoutDispatchEvent(m_curPage);
                     _loc8_ = true;
                     break;
                  }
                  _loc6_++;
               }
               if(_loc8_)
               {
                  break;
               }
               _loc4_++;
            }
         }
         refreshPageData();
         if(GodCatchControl.instance.iIsChangeSoul && m_keyEnable)
         {
            GodCatchControl.instance.iIsChangeSoul = false;
            _loc7_ = int(m_soulPropPage[m_curPage].length);
            _loc6_ = 0;
            while(_loc6_ < _loc7_)
            {
               _loc2_ = m_slotList[_loc6_ % m_iAllGrid];
               _loc3_ = m_soulPropPage[m_curPage][_loc6_];
               if(!_loc3_)
               {
                  break;
               }
               if(_loc5_ == _loc3_.itemId)
               {
                  m_mcPage.changePage(_loc6_ / m_iAllGrid + 1);
                  if(m_keyEnable)
                  {
                     _loc2_.dispatchEvent(new MouseEvent("click"));
                  }
                  break;
               }
               _loc6_++;
            }
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(m_keyEnable == false)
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
               m_currPoint += MaxColumns;
               if(m_currPoint >= m_iAllGrid)
               {
                  m_currPoint -= m_iAllGrid;
               }
               break;
            case GameSetMemoryData.s_up_keyCode:
               m_currPoint -= MaxColumns;
               if(m_currPoint < 0)
               {
                  m_currPoint += m_iAllGrid;
               }
               break;
            case GameSetMemoryData.s_left_keyCode:
               m_currPoint -= 1;
               if(m_currPoint < 0)
               {
                  m_currPoint += m_iAllGrid;
                  if(m_mcPage.currentPage > 1)
                  {
                     m_mcPage.changePage(m_mcPage.currentPage - 1);
                  }
               }
               break;
            case GameSetMemoryData.s_right_keyCode:
               m_currPoint += 1;
               if(m_currPoint >= m_iAllGrid)
               {
                  m_currPoint -= m_iAllGrid;
                  if(m_mcPage.currentPage < m_mcPage.maxPage)
                  {
                     m_mcPage.changePage(m_mcPage.currentPage + 1);
                  }
               }
               break;
            default:
               return;
         }
         if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
         m_curSlot = m_slotList[m_currPoint];
         m_curSlot.selected = true;
         selectSlotId = m_curSlot.m_slotId;
         GodCatchControl.instance.isFreeSoulView = m_keyEnable;
         GodCatchControl.instance.getGodCatchPanel().dispatchEvent(new GodCatchEvent("GodWeaponChange",getCurSlotData()));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_Stage.removeEventListener("keyDown",onKeyDown);
         m_tabBar.removeEventListener("itemClick",onSwitchTab);
      }
      
      public function onDestroySelected() : void
      {
         if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
      }
   }
}

