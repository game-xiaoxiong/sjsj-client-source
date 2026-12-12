package ui.mainUI.personPanel
{
   import cfg.Global;
   import control.QuickKeyControl;
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.IconPackage;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.orbment.OrbmentModule;
   import module.StaticModule;
   import ui.adventure.AdventureQuickItemList;
   import ui.backpack.BackpackControl;
   import ui.backpack.PanelBackpack;
   import ui.mainUI.base.F_gridSoulWithBtn;
   import ui.newGuide.NewGuideControl;
   import ui.soul.SoulControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import uiComponent.grid.F_absGridSoul;
   
   public class NewSoulViewSimple extends F_displayPlugin implements IMIMovePanel
   {
      
      private var m_view:MovieClip;
      
      private var m_soulSlots:Vector.<F_gridSoulWithBtn>;
      
      private var m_curSoulSlot:F_gridSoulWithBtn;
      
      private var m_curSoulData:SoulSlotData;
      
      private var m_isGrid:Boolean;
      
      private var m_soulSlotId:int;
      
      private var m_quickItemList:AdventureQuickItemList;
      
      private var m_btnNext:SimpleButton;
      
      private var m_btnPre:SimpleButton;
      
      private var m_mcSoulSlot:MovieClip;
      
      public function NewSoulViewSimple(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:* = null;
         var _loc1_:F_gridSoulWithBtn = null;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         m_soulSlots = new Vector.<F_gridSoulWithBtn>();
         m_btnNext = m_view["fla_btnPageDown"];
         m_btnPre = m_view["fla_btnPageUp"];
         m_btnNext.addEventListener("click",onNextClick);
         m_btnPre.addEventListener("click",onPreClick);
         m_btnPre.rotationX = -180;
         m_btnPre.rotationY = -180;
         m_btnPre.x = m_btnNext.x + 38;
         m_btnPre.y = m_btnNext.y + 37;
         m_quickItemList = new AdventureQuickItemList(m_view["fla_mcItemSlot"]);
         m_quickItemList.OpenInit();
         m_quickItemList.updateItemList();
         m_mcSoulSlot = m_view["fla_mcSoulSlotView"];
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = "fla_mcSoulSlot" + _loc2_.toString();
            _loc1_ = new F_gridSoulWithBtn(m_view["fla_mcSoulSlotView"][_loc3_]);
            if(_loc2_ > 1)
            {
               _loc1_.avatarType = 4;
            }
            else
            {
               _loc1_.avatarType = 3;
            }
            _loc1_.withQuality = true;
            _loc1_.m_slotId = _loc2_;
            _loc1_.addEventListener("click",onSoulGridClick);
            _loc1_.addEventListener("mouseUp",onAcceptItem);
            m_soulSlots.push(_loc1_);
            _loc2_++;
         }
         m_quickItemList.kItemList.visible = false;
         m_btnPre.visible = false;
         addEventListener("mouseUp",onAcceptItem);
         Global.g_LocalEvents.addEventListener("SOUL_CUR_SLOT_CHANGE",onSoulSlotChange);
      }
      
      private function onPreClick(param1:MouseEvent) : void
      {
         m_btnNext.visible = true;
         m_btnPre.visible = false;
         m_quickItemList.kItemList.visible = false;
         showSoulSlot(true);
      }
      
      private function onNextClick(param1:MouseEvent) : void
      {
         m_btnNext.visible = false;
         m_btnPre.visible = true;
         m_quickItemList.kItemList.visible = true;
         showSoulSlot(false);
      }
      
      private function showSoulSlot(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ < m_soulSlots.length)
         {
            m_soulSlots[_loc2_].visible = param1;
            _loc2_++;
         }
      }
      
      private function onSoulSlotChange(param1:LocalEvent) : void
      {
         var _loc2_:F_gridSoulWithBtn = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(param1.Parameter);
         if(m_curSoulSlot)
         {
            m_curSoulSlot.selected = false;
         }
         _loc3_ = 0;
         while(_loc3_ < m_soulSlots.length)
         {
            _loc2_ = m_soulSlots[_loc3_] as F_gridSoulWithBtn;
            if(_loc2_.getData() && _loc2_.getData().slotId == _loc4_)
            {
               m_curSoulSlot = _loc2_;
               break;
            }
            _loc3_++;
         }
         m_curSoulData = m_curSoulSlot.getData();
         SoulModel.getInstance().curShowSoul = m_curSoulData;
         if(!m_curSoulData.ball.hasGetOrbmentInfo)
         {
            OrbmentModule.getInstance().requestOrbmentInfo(m_curSoulData.slotId);
         }
         updateSoulInfo();
         m_curSoulSlot.selected = true;
      }
      
      protected function onSoulGridClick(param1:MouseEvent) : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_CHOOSE_SOUL_BUTTON"));
            return;
         }
         if(m_curSoulSlot)
         {
            m_curSoulSlot.selected = false;
         }
         m_curSoulSlot = param1.currentTarget as F_gridSoulWithBtn;
         if(m_curSoulSlot.m_isEmpty)
         {
            BackpackControl.getInstance().curPage = 2;
            StaticModule.BackPackModule.openOrClosePanel();
            return;
         }
         m_curSoulData = m_curSoulSlot.getData();
         SoulModel.getInstance().curShowSoul = m_curSoulData;
         if(!m_curSoulData.ball.hasGetOrbmentInfo)
         {
            OrbmentModule.getInstance().requestOrbmentInfo(m_curSoulData.slotId);
         }
         updateSoulInfo();
         m_curSoulSlot.selected = true;
      }
      
      public function openInit() : void
      {
         Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onSoulDataChanged);
         Global.g_LocalEvents.addEventListener("QUICKKEY_CHANGED",onQuickKeyChanged);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         Global.g_LocalEvents.addEventListener("Soul_Skill_Change",onSoulSkillChange);
         updateInit();
      }
      
      private function updateInit() : void
      {
         updateSoulSlot();
         var _loc1_:int = int(GameData.me.slotID);
         if(_loc1_ == 0)
         {
            return;
         }
         m_curSoulData = SoulModel.getInstance().getSoul(_loc1_);
         if(m_curSoulSlot)
         {
            m_curSoulSlot.selected = false;
         }
         m_curSoulSlot = m_soulSlots[_loc1_ - 1];
         m_curSoulSlot.selected = true;
         updateSoulInfo();
         updateItemList();
         updateGridText();
      }
      
      private function updateGridText() : void
      {
      }
      
      private function onSoulDataChanged(param1:LocalEvent) : void
      {
         updateSoulSlot();
         var _loc2_:int = int(GameData.me.slotID);
         if(_loc2_ == 0)
         {
            return;
         }
         m_curSoulData = SoulModel.getInstance().getSoul(_loc2_);
         updateSoulInfo();
      }
      
      private function onSoulSkillChange(param1:LocalEvent) : void
      {
         updateSoulInfo();
      }
      
      private function onQuickKeyChanged(param1:LocalEvent) : void
      {
         updateItemList();
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         updateInit();
      }
      
      public function updateSoulSlot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_gridSoulWithBtn = null;
         var _loc3_:SoulSlotData = null;
         var _loc4_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            if(GameData.g_isClassicMode)
            {
               _loc3_ = SoulModel.getInstance().getSoul(_loc2_);
               _loc1_ = m_soulSlots[_loc2_ - 1];
               _loc1_.update(_loc3_);
            }
            else if(_loc2_ == 1)
            {
               _loc3_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
               _loc1_ = m_soulSlots[0];
               _loc1_.update(_loc3_);
            }
            else
            {
               _loc4_ = 1;
               _loc2_ = 1;
               while(_loc2_ <= 4)
               {
                  _loc3_ = SoulModel.getInstance().getSoul(_loc2_);
                  if(GameData.me.slotID > 0)
                  {
                     if(_loc2_ != GameData.me.slotID)
                     {
                        _loc1_ = m_soulSlots[_loc4_];
                        _loc1_.update(_loc3_);
                        _loc4_++;
                     }
                  }
                  _loc2_++;
               }
            }
            _loc2_++;
         }
      }
      
      private function updateSoulInfo() : void
      {
         var _loc4_:* = null;
         var _loc1_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:* = null;
         if(m_curSoulData && m_curSoulData.ball)
         {
            _loc3_ = m_curSoulData.ball.soulBallSkillArr;
         }
         else
         {
            _loc3_ = [];
         }
      }
      
      private function updateItemList() : void
      {
      }
      
      private function onAcceptItem(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         m_soulSlotId = -1;
         if(param1.target is F_absGrid)
         {
            m_isGrid = true;
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
         else
         {
            if(param1.target is F_absGridSoul)
            {
               m_soulSlotId = (param1.target as F_absGridSoul).m_slotId;
            }
            m_isGrid = false;
            MouseControl.getInstance().onMouseUp(this);
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc4_:IconPackage = null;
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc6_:int = int(_loc2_.toIndex);
         var _loc5_:int = int(_loc2_.orgIndex);
         var _loc3_:PropBaseData = _loc2_.absIconData as PropBaseData;
         _loc2_.moveable = true;
         if(m_isGrid)
         {
            if(param1.parentMoveAccept is PanelBackpack)
            {
               QuickKeyControl.getInstance().addToKeyFromBackpack(param1.toIndex,param1.orgIndex,true);
            }
            else if(param1.parentMoveAccept is NewSoulViewSimple)
            {
               if(param1.toIndex != param1.orgIndex)
               {
                  QuickKeyControl.getInstance().addToKeyFromKey(param1.toIndex,param1.orgIndex);
               }
            }
         }
         else if(param1.parentMoveAccept is PanelBackpack)
         {
            _loc4_ = _loc2_ as IconPackage;
            if(_loc3_.ItemKind2 == 16 && _loc4_)
            {
               _loc4_.doubleClickUse();
               return;
            }
            if(_loc3_.itemId == 12057 || _loc3_.itemId == 12058)
            {
               if(m_soulSlotId != -1)
               {
                  SoulControl.getInstance().onRequestClearAbility(_loc3_.itemId,m_soulSlotId);
               }
               return;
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
         Global.g_LocalEvents.removeEventListener("SOUL_LIST_CHANGED",onSoulDataChanged);
         Global.g_LocalEvents.removeEventListener("QUICKKEY_CHANGED",onQuickKeyChanged);
         Global.g_LocalEvents.removeEventListener("updatePackNum",onQuickKeyChanged);
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         Global.g_LocalEvents.removeEventListener("Soul_Skill_Change",onSoulSkillChange);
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

