package ui.soul.soulInfo
{
   import animation.ITween;
   import cfg.Global;
   import control.QuickKeyControl;
   import control.TweenControl;
   import control.data.DataBackpackControl;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.IconPackage;
   import control.mouse.icon.IconSoulPackage;
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_GridQuick;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SoulBackPackPanel extends F_displayPlugin implements IMIMoveAccept, ITween
   {
      
      private var m_mainView:MovieClip;
      
      private var m_itemSlots:Vector.<F_GridQuick>;
      
      private var m_grids:Vector.<F_absGrid>;
      
      private var m_preButton:F_button;
      
      private var m_nextButton:F_button;
      
      private var m_pageText:F_label;
      
      private var m_itemList:Array;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      public function SoulBackPackPanel(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         iniUI();
      }
      
      private function iniUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:F_absGrid = null;
         var _loc2_:String = null;
         m_itemSlots = new Vector.<F_GridQuick>();
         m_grids = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = "fla_mcItemSlot" + _loc1_.toString();
            _loc3_ = new F_GridQuick(_loc1_ + 4,m_mainView[_loc2_]);
            _loc3_.addEventListener("mouseUp",onAcceptItem);
            _loc3_.parentMoveAccept = this;
            m_itemSlots.push(_loc3_);
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 18)
         {
            _loc2_ = "fla_mcGrid" + _loc1_.toString();
            _loc3_ = new F_absGrid(_loc1_,m_mainView[_loc2_]);
            _loc3_.addDisObjectEventListener("doubleClick",onDoubleClick);
            m_grids.push(_loc3_);
            _loc1_++;
         }
         m_preButton = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextButton = new F_button(m_mainView["fla_btnNextPage"]);
         m_pageText = new F_label(m_mainView["fla_textPageNum"]);
         m_curPage = 1;
         m_preButton.addEventListener("click",onPreBtnClick);
         m_nextButton.addEventListener("click",onNextBtnClick);
      }
      
      public function openInit() : void
      {
         m_curPage = 1;
         updateQuick();
         updateBackPackData();
         updateCurPageItem();
         TweenControl.getInstance().addTween(this);
         Global.g_LocalEvents.addEventListener("QUICKKEY_CHANGED",onQuickKeyChanged);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemNumChanged);
      }
      
      private function onQuickKeyChanged(param1:Event) : void
      {
         updateQuick();
      }
      
      private function onItemNumChanged(param1:Event) : void
      {
         updateBackPackData();
         updateCurPageItem();
         onQuickKeyChanged(null);
      }
      
      private function onPreBtnClick(param1:MouseEvent) : void
      {
         m_curPage -= 1;
         if(m_curPage < 1)
         {
            m_curPage = 1;
         }
         updateCurPageItem();
      }
      
      private function onNextBtnClick(param1:MouseEvent) : void
      {
         m_curPage += 1;
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         updateCurPageItem();
      }
      
      private function updateQuick() : void
      {
         var _loc1_:AbsIconData = null;
         var _loc4_:F_GridQuick = null;
         var _loc2_:int = 0;
         var _loc3_:Dictionary = QuickKeyControl.getInstance().quickKeys.content;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = _loc3_[_loc2_ + 5];
            _loc4_ = m_itemSlots[_loc2_];
            if(_loc1_)
            {
               _loc1_.father = 1;
               _loc1_.move = true;
            }
            _loc4_.addOrUpdateIcon(_loc1_,6);
            _loc2_++;
         }
         m_itemSlots[0].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop1_keyCode));
         m_itemSlots[1].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop2_keyCode));
         m_itemSlots[2].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop3_keyCode));
         m_itemSlots[3].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_prop4_keyCode));
      }
      
      private function updateBackPackData() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc2_:Dictionary = DataBackpackControl.getInstance().dic;
         m_itemList = [];
         for each(var _loc3_:String in _loc2_)
         {
            _loc1_ = GameData.g_goodsList.getItem(_loc3_);
            if(!_loc1_)
            {
               continue;
            }
            switch(int(_loc1_.ItemKind1) - 1)
            {
               case 0:
                  if(!(_loc1_.ItemKind2 == 10 || _loc1_.ItemKind2 == 8 || _loc1_.ItemKind2 == 7 || _loc1_.ItemKind2 == 9))
                  {
                     if(_loc1_.ItemKind2 != 16)
                     {
                        this.m_itemList.push(_loc1_);
                     }
                  }
                  break;
               case 1:
               case 2:
               case 6:
               case 9:
                  this.m_itemList.push(_loc1_);
            }
         }
         m_maxPage = Math.ceil(m_itemList.length / 18);
      }
      
      private function updateCurPageItem() : void
      {
         var _loc5_:PropBaseData = null;
         var _loc4_:PropFitData = null;
         var _loc2_:int = (m_curPage - 1) * 18;
         var _loc1_:int = m_curPage * 18;
         var _loc3_:int = _loc2_;
         while(_loc3_ < _loc1_)
         {
            if(_loc3_ >= m_itemList.length)
            {
               m_grids[_loc3_ - _loc2_].addOrUpdateIcon(null);
            }
            else
            {
               _loc5_ = m_itemList[_loc3_] as PropBaseData;
               _loc5_.father = 1;
               _loc5_.move = true;
               m_grids[_loc3_ - _loc2_].addOrUpdateIcon(_loc5_,7);
               if(_loc5_.ItemKind1 == 1)
               {
                  _loc4_ = _loc5_ as PropFitData;
                  if(SoulModel.WeapKind[_loc4_.weaponKind] == SoulModel.getInstance().curShowSoul.ball.soulBallWeapon)
                  {
                     (m_grids[_loc3_ - _loc2_].getGridIcon() as IconSoulPackage).canEquip = true;
                  }
                  else
                  {
                     (m_grids[_loc3_ - _loc2_].getGridIcon() as IconSoulPackage).canEquip = false;
                  }
               }
            }
            _loc3_++;
         }
         m_pageText.text = m_curPage + "/" + m_maxPage;
      }
      
      private function onAcceptItem(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
      }
      
      private function onDoubleClick(param1:MouseEvent) : void
      {
         if(param1.target is IconPackage)
         {
            (param1.target as IconPackage).doubleClickUse();
         }
         MouseControl.getInstance().forceToClearDragingThing();
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc3_:* = null;
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc4_:int = int(_loc2_.toIndex);
         var _loc5_:int = int((_loc2_.absIconData as PropBaseData).index);
         if(param1.parentMoveAccept is SoulBackPackPanel)
         {
            QuickKeyControl.getInstance().addToKeyFromKey(param1.toIndex,param1.orgIndex);
         }
         else
         {
            QuickKeyControl.getInstance().addToKeyFromBackpack(param1.toIndex,_loc5_,true);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         for each(_loc2_ in m_grids)
         {
            if(_loc2_.isOccupied())
            {
               _loc3_ = _loc2_.getGridIcon().absIconData as PropBaseData;
               if(int(GameData.g_propCool.getValue(_loc3_.itemId)) > 0 || int(GameData.g_propCool.getValue("type" + _loc3_.coolType)) > 0)
               {
                  _loc2_.getGridIcon().iconCooldown();
               }
               else if(_loc2_.getGridIcon().isCooldown())
               {
                  _loc2_.getGridIcon().iconActivate();
               }
            }
         }
         for each(_loc2_ in m_itemSlots)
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
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!visible)
         {
            destroy();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TweenControl.getInstance().removeTween(this);
         Global.g_LocalEvents.removeEventListener("QUICKKEY_CHANGED",onQuickKeyChanged);
         Global.g_LocalEvents.removeEventListener("updatePackNum",onItemNumChanged);
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         QuickKeyControl.getInstance().deleteOneQuickKey(param1.orgIndex);
         QuickKeyControl.getInstance().writeQuickKeyDeploy();
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
   }
}

