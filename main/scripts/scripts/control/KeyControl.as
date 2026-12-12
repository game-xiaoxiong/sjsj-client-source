package control
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.buff.BuffControl;
   import control.buff.BuffDirection;
   import control.map.MapControl;
   import control.player.RolePlayerControl;
   import control.player.me.KeyMoveMeControl;
   import control.player.me.SkillMeActControl;
   import control.skill.ISkillAct;
   import control.skill.SkillActControl;
   import control.ui.ChatControl;
   import data.GameData;
   import data.IroleData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import func.desperatePass.DesperatePassControl;
   import func.emojiSystem.EmojiSystemControl;
   import net.protocol.fight.Send;
   import newFunc.musicSetting.MusicSettingControl;
   import newFunc.worldTreasure.WorldTreasureControl;
   import render.role.Player;
   import ui.loading.FightLoadingControl;
   import ui.newGuide.NewGuideControl;
   import ui.profile.RoleInfoManager;
   import ui.setting.value.GameSetMemoryData;
   import ui.shortcut.ShortcutControl;
   import utils.HashMap;
   
   public class KeyControl
   {
      
      public static var gMoveUpCode:int;
      
      public static var gMoveDownCode:int;
      
      public static var gMoveLeftCode:int;
      
      public static var gMoveRightCode:int;
      
      public static var gEmojiCode:int = 80;
      
      public static var gAttack_Code:int;
      
      public static var gAttack_boxid:int;
      
      public static var gJump_Code:int;
      
      public static var gAttack_1Code:int;
      
      public static var gAttack_2Code:int;
      
      public static var gAttack_3Code:int;
      
      public static var gAttack_4Code:int;
      
      public static var gAttack_5Code:int;
      
      public static var gAttack_6Code:int;
      
      public static var gAttack_7Code:int = 70;
      
      public static var gAttack_8Code:int = 32;
      
      public static var gAttack_1Box:int;
      
      public static var gAttack_2Box:int;
      
      public static var gAttack_3Box:int;
      
      public static var gAttack_4Box:int;
      
      public static var gAttack_5Box:int;
      
      public static var gAttack_6Box:int;
      
      public static var gAttack_7Box:int;
      
      public static var gAttack_8Box:int;
      
      public static var gAttack_9Box:int;
      
      public static var gAttack_10Box:int;
      
      public static var gAttack_11Box:int;
      
      public static var gAttack_12Box:int;
      
      public static var gUse_1Code:int;
      
      public static var gUse_2Code:int;
      
      public static var gUse_3Code:int;
      
      public static var gUse_4Code:int;
      
      public static var gUse_5Code:int;
      
      public static var gUse_6Code:int;
      
      public static var gRole_Code:int;
      
      public static var gSoul_Code:int;
      
      public static var gBag_Code:int;
      
      public static var gMap_Code:int;
      
      public static var gPhone_Code:int;
      
      public static var gVip_Code:int;
      
      public static var gForge_Code:int;
      
      public static var gTask_Code:int;
      
      public static var gSocial_Code:int;
      
      public static var gClosestNPC_Code:int;
      
      public static var gPet_Code:int;
      
      public static var gSkill_Code:int;
      
      public static var gMeet_Code:int;
      
      public static var gPropShop_Code:int;
      
      public static var gSysSet_Code:int;
      
      public static var gDebuge_code:int = 35;
      
      public static var gFPS_code:int = 45;
      
      public static var switchKeyCount:int = 0;
      
      private static var g_keyDownFunctionHash:HashMap;
      
      private static var g_keyUpFunctionHash:HashMap;
      
      private static var g_Time:int;
      
      private static var g_waitingTime:int;
      
      public static var waitingTime:int = 365;
      
      private static var g_hasReadKey:Boolean = false;
      
      public static var last_active_skill_key:int;
      
      public static var copy_skill_id:int;
      
      public static var keyDown:Boolean;
      
      public static var preKeyCode:int;
      
      public static var nowKeyDownCode:int;
      
      public static var nowKeyUpCode:int;
      
      public static var tage:Boolean = false;
      
      public static var state:Dictionary = new Dictionary();
      
      private static var g_keyCount:Array = [];
      
      public static var stateTime:Dictionary = new Dictionary();
      
      public function KeyControl()
      {
         super();
      }
      
      public static function doActiveStage() : void
      {
      }
      
      public static function isFaceShortCutKey(param1:int) : Boolean
      {
         return true;
      }
      
      public static function doDeactiveStage() : void
      {
         if(GameData.me)
         {
            if(GameData.me.actID != 12 && !GameData.me.checkInBonFireAction())
            {
               clearKeys();
               KeyMoveMeControl.getInstance().stopMeIfNotAutoWalking();
            }
         }
         if(GameData.me != null)
         {
            DeactiveControl.getDeactivePanel().addDeactivePanel();
         }
      }
      
      public static function clearKeys() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in state)
         {
            if(state[_loc1_])
            {
               SkillMeActControl.getInstance().onKeyUpToCastSkill(int(_loc1_));
            }
            state[_loc1_] = false;
         }
      }
      
      public static function readKey() : void
      {
         if(g_hasReadKey)
         {
            return;
         }
         setKey();
         gAttack_boxid = 1;
         g_hasReadKey = true;
      }
      
      public static function setKey() : void
      {
         gMoveUpCode = GameSetMemoryData.s_up_keyCode;
         gMoveDownCode = GameSetMemoryData.s_down_keyCode;
         gMoveLeftCode = GameSetMemoryData.s_left_keyCode;
         gMoveRightCode = GameSetMemoryData.s_right_keyCode;
         gAttack_Code = GameSetMemoryData.s_attack_keyCode;
         gJump_Code = GameSetMemoryData.s_jump_keyCode;
         gRole_Code = GameSetMemoryData.s_role_keyCode;
         gSoul_Code = GameSetMemoryData.s_soul_keyCode;
         gBag_Code = GameSetMemoryData.s_backpack_keyCode;
         gMap_Code = GameSetMemoryData.s_map_keyCode;
         gForge_Code = GameSetMemoryData.s_make_soul_keyCode;
         gTask_Code = GameSetMemoryData.s_task_keyCode;
         gSocial_Code = GameSetMemoryData.s_social_keyCode;
         gClosestNPC_Code = GameSetMemoryData.s_closestNPC_keyCode;
         gPet_Code = GameSetMemoryData.s_pet_keyCode;
         gSkill_Code = GameSetMemoryData.s_skill_keyCode;
         gMeet_Code = GameSetMemoryData.s_guild_keyCode;
         gPropShop_Code = GameSetMemoryData.s_propShop_keyCode;
         gPhone_Code = GameSetMemoryData.s_gphone_keyCode;
         gVip_Code = GameSetMemoryData.s_gVip_keyCode;
         gSysSet_Code = GameSetMemoryData.s_sysSet_keyCode;
         gAttack_1Code = GameSetMemoryData.s_skill1_keyCode;
         gAttack_2Code = GameSetMemoryData.s_skill2_keyCode;
         gAttack_3Code = GameSetMemoryData.s_skill3_keyCode;
         gAttack_4Code = GameSetMemoryData.s_skill4_keyCode;
         gAttack_5Code = GameSetMemoryData.s_skill5_keyCode;
         gAttack_6Code = GameSetMemoryData.s_skill6_keyCode;
         gUse_1Code = GameSetMemoryData.s_prop1_keyCode;
         gUse_2Code = GameSetMemoryData.s_prop2_keyCode;
         gUse_3Code = GameSetMemoryData.s_prop3_keyCode;
         gUse_4Code = GameSetMemoryData.s_prop4_keyCode;
         gUse_5Code = GameSetMemoryData.s_prop5_keyCode;
         gUse_6Code = GameSetMemoryData.s_prop6_keyCode;
      }
      
      private static function changeQEBuff(param1:int, param2:SoulSlotXmlData, param3:int = 0) : void
      {
         var _loc6_:int = 0;
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc7_:Player = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
         if(_loc7_.checkDstiffFrame() || param3 == 1)
         {
            _loc6_ = 1;
            _loc4_ = param2.keyBuff[0].length;
            i = 0;
            while(i < _loc4_)
            {
               _loc5_ = int(param2.keyBuff[0][i]);
               if(SkillMeActControl.getInstance().checkBuff(_loc5_))
               {
                  _loc6_ = i + 1;
               }
               i = Number(i) + 1;
            }
            _loc6_ = param1 == 81 ? _loc6_ - 1 : _loc6_ + 1;
            if(_loc6_ == 0)
            {
               _loc6_ = _loc4_;
            }
            else if(_loc6_ == _loc4_ + 1)
            {
               _loc6_ = 1;
            }
            Send.sendPlayerChangeBuff(_loc6_);
         }
      }
      
      public static function doKeyDown(param1:int) : void
      {
         var _loc4_:SkillData = null;
         var _loc6_:Function = null;
         if(param1 == 74 && !staticCFG.isHideScene())
         {
            if(BuffControl.getInstance().checkDelayBuff())
            {
               return;
            }
         }
         if(param1 == 72 && GameData.me.soulID == 10042)
         {
            return;
         }
         if(!GameData.g_isClassicMode && Boolean(staticCFG.isHideScene()))
         {
            if(NewGuideControl.getInstance().checkInNewGuide() && !NewGuideControl.getInstance().useShortcutKey)
            {
               return;
            }
            if(NewGuideControl.getInstance().autoWalk)
            {
               return;
            }
            if(GameData.me.actID == 1 || GameData.me.actID == 4)
            {
               if(param1 == GameSetMemoryData.s_attack_keyCode)
               {
                  NewGuideControl.getInstance().useShortcutKey = false;
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATA_S_ATTACK_KEYCODE_DOWN"));
                  return;
               }
            }
         }
         if(tage)
         {
            return;
         }
         if(WorldTreasureControl.getInstance().checkSelectBuffStatus())
         {
            WorldTreasureControl.getInstance().selectBuffByKeyCode(param1);
            return;
         }
         if(WorldTreasureControl.getInstance().checkSelectSkillStatus())
         {
            WorldTreasureControl.getInstance().selectSkillByKeyCode(param1);
            return;
         }
         if(DesperatePassControl.getInstance().checkSkillLvSelectStatus())
         {
            DesperatePassControl.getInstance().selectSkillLvByKeyCode(param1);
            return;
         }
         keyDown = true;
         nowKeyDownCode = param1;
         if(KeyControl.state[param1])
         {
            return;
         }
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(GameData.me.soulID);
         if(param1 == 81 || param1 == 69)
         {
            if(_loc3_.keyBuff.length == 2 && _loc3_.keyBuff[1].indexOf(GameData.me.actID) >= 0)
            {
               changeQEBuff(param1,_loc3_);
            }
            else if(_loc3_.keyBuff.length == 1)
            {
               if(staticCFG.GameArea == 1 && MusicSettingControl.getInstance().taoYuanMode == 1)
               {
                  changeQEBuff(param1,_loc3_);
               }
            }
            else if(_loc3_.keyBuff[2] == 1)
            {
               changeQEBuff(param1,_loc3_,1);
            }
         }
         if(GameData.me.soulID == 10214 && (param1 == gMoveUpCode || param1 == gMoveDownCode) && (GameData.me.actID == 5 || GameData.me.actID == 6))
         {
            KeyControl.stateTime[param1] = getTimer();
         }
         var _loc2_:ISkillAct = SkillActControl.getInstance().getActSkill(GameData.me.id);
         if(_loc2_)
         {
            if(_loc2_.skillData)
            {
               _loc4_ = _loc2_.skillData;
               if(_loc4_ && _loc4_.keyStopCombo && _loc4_.keyStopCombo.length > 0)
               {
                  if(_loc4_.keyStopCombo.indexOf(param1) >= 0)
                  {
                     _loc4_.stopComBo = true;
                  }
               }
            }
         }
         if(!FightLoadingControl.getInstance().checkLoadingComplete())
         {
            return;
         }
         var _loc5_:IroleData = GameData.me;
         if(_loc5_ && _loc5_.buffContainer && _loc5_.buffContainer.blockKeyDown(param1))
         {
            return;
         }
         if(RoleInfoManager.checkShowEmoji())
         {
            if(param1 == gMoveUpCode)
            {
               EmojiSystemControl.getInstance().playEmoji(1);
               return;
            }
            if(param1 == gMoveDownCode)
            {
               EmojiSystemControl.getInstance().playEmoji(3);
               return;
            }
            if(param1 == gMoveLeftCode)
            {
               EmojiSystemControl.getInstance().playEmoji(2);
               return;
            }
            if(param1 == gMoveRightCode)
            {
               EmojiSystemControl.getInstance().playEmoji(4);
               return;
            }
            if(param1 == gAttack_Code || param1 == gJump_Code || param1 == gAttack_1Code || param1 == gAttack_2Code || param1 == gAttack_3Code || param1 == gAttack_4Code || param1 == gAttack_5Code)
            {
               return;
            }
         }
         if(param1 == gAttack_Code || param1 == gJump_Code || param1 == gAttack_1Code || param1 == gAttack_2Code || param1 == gAttack_3Code || param1 == gAttack_4Code || param1 == gAttack_5Code || param1 == gMoveRightCode || param1 == gMoveLeftCode || param1 == gMoveDownCode || param1 == gMoveUpCode)
         {
            if(GameData.me)
            {
               if(GameData.me.actID == 50)
               {
                  SkillActControl.getInstance().stopComboTime = 0;
                  if(ShortcutControl.getInstance().getShortcutView())
                  {
                     ShortcutControl.getInstance().getShortcutView().showComboEffect();
                  }
               }
            }
         }
         if(staticCFG.currentFightArea == 1)
         {
            if(g_Time < g_waitingTime)
            {
               return;
            }
            if(g_keyCount[param1])
            {
               g_keyCount[param1]++;
            }
            else
            {
               g_keyCount[param1] = 1;
            }
         }
         if(!staticCFG.isCommonArea())
         {
            QuickKeyControl.getInstance().onKeyDown(param1);
         }
         else if(param1 == 13)
         {
            if(!ChatControl.getInstance().isInputFocus())
            {
               ChatControl.getInstance().setInputFocus();
            }
            else
            {
               ChatControl.getInstance().onEnterSend(true);
            }
         }
         else if(param1 == KeyControl.gUse_6Code || param1 == KeyControl.gUse_5Code || param1 == KeyControl.gEmojiCode)
         {
            QuickKeyControl.getInstance().onKeyDown(param1);
         }
         KeyMoveMeControl.getInstance().keyToStartJump(param1);
         KeyControl.state[param1] = true;
         SkillMeActControl.getInstance().onKeyDownToCanelSkill(param1);
         if(g_keyDownFunctionHash)
         {
            for each(_loc6_ in g_keyDownFunctionHash.values())
            {
               _loc6_(param1);
            }
         }
         preKeyCode = param1;
      }
      
      public static function doKeyUp(param1:int) : void
      {
         var _loc3_:Function = null;
         nowKeyUpCode = param1;
         CheckHallControl.getInstance().updateLastTime();
         var _loc2_:IroleData = GameData.me;
         if(_loc2_ && _loc2_.buffContainer && _loc2_.buffContainer.blockKeyUp(param1))
         {
            if(KeyControl.state[KeyControl.gMoveDownCode] || KeyControl.state[KeyControl.gMoveLeftCode] || KeyControl.state[KeyControl.gMoveRightCode] || KeyControl.state[KeyControl.gMoveUpCode])
            {
               state[param1] = false;
            }
            return;
         }
         if(tage)
         {
            if(KeyControl.state[KeyControl.gMoveDownCode] || KeyControl.state[KeyControl.gMoveLeftCode] || KeyControl.state[KeyControl.gMoveRightCode] || KeyControl.state[KeyControl.gMoveUpCode])
            {
               state[param1] = false;
            }
            return;
         }
         keyDown = false;
         SkillMeActControl.getInstance().onKeyUpToCastSkill(param1);
         state[param1] = false;
         KeyMoveMeControl.getInstance().onKeyUp(param1);
         if(g_keyUpFunctionHash)
         {
            for each(_loc3_ in g_keyUpFunctionHash.values())
            {
               _loc3_(param1);
            }
         }
         if(param1 == 78 && !staticCFG.isHideScene() && SkillMeActControl.getInstance().KeepDelayBuffKeyCode == 0)
         {
            BuffControl.getInstance().checkDelayBuff();
         }
         if(SkillMeActControl.getInstance().KeepDelayBuffKeyCode == param1 && !staticCFG.isHideScene())
         {
            BuffControl.getInstance().checkDelayBuff();
         }
      }
      
      public static function addKeyDownListener(param1:Function) : void
      {
         if(g_keyDownFunctionHash == null)
         {
            g_keyDownFunctionHash = new HashMap();
         }
         g_keyDownFunctionHash.put(param1,param1);
      }
      
      public static function removeKeyDownListener(param1:Function) : void
      {
         if(g_keyDownFunctionHash == null)
         {
            return;
         }
         g_keyDownFunctionHash.remove(param1);
      }
      
      public static function addKeyUpListener(param1:Function) : void
      {
         if(g_keyUpFunctionHash == null)
         {
            g_keyUpFunctionHash = new HashMap();
         }
         g_keyUpFunctionHash.put(param1,param1);
      }
      
      public static function removeKeyUpListener(param1:Function) : void
      {
         if(g_keyUpFunctionHash == null)
         {
            return;
         }
         g_keyUpFunctionHash.remove(param1);
      }
      
      public static function toKeyValue(param1:int) : String
      {
         if(param1 > 300)
         {
            param1 -= 300;
         }
         return String.fromCharCode(param1);
      }
      
      private static function checkKeyCount() : void
      {
         var _loc1_:int = 0;
         for(var _loc2_:String in g_keyCount)
         {
            _loc1_ = int(g_keyCount[_loc2_]);
            if(_loc1_ > 11)
            {
               g_waitingTime = waitingTime;
               g_Time = 0;
               if(_loc1_ > 16)
               {
               }
            }
            else
            {
               g_waitingTime = 0;
            }
            delete g_keyCount[_loc2_];
         }
      }
      
      public static function refresh(param1:int) : void
      {
         var _loc2_:BuffDirection = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Array = null;
         var _loc8_:SkillData = null;
         KeyControl.g_Time = KeyControl.g_Time + param1;
         if(KeyControl.g_Time > 1000)
         {
            checkKeyCount();
            KeyControl.g_Time = 0;
         }
         var _loc3_:int = 0;
         if(KeyControl.state[KeyControl.gMoveDownCode])
         {
            _loc3_ = int(KeyControl.gMoveDownCode);
         }
         else if(KeyControl.state[KeyControl.gMoveLeftCode])
         {
            _loc3_ = int(KeyControl.gMoveLeftCode);
         }
         else if(KeyControl.state[KeyControl.gMoveRightCode])
         {
            _loc3_ = int(KeyControl.gMoveRightCode);
         }
         else if(KeyControl.state[KeyControl.gMoveUpCode])
         {
            _loc3_ = int(KeyControl.gMoveUpCode);
         }
         var _loc4_:IroleData = GameData.me;
         if(_loc4_ && _loc4_.buffContainer && _loc4_.buffContainer.blockDir())
         {
            _loc2_ = _loc4_.buffContainer.blockDir();
            if(_loc2_.getBlockDir(2) == 1)
            {
               _loc3_ = int(KeyControl.gMoveUpCode);
            }
            else if(_loc2_.getBlockDir(3) == 1)
            {
               _loc3_ = int(KeyControl.gMoveDownCode);
            }
            else if(_loc2_.getBlockDir(0) == 1)
            {
               _loc3_ = int(KeyControl.gMoveLeftCode);
            }
            else if(_loc2_.getBlockDir(1) == 1)
            {
               _loc3_ = int(KeyControl.gMoveRightCode);
            }
         }
         if(_loc3_ != 0)
         {
            if(_loc4_ && _loc4_.buffContainer && _loc4_.buffContainer.blockKeyDown(_loc3_))
            {
               return;
            }
            KeyMoveMeControl.getInstance().key4DirectionMovePlayer(_loc3_);
         }
         if(!staticCFG.isCommonArea())
         {
            _loc6_ = SkillMeActControl.getInstance().KeepDelayBuffKeyCode;
            if(_loc6_ > 0 && KeyControl.state[_loc6_] && SkillMeActControl.getInstance().KeepDelayBuffKeyCodeTime > 0)
            {
               _loc7_ = SkillMeActControl.getInstance().KeepDelayBuffKeyCodeTime;
               _loc7_ = _loc7_ - param1;
               SkillMeActControl.getInstance().KeepDelayBuffKeyCodeTime = _loc7_;
               if(_loc7_ <= 0)
               {
                  KeyControl.state[_loc6_] = false;
                  SkillMeActControl.getInstance().KeepDelayBuffKeyCodeTime = 0;
                  doKeyUp(_loc6_);
               }
            }
            if(_loc4_ && _loc4_.buffContainer && _loc4_.buffContainer.blockKeyDown(nowKeyDownCode))
            {
               return;
            }
            if(nowKeyDownCode == gAttack_2Code || nowKeyDownCode == gAttack_3Code || nowKeyDownCode == gAttack_Code)
            {
               if(keyDown == true)
               {
                  _loc5_ = SkillMeActControl.getInstance().getSkillArrByKeyCode(nowKeyDownCode,false);
                  if(_loc5_)
                  {
                     _loc8_ = GameData.g_skillAll.getSkill(_loc5_[0]);
                     if(GameData.me.soulID == 10105)
                     {
                        _loc8_ = getLoopSkillData(_loc5_);
                     }
                     if(_loc8_.coolType == 1 && _loc8_.coolTime <= 0 && GameData.me.MP >= _loc8_.consumeMP)
                     {
                        state[nowKeyDownCode] = false;
                        tage = true;
                        SkillMeActControl.getInstance().keyDownToCastSkill(nowKeyDownCode);
                     }
                  }
               }
               if(nowKeyDownCode == nowKeyUpCode && tage)
               {
                  nowKeyKeep();
               }
            }
         }
      }
      
      public static function getLoopSkillData(param1:Array) : SkillData
      {
         var _loc3_:SkillData = null;
         var _loc2_:int = 0;
         var _loc4_:SkillData = GameData.g_skillAll.getSkill(param1[0]);
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = GameData.g_skillAll.getSkill(param1[_loc2_]);
            if(_loc3_.coolType == 1)
            {
               if(SkillMeActControl.getInstance().releaseCheckBuff(_loc3_))
               {
                  return _loc3_;
               }
            }
            else
            {
               _loc4_ = _loc3_;
            }
            _loc2_++;
         }
         return _loc4_;
      }
      
      public static function nowKeyKeep() : void
      {
         trace(nowKeyDownCode);
         state[nowKeyDownCode] = true;
         tage = false;
         Send.sendPlayerSkillEventToCD();
         SkillMeActControl.getInstance().onKeyUpToCastSkill(nowKeyDownCode);
         nowKeyDownCode = -1;
         nowKeyUpCode = -1;
      }
      
      public static function getDir() : int
      {
         var _loc1_:BuffDirection = null;
         var _loc3_:int = 0;
         var _loc2_:IroleData = GameData.me;
         if(_loc2_ && _loc2_.buffContainer)
         {
            if(_loc2_.buffContainer.blockKeyMove(0))
            {
               return 0;
            }
            if(_loc2_.buffContainer.blockDir())
            {
               _loc1_ = _loc2_.buffContainer.blockDir();
               if(_loc1_.getBlockDir(0) == 1 || _loc1_.getBlockDir(0) == 0 && KeyControl.state[KeyControl.gMoveLeftCode])
               {
                  _loc3_ |= 8;
               }
               else if(_loc1_.getBlockDir(1) == 1 || _loc1_.getBlockDir(1) == 0 && KeyControl.state[KeyControl.gMoveRightCode])
               {
                  _loc3_ |= 10;
               }
               if(GameData.me.soulID == 10214)
               {
                  if(KeyControl.stateTime[KeyControl.gMoveUpCode] && getTimer() - KeyControl.stateTime[KeyControl.gMoveUpCode] < 100)
                  {
                     return _loc3_;
                  }
                  if(KeyControl.stateTime[KeyControl.gMoveDownCode] && getTimer() - KeyControl.stateTime[KeyControl.gMoveDownCode] < 100)
                  {
                     return _loc3_;
                  }
               }
               if(_loc1_.getBlockDir(2) == 1 || _loc1_.getBlockDir(2) == 0 && KeyControl.state[KeyControl.gMoveUpCode])
               {
                  _loc3_ |= 5;
               }
               else if(_loc1_.getBlockDir(3) == 1 || _loc1_.getBlockDir(3) == 0 && KeyControl.state[KeyControl.gMoveDownCode])
               {
                  _loc3_ |= 4;
               }
               return _loc3_;
            }
         }
         if(KeyControl.state[KeyControl.gMoveLeftCode])
         {
            _loc3_ |= 8;
         }
         else if(KeyControl.state[KeyControl.gMoveRightCode])
         {
            _loc3_ |= 10;
         }
         if(KeyControl.state[KeyControl.gMoveUpCode])
         {
            _loc3_ |= 5;
         }
         else if(KeyControl.state[KeyControl.gMoveDownCode])
         {
            _loc3_ |= 4;
         }
         if(_loc3_ == 0 && MapControl.getInstance().mapData.isParkourInstance)
         {
            return 8;
         }
         return _loc3_;
      }
   }
}

