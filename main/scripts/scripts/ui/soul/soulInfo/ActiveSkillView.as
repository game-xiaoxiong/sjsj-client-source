package ui.soul.soulInfo
{
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import data.AbsIconData;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridQuick;
   import uiComponent.grid.F_absGrid;
   
   public class ActiveSkillView extends F_displayPlugin implements IMIMoveAccept
   {
      
      private var m_mainView:MovieClip;
      
      private var m_curSoulData:SoulSlotData;
      
      private var m_quickSlotVect:Vector.<F_GridQuick>;
      
      private var m_skillSlotVect:Vector.<F_absGrid>;
      
      public function ActiveSkillView(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:F_absGrid = null;
         var _loc2_:String = null;
         m_quickSlotVect = new Vector.<F_GridQuick>();
         m_skillSlotVect = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ <= 3)
         {
            _loc2_ = "fla_mcQuickSlot" + _loc1_.toString();
            _loc3_ = new F_GridQuick(_loc1_,m_mainView[_loc2_]);
            if(_loc1_ > 0)
            {
               _loc3_.addEventListener("mouseDown",onAcceptMouseClick);
            }
            _loc3_.parentMoveAccept = this;
            m_quickSlotVect.push(_loc3_);
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ < 6)
         {
            _loc2_ = "fla_mcSkillSlot" + _loc1_.toString();
            _loc3_ = new F_absGrid(_loc1_ + 10,m_mainView[_loc2_]);
            _loc3_.parentMoveAccept = this;
            m_skillSlotVect.push(_loc3_);
            _loc1_++;
         }
      }
      
      public function update(param1:SoulSlotData) : void
      {
         var _loc5_:* = null;
         var _loc3_:int = 0;
         var _loc4_:SkillData = null;
         var _loc2_:int = 0;
         m_curSoulData = param1;
         _loc3_ = 0;
         while(_loc3_ < m_quickSlotVect.length)
         {
            _loc2_ = int(param1.ball.soulBallSkillArr[_loc3_ + 1]);
            _loc4_ = GameData.g_skillAll.getSkill(_loc2_);
            if(_loc4_)
            {
               _loc4_.father = 0;
               _loc4_.move = true;
               m_quickSlotVect[_loc3_].addOrUpdateIcon(_loc4_,6);
            }
            else
            {
               m_quickSlotVect[_loc3_].addOrUpdateIcon(null);
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_skillSlotVect.length)
         {
            _loc2_ = int(param1.ball.soulBallActiveSkill[_loc3_]);
            _loc4_ = GameData.g_skillAll.getSkill(_loc2_);
            if(_loc4_)
            {
               _loc4_.father = 1;
               if(_loc4_.level > 0)
               {
                  _loc4_.move = true;
               }
               else
               {
                  _loc4_.move = false;
               }
               m_skillSlotVect[_loc3_].addOrUpdateIcon(_loc4_,6);
            }
            else
            {
               m_skillSlotVect[_loc3_].addOrUpdateIcon(null);
            }
            _loc3_++;
         }
         m_quickSlotVect[0].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill1_keyCode));
         m_quickSlotVect[1].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill2_keyCode));
         m_quickSlotVect[2].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill3_keyCode));
         m_quickSlotVect[3].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill4_keyCode));
      }
      
      private function onAcceptMouseClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc4_:AbsIconData = null;
         var _loc8_:int = 0;
         var _loc3_:AbsIconMove = param1 as AbsIconMove;
         var _loc7_:int = int(_loc3_.toIndex);
         var _loc6_:int = int(_loc3_.orgIndex);
         _loc4_ = _loc3_.absIconData;
         var _loc2_:int = int(_loc4_.id);
         var _loc5_:Array = m_curSoulData.ball.soulBallSkillArr;
         while(_loc8_ < _loc5_.length)
         {
            if(_loc5_[_loc8_] == _loc2_)
            {
               m_quickSlotVect[_loc8_ - 1].addOrUpdateIcon(null);
               SoulModel.getInstance().updateSkill(m_curSoulData.slotId,_loc8_ + 1,0);
            }
            _loc8_++;
         }
         _loc4_.father = 0;
         m_quickSlotVect[_loc7_].addOrUpdateIcon(_loc4_);
         Send.sendSkillQuick(m_curSoulData.slotId,_loc6_,_loc7_);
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

