package ui.profile
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.CheckHallControl;
   import control.KeyControl;
   import control.QuickKeyControl;
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TouchEvent;
   import ui.shortcut.ShortcutControl;
   import utils.ColorTool;
   
   public class AttackPanel extends Sprite
   {
      
      private var m_btnName:Array = ["J","K","U","I","O","P","L","H","Y","F","N"];
      
      private var m_content:MovieClip;
      
      private var m_btn_J:SimpleButton;
      
      private var m_btn_K:SimpleButton;
      
      private var m_btn_U:SimpleButton;
      
      private var m_btn_I:SimpleButton;
      
      private var m_btn_O:SimpleButton;
      
      private var m_btn_L:SimpleButton;
      
      private var m_btn_H:SimpleButton;
      
      private var m_btn_P:SimpleButton;
      
      private var m_btn_Y:SimpleButton;
      
      private var m_btn_F:SimpleButton;
      
      private var m_btn_N:SimpleButton;
      
      private var m_btnVec:Vector.<SimpleButton>;
      
      public function AttackPanel()
      {
         super();
         init();
      }
      
      private function onMouseClick(param1:TouchEvent) : void
      {
         switch(param1.target.name)
         {
            case "fla_btnAttack_J":
               doAction(KeyControl.gAttack_Code);
               break;
            case "fla_btnAttack_K":
               doAction(KeyControl.gJump_Code);
               break;
            case "fla_btnAttack_U":
               doAction(KeyControl.gAttack_1Code);
               break;
            case "fla_btnAttack_I":
               doAction(KeyControl.gAttack_2Code);
               break;
            case "fla_btnAttack_O":
               doAction(KeyControl.gAttack_3Code);
               break;
            case "fla_btnAttack_P":
               doAction(KeyControl.gEmojiCode);
               break;
            case "fla_btnAttack_H":
               doAction(KeyControl.gAttack_5Code);
               break;
            case "fla_btnAttack_L":
               doAction(KeyControl.gAttack_4Code);
               break;
            case "fla_btnAttack_P":
               doAction(KeyControl.gEmojiCode);
               break;
            case "fla_btnAttack_Y":
               doAction(KeyControl.gAttack_6Code);
               break;
            case "fla_btnAttack_F":
               doAction(KeyControl.gAttack_7Code);
               break;
            case "fla_btnAttack_N":
               doAction(78);
         }
      }
      
      private function onMouseUp(param1:TouchEvent) : void
      {
         switch(param1.target.name)
         {
            case "fla_btnAttack_J":
               KeyControl.doKeyUp(KeyControl.gAttack_Code);
               break;
            case "fla_btnAttack_K":
               KeyControl.doKeyUp(KeyControl.gJump_Code);
               break;
            case "fla_btnAttack_U":
               KeyControl.doKeyUp(KeyControl.gAttack_1Code);
               break;
            case "fla_btnAttack_I":
               KeyControl.doKeyUp(KeyControl.gAttack_2Code);
               break;
            case "fla_btnAttack_O":
               KeyControl.doKeyUp(KeyControl.gAttack_3Code);
               break;
            case "fla_btnAttack_P":
               KeyControl.doKeyUp(KeyControl.gEmojiCode);
               break;
            case "fla_btnAttack_H":
               KeyControl.doKeyUp(KeyControl.gAttack_5Code);
               break;
            case "fla_btnAttack_L":
               KeyControl.doKeyUp(KeyControl.gAttack_4Code);
               break;
            case "fla_btnAttack_Y":
               KeyControl.doKeyUp(KeyControl.gAttack_6Code);
               break;
            case "fla_btnAttack_F":
               KeyControl.doKeyUp(KeyControl.gAttack_7Code);
               break;
            case "fla_btnAttack_N":
               KeyControl.doKeyUp(78);
         }
      }
      
      private function init() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_AttackPanel_MC") as MovieClip;
         this.addChild(m_content);
         m_btnVec = new Vector.<SimpleButton>();
         _loc2_ = 0;
         while(_loc2_ < m_btnName.length)
         {
            _loc1_ = m_content["fla_btnAttack_" + m_btnName[_loc2_]] as SimpleButton;
            _loc1_.addEventListener("touchTap",onMouseClick);
            _loc1_.addEventListener("touchEnd",onMouseUp);
            m_btnVec.push(_loc1_);
            _loc2_++;
         }
         m_btn_P = m_content["fla_btnAttack_P"] as SimpleButton;
         m_btn_H = m_content["fla_btnAttack_H"] as SimpleButton;
         m_btn_N = m_content["fla_btnAttack_N"] as SimpleButton;
         m_btn_Y = m_content["fla_btnAttack_Y"] as SimpleButton;
         m_btn_F = m_content["fla_btnAttack_F"] as SimpleButton;
         m_btn_F.visible = false;
         Global.g_LocalEvents.addEventListener("UPDATE_MEATTR_NOWMP",onMpChange);
      }
      
      private function showBeastBtn() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         var _loc1_:CompeteChannelData = CompeteChannelDataControl.getInstance().getChannelData(_loc2_);
         if(_loc1_)
         {
            _loc4_ = staticCFG.isPking() && _loc1_.useBeastSkill;
         }
         if(_loc2_ == 820001)
         {
            _loc4_ = true;
         }
         if(RoomControl.getInstance().checkInPKWheelBeastMode())
         {
            _loc4_ = true;
         }
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         return _loc4_ && _loc4_ && _loc3_.ball.beastId > 0;
      }
      
      public function showTempSkill(param1:Boolean) : void
      {
         m_btn_F.visible = param1;
      }
      
      public function showAMP() : void
      {
         this.m_btn_H.visible = ShortcutControl.getInstance().getShortcutView().isShowAMP() || ShortcutControl.getInstance().getShortcutView().isShowComboSkill();
         this.m_btn_Y.visible = this.showBeastBtn();
         this.m_btn_N.visible = ShortcutControl.getInstance().getShortcutView().isShowANP();
         onMpChange(null);
      }
      
      private function onBtnClick_H(param1:TouchEvent) : void
      {
         doAction(KeyControl.gAttack_5Code);
      }
      
      private function onBtnUp_H(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gAttack_5Code);
      }
      
      private function onBtnClick_O(param1:TouchEvent) : void
      {
         doAction(KeyControl.gAttack_3Code);
      }
      
      private function onBtnUp_O(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gAttack_3Code);
      }
      
      private function onBtnClick_I(param1:TouchEvent) : void
      {
         doAction(KeyControl.gAttack_2Code);
      }
      
      private function onBtnUp_I(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gAttack_2Code);
      }
      
      private function onBtnClick_U(param1:TouchEvent) : void
      {
         doAction(KeyControl.gAttack_1Code);
      }
      
      private function onBtnUp_U(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gAttack_1Code);
      }
      
      private function onBtnClick_K(param1:TouchEvent) : void
      {
         doAction(KeyControl.gJump_Code);
      }
      
      private function onBtnUp_K(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gJump_Code);
      }
      
      private function onBtnClick_J(param1:TouchEvent) : void
      {
         doAction(KeyControl.gAttack_Code);
      }
      
      private function onBtnUp_J(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gAttack_Code);
      }
      
      private function onBtnClick_L(param1:TouchEvent) : void
      {
         doAction(KeyControl.gAttack_4Code);
      }
      
      private function onBtnUp_L(param1:TouchEvent) : void
      {
         KeyControl.doKeyUp(KeyControl.gAttack_4Code);
      }
      
      private function doAction(param1:int) : void
      {
         if(staticCFG.isStageActivate)
         {
            KeyControl.doKeyDown(param1);
            CheckHallControl.getInstance().updateLastTime();
         }
      }
      
      private function onMpChange(param1:LocalEvent) : void
      {
         onLoop(null);
      }
      
      public function onLoop(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SkillData = null;
         var _loc2_:SimpleButton = null;
         if(this.parent.parent)
         {
            _loc4_ = 0;
            _loc4_ = 1;
            while(_loc4_ < 5)
            {
               _loc2_ = getSkillBtn(_loc4_);
               if(_loc2_)
               {
                  _loc2_.filters = null;
                  if(QuickKeyControl.getInstance().quickKeys.getValue(_loc4_))
                  {
                     _loc3_ = QuickKeyControl.getInstance().quickKeys.getValue(_loc4_) as SkillData;
                  }
                  if(!_loc3_ || _loc3_.coolTime > 0 || _loc3_.consumeMP > GameData.me.MP)
                  {
                     _loc2_.filters = ColorTool.FILTER_GREY_COLOR;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      private function getSkillBtn(param1:int) : SimpleButton
      {
         var _loc2_:SimpleButton = null;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = m_btnVec[2];
               break;
            case 1:
               _loc2_ = m_btnVec[3];
               break;
            case 2:
               _loc2_ = m_btnVec[4];
               break;
            case 3:
               _loc2_ = m_btnVec[6];
         }
         return _loc2_;
      }
   }
}

