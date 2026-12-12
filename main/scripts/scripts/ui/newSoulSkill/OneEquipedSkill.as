package ui.newSoulSkill
{
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import data.AbsIconData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.grid.F_GridQuick;
   
   public class OneEquipedSkill implements IMIMoveAccept
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_grid:F_GridQuick;
      
      public function OneEquipedSkill(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_id = param2;
         this.initName();
      }
      
      private function initName() : void
      {
         m_grid = new F_GridQuick(this.m_id,this.m_content);
         switch(this.m_id - 1)
         {
            case 0:
               m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_attack_keyCode));
               break;
            case 1:
               m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill1_keyCode));
               break;
            case 2:
               m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill2_keyCode));
               break;
            case 3:
               m_grid.setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill3_keyCode));
         }
         if(this.m_id > 2)
         {
            m_grid.addEventListener("mouseDown",onAcceptMouseClick);
            m_grid.parentMoveAccept = this;
         }
      }
      
      private function onAcceptMouseClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
      }
      
      public function refresh() : void
      {
         var _loc1_:AbsIconData = null;
         _loc1_ = SoulSkillControl.getInstance().panelData.getQuickKeySkillByIndex(this.m_id);
         m_grid.addOrUpdateIcon(_loc1_,1,true);
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc3_:AbsIconData = null;
         if(this.m_id <= 2)
         {
            return;
         }
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc5_:int = int(_loc2_.toIndex);
         var _loc4_:int = int(_loc2_.orgIndex);
         _loc3_ = _loc2_.absIconData;
         _loc3_.father = 0;
         SoulSkillControl.getInstance().changeSkill(_loc4_,_loc5_);
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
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

