package ui.godSelected.panel.synth
{
   import animation.ITween;
   import control.data.DataWeaponGhostControl;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import ui.godSelected.GodSelectedControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.movieClip.F_page;
   import wx.events.ItemClickEvent;
   
   public class WeaponGhostSynthBag extends F_displayPlugin implements ITween, IMIMoveAccept
   {
      
      private const ITEM_NUM:int = 24;
      
      private const TAB_NAMES:Array = [0,"All",2,3,4,5];
      
      private var m_displayData:Array;
      
      private var m_nowDisplayData:Array;
      
      private var m_itemList:Vector.<WeaponGhostSynthBagItem>;
      
      private var m_page:F_page;
      
      private var m_tabBar:F_tabBar;
      
      private var m_isSearch:Boolean = false;
      
      private var m_btnAllExchange:F_button;
      
      private var m_enabled:Boolean;
      
      public function WeaponGhostSynthBag(param1:MovieClip, param2:Boolean = false)
      {
         m_isSearch = param2;
         super(param1);
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WeaponGhostSynthBagItem = null;
         m_tabBar = new F_tabBar();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_tabBar.pushSimpleBtn(m_displayObject["fla_btnItem" + _loc1_] as SimpleButton);
            _loc1_++;
         }
         m_tabBar.selectIndex = 1;
         m_tabBar.addEventListener("itemClick",onSwitchTab);
         m_itemList = new Vector.<WeaponGhostSynthBagItem>();
         _loc1_ = 1;
         while(_loc1_ <= 24)
         {
            _loc2_ = new WeaponGhostSynthBagItem(m_displayObject["fla_mcItem" + _loc1_] as MovieClip,m_isSearch);
            _loc2_.grid.parentMoveAccept = this;
            _loc2_.grid.addEventListener("mouseDown",onMouseUpHandler);
            m_itemList.push(_loc2_);
            _loc1_++;
         }
         m_page = new F_page(m_displayObject["fla_mcPage"] as MovieClip);
         m_page.rollAround = true;
         m_page.addEventListener("change",onPageChange);
         if(m_displayObject.hasOwnProperty("fla_btnAllExchange"))
         {
            m_btnAllExchange = new F_button(m_displayObject["fla_btnAllExchange"]);
            m_btnAllExchange.addEventListener("click",onAllExhange);
         }
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         this.refreshPage();
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshItem();
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      private function refreshItem() : void
      {
         var _loc4_:int = 0;
         var _loc5_:WeaponGhostSynthBagItem = null;
         var _loc2_:int = 0;
         var _loc1_:WeaponGhostData = null;
         var _loc3_:GodSelectedControl = GodSelectedControl.getInstance();
         _loc4_ = 0;
         while(_loc4_ < 24)
         {
            _loc5_ = m_itemList[_loc4_];
            _loc2_ = (m_page.currentPage - 1) * 24 + _loc4_;
            _loc1_ = m_nowDisplayData[_loc2_];
            if(m_isSearch)
            {
               _loc5_.updateItemData(_loc1_,true,false);
            }
            else
            {
               _loc5_.updateItemData(_loc1_);
            }
            _loc4_++;
         }
      }
      
      private function refreshPage() : void
      {
         m_nowDisplayData = m_displayData[TAB_NAMES[m_tabBar.selectIndex]];
         if(m_nowDisplayData)
         {
            m_page.maxPage = (m_nowDisplayData.length + 24 - 1) / 24;
            this.refreshItem();
         }
         if(m_btnAllExchange)
         {
            if(m_tabBar.selectIndex == 1 || m_tabBar.selectIndex == 2 || m_tabBar.selectIndex == 3)
            {
               m_btnAllExchange.visible = true;
            }
            else
            {
               m_btnAllExchange.visible = false;
            }
         }
      }
      
      public function refreshAll() : void
      {
         this.initDisplayData();
         this.refreshPage();
      }
      
      private function initDisplayData() : void
      {
         var _loc3_:int = 0;
         m_displayData = [];
         _loc3_ = 1;
         while(_loc3_ <= TAB_NAMES.length)
         {
            m_displayData[TAB_NAMES[_loc3_]] = [];
            _loc3_++;
         }
         var _loc2_:Dictionary = DataWeaponGhostControl.getInstance().dic;
         for each(var _loc1_:WeaponGhostData in _loc2_)
         {
            m_displayData[TAB_NAMES[1]].push(_loc1_);
            if(m_displayData[_loc1_.quality])
            {
               m_displayData[_loc1_.quality].push(_loc1_);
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
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:WeaponGhostSynthBagItem in m_itemList)
         {
            _loc2_.grid.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         trace("accept");
         if(param1.parentMoveAccept is WeaponGhostSynthFunc)
         {
            _loc3_ = int(param1.orgIndex);
            GodSelectedControl.getInstance().unSelectItem(_loc3_);
         }
         else if(param1.parentMoveAccept is WeaponGhostSynthBag)
         {
            _loc3_ = int(param1.orgIndex);
            _loc2_ = int(param1.toIndex);
            GodSelectedControl.getInstance().mergeItem(_loc3_,_loc2_);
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
         if(param1)
         {
            GodSelectedControl.getInstance().throwArrayItem(param1.orgIndex);
         }
      }
      
      public function get enabled() : Boolean
      {
         return m_enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_enabled = param1;
      }
      
      private function onAllExhange(param1:MouseEvent) : void
      {
         GodSelectedControl.getInstance().openQiHunResolvePanel();
      }
   }
}

