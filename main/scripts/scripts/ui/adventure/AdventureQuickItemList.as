package ui.adventure
{
   import cfg.Global;
   import control.QuickKeyControl;
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import ui.backpack.PanelBackpack;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.grid.F_GridQuick;
   import uiComponent.grid.F_absGrid;
   
   public class AdventureQuickItemList implements IMIMovePanel
   {
      
      private var m_kItemList:MovieClip;
      
      private var m_vecItemSlot:Vector.<F_GridQuick>;
      
      private var m_iSelIndex:int;
      
      private var m_currentIndex:int;
      
      public function AdventureQuickItemList(param1:MovieClip)
      {
         super();
         m_kItemList = param1;
         InitUI();
         InitData();
      }
      
      public function get kItemList() : MovieClip
      {
         return m_kItemList;
      }
      
      private function InitUI() : void
      {
         var _loc1_:String = null;
         var _loc2_:F_GridQuick = null;
         var _loc3_:int = 1;
         m_vecItemSlot = new Vector.<F_GridQuick>();
         _loc3_ = 1;
         while(_loc3_ < 5)
         {
            _loc1_ = "fla_mcItemSlot" + _loc3_.toString();
            if(m_kItemList[_loc1_])
            {
               _loc2_ = new F_GridQuick(_loc3_ + 4,m_kItemList[_loc1_]);
               _loc2_.parentMoveAccept = this;
               _loc1_ = "s_prop" + _loc3_ + "_keyCode";
               _loc2_.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData[_loc1_]));
               m_vecItemSlot.push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      private function InitData() : void
      {
         m_iSelIndex = -1;
      }
      
      public function OpenInit() : void
      {
         var _loc1_:F_GridQuick = null;
         var _loc2_:int = 1;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_vecItemSlot[_loc2_];
            if(_loc1_)
            {
               _loc1_.addEventListener("mouseDown",onItemClicked);
            }
            _loc2_++;
         }
         Global.g_LocalEvents.addEventListener("QUICKKEY_CHANGED",onQuickKeyChanged);
      }
      
      public function destroy() : void
      {
         var _loc1_:F_GridQuick = null;
         var _loc2_:int = 1;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_vecItemSlot[_loc2_];
            if(_loc1_)
            {
               _loc1_.removeEventListener("mouseUp",onAcceptItem);
               _loc1_.removeEventListener("click",onItemClicked);
            }
            _loc2_++;
         }
         Global.g_LocalEvents.removeEventListener("QUICKKEY_CHANGED",onQuickKeyChanged);
      }
      
      public function updateItemList() : void
      {
         var _loc1_:AbsIconData = null;
         var _loc2_:F_absGrid = null;
         var _loc4_:int = 0;
         var _loc3_:Dictionary = QuickKeyControl.getInstance().quickKeys.content;
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc1_ = _loc3_[_loc4_ + 5];
            _loc2_ = m_vecItemSlot[_loc4_];
            if(_loc1_)
            {
               _loc1_.father = 1;
               _loc1_.move = true;
            }
            if(_loc2_)
            {
               _loc2_.addOrUpdateIcon(_loc1_,6);
            }
            _loc4_++;
         }
      }
      
      private function onQuickKeyChanged(param1:LocalEvent) : void
      {
         updateItemList();
      }
      
      private function onAcceptItem(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         m_iSelIndex = -1;
         MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
      }
      
      private function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         ChooseSoulPanel.getInstance().hide();
         QuickKeyControl.getInstance().addToKeyFromBackpack(m_currentIndex + 5,param1.index,false);
      }
      
      private function onItemClicked(param1:MouseEvent) : void
      {
         m_currentIndex = m_vecItemSlot.indexOf(F_GridQuick(param1.currentTarget));
         var _loc2_:Array = GameData.g_goodsList.getAllQuickItems();
         this.openChooseSoulPanel();
         ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         openChooseSoulPanel();
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         _loc2_.moveable = true;
         if(param1.parentMoveAccept is PanelBackpack)
         {
            QuickKeyControl.getInstance().addToKeyFromBackpack(param1.toIndex,param1.orgIndex,true);
         }
         else if(param1.parentMoveAccept is AdventureQuickItemList)
         {
            if(param1.toIndex != param1.orgIndex)
            {
               QuickKeyControl.getInstance().addToKeyFromKey(param1.toIndex,param1.orgIndex);
            }
         }
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         QuickKeyControl.getInstance().deleteOneQuickKey(param1.orgIndex);
         QuickKeyControl.getInstance().writeQuickKeyDeploy();
      }
   }
}

