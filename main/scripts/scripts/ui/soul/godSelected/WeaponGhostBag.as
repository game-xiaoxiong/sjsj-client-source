package ui.soul.godSelected
{
   import animation.ITween;
   import control.data.DataWeaponGhostControl;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import ui.godSelected.GodSelectedControl;
   import ui.godSelected.panel.synth.WeaponGhostSynthBagItem;
   import uiComponent.F_displayPlugin;
   import uiComponent.movieClip.F_page;
   
   public class WeaponGhostBag extends F_displayPlugin implements ITween, IMIMoveAccept
   {
      
      private const ITEM_NUM:int = 25;
      
      private const TAB_NAMES:Array = [0,"All",2,3,4,5];
      
      private var m_itemList:Vector.<WeaponGhostSynthBagItem>;
      
      private var m_page:F_page;
      
      private var m_showList:Array;
      
      private var m_allList:Array;
      
      private var m_tabIndex:int = 1;
      
      private var m_attrFilter:Array = [];
      
      private var m_enabled:Boolean;
      
      public function WeaponGhostBag(param1:MovieClip)
      {
         super(param1);
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WeaponGhostSynthBagItem = null;
         m_itemList = new Vector.<WeaponGhostSynthBagItem>();
         _loc1_ = 1;
         while(_loc1_ <= 25)
         {
            _loc2_ = new WeaponGhostSynthBagItem(m_displayObject["fla_mcItem" + _loc1_] as MovieClip);
            _loc2_.grid.parentMoveAccept = this;
            _loc2_.grid.addEventListener("mouseDown",onMouseUpHandler);
            m_itemList.push(_loc2_);
            _loc1_++;
         }
         m_page = new F_page(m_displayObject["fla_mcPage"] as MovieClip);
         m_page.rollAround = true;
         m_page.addEventListener("change",onPageChange);
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshPage();
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      private function refreshPage() : void
      {
         var _loc3_:int = 0;
         var _loc4_:WeaponGhostSynthBagItem = null;
         var _loc2_:int = 0;
         var _loc1_:WeaponGhostData = null;
         _loc3_ = 0;
         while(_loc3_ < 25)
         {
            _loc4_ = m_itemList[_loc3_];
            _loc2_ = (m_page.currentPage - 1) * 25 + _loc3_;
            _loc1_ = m_showList[_loc2_];
            if(_loc1_)
            {
               _loc4_.updateItemData(_loc1_,true,true);
            }
            else
            {
               _loc4_.updateItemData(null);
            }
            _loc3_++;
         }
      }
      
      public function refreshAll() : void
      {
         var _loc2_:Dictionary = DataWeaponGhostControl.getInstance().dic;
         var _loc1_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         m_allList = [];
         for each(var _loc3_:WeaponGhostData in _loc2_)
         {
            if(_loc3_.soulId == _loc1_.itemId || _loc3_.soulId == 0)
            {
               m_allList.push(_loc3_);
            }
         }
         m_allList.sort(sortWeaponGhostData);
         applyTabFilter();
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
      
      public function setTabIndex(param1:int) : void
      {
         m_tabIndex = param1;
         applyTabFilter();
      }
      
      public function setAttrFilter(param1:Array) : void
      {
         m_attrFilter = param1 ? param1.concat() : [];
         applyTabFilter();
      }
      
      private function applyTabFilter() : void
      {
         var _loc1_:* = TAB_NAMES[m_tabIndex];
         m_showList = [];
         if(!m_allList)
         {
            m_page.maxPage = 1;
            this.refreshPage();
            return;
         }
         for each(var _loc2_:WeaponGhostData in m_allList)
         {
            if((_loc1_ == "All" || _loc2_.quality == _loc1_) && checkAttrMatch(_loc2_))
            {
               m_showList.push(_loc2_);
            }
         }
         m_page.maxPage = (m_showList.length + 25 - 1) / 25;
         this.refreshPage();
      }
      
      private function checkAttrMatch(param1:WeaponGhostData) : Boolean
      {
         if(!param1 || !m_attrFilter || m_attrFilter.length == 0)
         {
            return true;
         }
         var _loc2_:int = getWeaponGhostAttr(param1.id);
         return m_attrFilter.indexOf(_loc2_) != -1;
      }
      
      private function getWeaponGhostAttr(param1:int) : int
      {
         var _loc2_:Array = GodSelectedControl.getInstance().g_attrArr;
         if(!_loc2_)
         {
            return 0;
         }
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_)
            {
               if(int(_loc3_.ID) == param1 || int(_loc3_.id) == param1)
               {
                  if(_loc3_.hasOwnProperty("Attr"))
                  {
                     return int(_loc3_.Attr);
                  }
                  return 0;
               }
            }
         }
         return 0;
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
         if(param1.parentMoveAccept is WeaponGhostBag)
         {
            _loc3_ = int(param1.orgIndex);
            _loc2_ = int(param1.toIndex);
            GodSelectedControl.getInstance().mergeItem(_loc3_,_loc2_);
         }
         else if(param1.parentMoveAccept is WeaponGhostHole)
         {
            _loc3_ = int(param1.orgIndex);
            _loc2_ = int(param1.toIndex);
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
   }
}

