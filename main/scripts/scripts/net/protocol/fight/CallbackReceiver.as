package net.protocol.fight
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.QuickKeyControl;
   import control.buff.AbsBuff;
   import control.buff.BuffControl;
   import control.data.DataSkillControl;
   import control.effect.HitEffectControl;
   import control.gp.GPControl;
   import control.map.MapSwitchControl;
   import control.pass.PassControl;
   import control.player.AttackControl;
   import control.player.RoleBulletControl;
   import control.player.RoleControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import control.skill.SkillActOtherRoleControl;
   import data.BuffData;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.SceneItemData;
   import data.ServerList;
   import data.ShootData;
   import data.baseData.RolePosData;
   import data.map.MonsterAI;
   import data.skill.SkillData;
   import event.GameEvent;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import func.summon.SummonMonsterControl;
   import func.superEvolution.SuperEvolutionModule;
   import net.Gateway;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.newSoulSkill.forbidden.ForbiddenSkillControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.sceneMovie.SoulSwitchMovie;
   import ui.shortcut.ShortcutControl;
   import ui.uiEffect.UIEffectManage;
   import uiComponent.grid.F_absGrid;
   import utils.BattleUtils;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.HashMap;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.fight.CallbackReceiver";
      
      public static var m_monsterX:int;
      
      public static var m_monsterY:int;
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1288,soulLearnSkill);
         Gateway.register(1290,learnSkill);
         Gateway.register(1287,pushSkillList);
         Gateway.register(1333,pushTempSkillList);
         Gateway.register(1334,setTempSkillCoolTime);
         Gateway.register(36869,playerAttackPrepare);
         Gateway.register(1283,playThrow);
         Gateway.register(1325,setSkillCoolTime);
         Gateway.register(1330,setChangeSoulSkillCoolTime);
         Gateway.register(36865,playerAttackMonster);
         Gateway.register(36875,monsterAttackMonster);
         Gateway.register(1317,spawnMonsters);
         Gateway.register(1305,throwFlyItem);
         Gateway.register(1316,throwSubFlyItem);
         Gateway.register(36872,flyItemHit);
         Gateway.register(1307,flyItemDisappear);
         Gateway.register(1299,removeBuff);
         Gateway.register(1298,playBringBuff);
         Gateway.register(1308,switchBuffAllToMe);
         Gateway.register(1309,updateNoviceBuffToOther);
         Gateway.register(1311,updateBuffMeToMe);
         Gateway.register(1340,updateBuff);
         Gateway.register(1347,deathFakeRelive);
         Gateway.register(36870,monsterAttackPrepare);
         Gateway.register(36866,monsterAttackPlayer);
         Gateway.register(36871,sceneItemAttackPlayer);
         Gateway.register(36867,playerAttackPlayer);
         Gateway.register(1294,returnSkillSettings);
         Gateway.register(1313,onPlayerDead);
         Gateway.register(1314,onPlayerReLive);
         Gateway.register(820,onDebugMove);
         Gateway.register(821,onDebugAI);
         Gateway.register(9029,onMarkPKSoulInfo);
         Gateway.register(36889,onShieldInfo);
         Gateway.register(36890,onShowRoleEffect);
         Gateway.register(1344,onSceneDelayTime);
      }
      
      public static function onShieldInfo(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         RoleInfoManager.updateShieldInfo(_loc4_,[_loc2_,_loc3_,_loc5_]);
      }
      
      public static function onShowRoleEffect(param1:ByteArray) : void
      {
         var _loc3_:IroleData = null;
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc3_ = HitTestCampManage.getRoleById(_loc5_);
         var _loc2_:int = 3;
         if(_loc4_ < 0)
         {
            if(_loc5_ == GameData.g_id)
            {
               _loc2_ = 4;
            }
            else
            {
               _loc2_ = 1;
            }
         }
         if(_loc3_)
         {
            HitEffectControl.addHitNumber(_loc2_,_loc4_,_loc3_.x,_loc3_.y + _loc3_.h,_loc3_.buffContainer);
         }
      }
      
      public static function onSceneDelayTime(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         PassControl.getInstance().follow.set_delay_time(_loc2_);
      }
      
      public static function onMarkPKSoulInfo(param1:ByteArray) : void
      {
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         var _loc11_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc5_:int = param1.readShort();
         var _loc14_:int = param1.readInt();
         var _loc17_:String = param1.readUTF();
         var _loc12_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc18_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         var _loc16_:int = param1.readShort();
         var _loc19_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "room":_loc9_,
            "winnerId":_loc4_,
            "winerSoulID":_loc10_,
            "winnerInfo":_loc6_,
            "winnerDeityWeaponId":_loc11_,
            "winnerDeityWeaponQuality":_loc8_,
            "winnerRebirth":_loc13_,
            "loserId":_loc14_,
            "loserSoulID":_loc15_,
            "loserInfo":_loc17_,
            "loserDeityWeaponId":_loc12_,
            "loserDeityWeaponQuality":_loc7_,
            "pkTime":_loc19_,
            "loserRebirth":_loc18_,
            "winerPkDan":_loc5_,
            "loserPkDan":_loc16_,
            "account":GameData.me.account.toString(),
            "createTime":GameData.g_createTime.toString(),
            "GpLvl":GPControl.getInstance().myGPData.vipLevel,
            "GpDay":GPControl.getInstance().myGPData.vipDays,
            "result":_loc3_
         });
         ReportLogUtils.send(_loc2_,"soulPKInfo");
      }
      
      public static function soulLearnSkill(param1:ByteArray) : void
      {
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc3_:SkillData = GameData.g_skillAll.getSkill(_loc5_);
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.level > 1)
         {
            PromptControl.getInstance().autoDestroyText("恭喜您！" + _loc3_.name + "已达到" + _loc3_.level + "级！");
            UIEffectManage.addSkillEffect();
         }
         else
         {
            PromptControl.getInstance().showScenePormpt(3,[_loc3_.name,1]);
            UIEffectManage.addSkillEffect();
         }
         var _loc2_:String = _loc3_.name + _loc3_.level + "级";
         SoulSwitchMovie.getInstance().iShowSoul = ForbiddenSkillControl.getInstance().equipSoul;
         SoulSwitchMovie.getInstance().setSkillData(_loc2_,_loc3_.level);
         if(SoulSwitchMovie.getInstance().bIsShowMovie)
         {
            SoulSwitchMovie.getInstance().startUseSkill();
         }
         SuperEvolutionModule.getInstance().update();
      }
      
      public static function returnSkillSettings(param1:ByteArray) : void
      {
         var _loc2_:String = param1.readUTF();
         QuickKeyControl.getInstance().readQuickKeyDeploy(_loc2_);
      }
      
      public static function learnSkill(param1:ByteArray) : void
      {
         var _loc10_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:SkillData = null;
         var _loc4_:F_absGrid = null;
         var _loc9_:int = int(param1.readUnsignedInt());
         var _loc3_:int = param1.readShort();
         staticCFG.SKILL_POINT = _loc3_;
         Global.g_LocalEvents.dispatchEvent(new GameEvent("SKILL_POINT_CHANGE",staticCFG.SKILL_POINT));
         var _loc8_:SkillData = GameData.g_skillAll.getSkill(_loc9_);
         if(_loc8_ == null)
         {
            return;
         }
         if(_loc8_.level > 1)
         {
            PromptControl.getInstance().autoDestroyText("恭喜您！" + _loc8_.name + "已达到" + _loc8_.level + "级！");
            UIEffectManage.addSkillEffect();
            _loc10_ = QuickKeyControl.getInstance().quickKeys.keys();
            _loc6_ = 0;
            while(_loc6_ < _loc10_.length)
            {
               _loc7_ = int(_loc10_[_loc6_]);
               _loc5_ = QuickKeyControl.getInstance().quickKeys.getValue(_loc7_) as SkillData;
               if(_loc5_ && _loc5_.id + 1 == _loc8_.id && _loc8_.visible)
               {
                  QuickKeyControl.getInstance().deleteOneQuickKey(_loc6_);
                  QuickKeyControl.getInstance().addToKeyFromSkill(_loc8_.group - 1,_loc8_.id);
                  break;
               }
               _loc6_++;
            }
         }
         else
         {
            PromptControl.getInstance().showScenePormpt(3,[_loc8_.name,1]);
            UIEffectManage.addSkillEffect();
            if(_loc8_.group == 2 || _loc8_.getType() == 2)
            {
               _loc4_ = ShortcutControl.getInstance().getShortcutView().getFirstEmptyGrid();
               if(_loc4_)
               {
                  QuickKeyControl.getInstance().addToKeyFromSkill(_loc4_.gridID,_loc8_.id);
               }
            }
         }
         var _loc2_:String = _loc8_.name + _loc8_.level + "级";
         SoulSwitchMovie.getInstance().iShowSoul = ForbiddenSkillControl.getInstance().equipSoul;
         SoulSwitchMovie.getInstance().setSkillData(_loc2_,_loc8_.level);
         if(SoulSwitchMovie.getInstance().bIsShowMovie)
         {
            SoulSwitchMovie.getInstance().startUseSkill();
         }
         ShortcutControl.getInstance().getShortcutView().updateSkillKeyIcon();
      }
      
      public static function pushSkillList(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = int(param1.readUnsignedByte());
         var _loc3_:Array = [];
         var _loc4_:uint = 0;
         while(_loc4_ < _loc5_)
         {
            _loc2_ = int(param1.readUnsignedInt());
            _loc3_.push(String(_loc2_));
            _loc4_++;
         }
         DataSkillControl.getInstance().clearSkill();
         DataSkillControl.getInstance().addSkill(_loc3_);
         SuperEvolutionModule.getInstance().update();
      }
      
      public static function pushTempSkillList(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc6_:SkillData = null;
         var _loc5_:int = int(param1.readUnsignedByte());
         var _loc3_:Array = [];
         var _loc4_:uint = 0;
         GameData.g_tempSkillList.clearSkill();
         ShortcutControl.getInstance().getShortcutView().showTempSkillGrid(false);
         ShortcutControl.getInstance().getShortcutView().updateTempSkillIcon(null);
         ShortcutControl.getInstance().getShortcutView().showSpaceSkillGrid(false);
         ShortcutControl.getInstance().getShortcutView().updateSpaceSkillIcon(null);
         while(_loc4_ < _loc5_)
         {
            _loc2_ = int(param1.readUnsignedInt());
            _loc6_ = GameData.g_skillAll.getSkill(_loc2_);
            _loc6_ = _loc6_.clone();
            GameData.g_tempSkillList.addSkill(_loc6_.id,_loc6_);
            if(ThousandTowerControl.getInstance().checkThousandTowerIsPop())
            {
               switch(int(_loc4_))
               {
                  case 0:
                     ShortcutControl.getInstance().getShortcutView().showSpaceSkillGrid(true);
                     ShortcutControl.getInstance().getShortcutView().updateSpaceSkillIcon(_loc6_);
                     break;
                  case 1:
                     ShortcutControl.getInstance().getShortcutView().showTempSkillGrid(true);
                     ShortcutControl.getInstance().getShortcutView().updateTempSkillIcon(_loc6_);
               }
            }
            else
            {
               ShortcutControl.getInstance().getShortcutView().showTempSkillGrid(_loc5_ > 0);
               ShortcutControl.getInstance().getShortcutView().updateTempSkillIcon(_loc6_);
            }
            _loc4_++;
         }
      }
      
      private static function setSkillCoolTime(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:SkillData = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc3_:SkillData = null;
         KeyControl.tage = false;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = GameData.g_skillList.getSkill(_loc2_);
            if(_loc6_)
            {
               _loc6_.coolTime = _loc5_;
               if(_loc6_.isCommonCoolDown)
               {
                  _loc7_ = GameData.g_skillKeyBox.getValue(_loc6_.group);
                  for each(_loc2_ in _loc7_)
                  {
                     _loc8_ = [10181,10183,10041,10209,10213,10304,10309,10048,10404,10405,10212];
                     _loc3_ = GameData.g_skillList.getSkill(_loc2_);
                     if(_loc8_.indexOf(GameData.me.soulID) < 0 && GameData.me.soulID < 10212 && _loc3_.id != 26600104 && _loc3_.id != 266001042)
                     {
                        if(_loc6_.groupSkill > 0)
                        {
                           if(_loc6_.groupSkill == _loc3_.groupSkill)
                           {
                              _loc3_.coolTime = _loc5_;
                           }
                        }
                        else
                        {
                           _loc3_.coolTime = _loc5_;
                        }
                     }
                     else if(_loc3_.isCommonCoolDown)
                     {
                        if(_loc6_.groupSkill > 0)
                        {
                           if(_loc6_.groupSkill == _loc3_.groupSkill)
                           {
                              _loc3_.coolTime = _loc5_;
                           }
                        }
                        else
                        {
                           _loc3_.coolTime = _loc5_;
                        }
                     }
                  }
               }
            }
            else
            {
               PromptControl.getInstance().debugText("当前武魂没有技能" + _loc6_.id);
            }
         }
      }
      
      private static function setChangeSoulSkillCoolTime(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SkillData = null;
         KeyControl.tage = false;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc3_-- > 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = GameData.g_skillList.getSkill(_loc2_);
            if(_loc5_)
            {
               _loc5_.coolTime = _loc4_;
            }
            else
            {
               PromptControl.getInstance().debugText("当前武魂没有技能" + _loc2_);
            }
         }
      }
      
      private static function setTempSkillCoolTime(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SkillData = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc3_-- > 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = GameData.g_tempSkillList.getSkill(_loc2_);
            if(_loc5_)
            {
               _loc5_.coolTime = _loc4_;
            }
            else
            {
               PromptControl.getInstance().debugText("当前武魂没有技能" + _loc5_.id);
            }
         }
      }
      
      public static function playerAttackPrepare(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         SkillActOtherRoleControl.getInstance().playerPrepareSkill(_loc3_,_loc2_);
      }
      
      public static function playThrow(param1:ByteArray) : void
      {
         var _loc7_:int = int(param1.readUnsignedInt());
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc4_:RolePosData = new RolePosData();
         _loc4_.x = param1.readInt();
         _loc4_.y = param1.readInt();
         _loc4_.h = param1.readInt();
         var _loc6_:int = param1.readByte();
         var _loc2_:Point = new Point();
         _loc2_.x = param1.readInt();
         _loc2_.y = param1.readInt();
         var _loc5_:Point = new Point();
         _loc5_.x = param1.readInt();
         _loc5_.y = param1.readInt();
         SkillActOtherRoleControl.getInstance().playerReleaseSkill(_loc7_,_loc3_,_loc6_,_loc4_,_loc2_,_loc5_);
         RoleControl.getInstance().updateMeUI(_loc7_);
      }
      
      public static function playerAttackPlayer(param1:ByteArray) : void
      {
         var _loc21_:int = 0;
         var _loc19_:RolePosData = null;
         var _loc13_:Point = null;
         var _loc5_:int = 0;
         var _loc14_:int = 0;
         var _loc11_:PlayerData = null;
         var _loc16_:int = 0;
         var _loc3_:int = 0;
         var _loc17_:int = 0;
         var _loc22_:int = 0;
         var _loc8_:Boolean = false;
         var _loc20_:MonsterData = null;
         var _loc4_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         var _loc7_:int = param1.readByte();
         var _loc10_:int = param1.readByte();
         var _loc2_:int = ByteArrayUtils.readNum(param1);
         var _loc18_:SkillData = GameData.g_skillAll.getSkill(_loc12_);
         var _loc9_:Boolean = _loc18_ && _loc18_.hitDelaySupper;
         if(_loc2_ > 0)
         {
            if(_loc9_ && _loc2_ == _loc10_)
            {
               SkillActControl.getInstance().removeDamageDelayTimer(_loc4_,_loc12_);
            }
            else
            {
               SkillActControl.getInstance().setDamageDelayMsgArrive(_loc4_,_loc12_);
            }
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc21_ = param1.readInt();
            _loc19_ = new RolePosData();
            _loc19_.x = param1.readShort();
            _loc19_.y = param1.readShort();
            _loc19_.h = param1.readShort();
            _loc13_ = new Point();
            _loc13_.x = param1.readInt();
            _loc13_.y = param1.readInt();
            _loc5_ = param1.readByte();
            _loc14_ = param1.readByte();
            _loc16_ = param1.readInt();
            _loc17_ = param1.readInt();
            _loc22_ = param1.readInt();
            _loc8_ = param1.readBoolean();
            if(_loc8_)
            {
               _loc19_.moveTime2 = param1.readInt();
            }
            _loc19_.checkHitBlock = param1.readBoolean();
            if(_loc19_.checkHitBlock)
            {
               _loc19_.checkHitBlockMove[0] = param1.readInt();
               _loc19_.checkHitBlockMove[1] = param1.readInt();
               _loc19_.checkHitBlockMove[2] = param1.readInt();
            }
            if(_loc21_ > 0)
            {
               _loc11_ = GameData.g_playerList.getPlayer(_loc21_);
               if(_loc11_)
               {
                  if(_loc21_ == GameData.me.id)
                  {
                     BattleUtils.createData(_loc12_,3,GameData.me.HP - _loc16_);
                  }
                  _loc19_.x = _loc17_ - _loc11_.x;
                  _loc19_.y = _loc22_ - _loc11_.y;
                  BattleUtils.createHitData(_loc4_,_loc21_);
                  AttackControl.getInstance().playerAttackPlayer(_loc16_,_loc4_,_loc12_,_loc7_,_loc21_,_loc19_,_loc13_,_loc5_,_loc14_);
               }
            }
            else
            {
               _loc20_ = GameData.g_monsterList.getMonster(_loc21_);
               if(_loc20_)
               {
                  _loc19_.x = _loc17_ - _loc20_.x;
                  _loc19_.y = _loc22_ - _loc20_.y;
                  AttackControl.getInstance().playerAttackMonster(0,_loc16_,_loc12_,_loc4_,_loc7_,_loc21_,_loc19_,_loc13_,_loc5_,_loc14_,_loc20_.x,_loc20_.y);
               }
            }
            _loc6_++;
         }
         var _loc15_:int = ByteArrayUtils.readNum(param1);
         _loc6_ = 0;
         while(_loc6_ < _loc15_)
         {
            _loc21_ = param1.readInt();
            _loc3_ = param1.readByte();
            AttackControl.getInstance().noBefallAttack(_loc4_,_loc21_,_loc3_);
            _loc6_++;
         }
         if(_loc15_ > 0 && _loc4_ == GameData.g_id)
         {
            SkillActControl.getInstance().setMissMsgArrive(_loc4_,_loc12_);
         }
         RoleControl.getInstance().updateMeUI(GameData.me.id);
      }
      
      public static function playerAttackMonster(param1:ByteArray) : void
      {
         var _loc12_:int = 0;
         var _loc2_:RolePosData = null;
         var _loc22_:int = 0;
         var _loc21_:int = 0;
         var _loc23_:int = 0;
         var _loc10_:Point = null;
         var _loc26_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Number = NaN;
         var _loc29_:int = 0;
         var _loc18_:int = 0;
         var _loc32_:MonsterData = null;
         var _loc31_:int = 0;
         var _loc33_:int = 0;
         var _loc3_:int = 0;
         var _loc20_:int = 0;
         var _loc17_:String = null;
         var _loc7_:Boolean = false;
         var _loc5_:PlayerData = null;
         var _loc15_:int = param1.readInt();
         var _loc25_:int = param1.readInt();
         var _loc6_:int = ByteArrayUtils.readDir(param1);
         var _loc4_:RolePosData = new RolePosData();
         var _loc11_:Point = new Point();
         var _loc16_:String = param1.readUTF();
         _loc11_.x = Math.floor(Number(_loc16_));
         _loc11_.y = ByteArrayUtils.readHpMp(param1);
         var _loc19_:int = param1.readInt();
         var _loc24_:int = param1.readByte();
         var _loc27_:int = ByteArrayUtils.readNum(param1);
         var _loc9_:PlayerData = GameData.g_playerList.getPlayer(_loc15_);
         if(_loc9_)
         {
            _loc9_.panelDir = _loc6_;
            _loc9_.HP = _loc11_.x;
            _loc9_.MP = _loc11_.y;
         }
         var _loc30_:SkillData = GameData.g_skillAll.getSkill(_loc25_);
         var _loc8_:Boolean = _loc30_ && _loc30_.hitDelaySupper;
         if(_loc27_ > 0)
         {
            if(_loc8_ && _loc27_ == _loc24_)
            {
               SkillActControl.getInstance().removeDamageDelayTimer(_loc15_,_loc25_);
            }
            else
            {
               SkillActControl.getInstance().setDamageDelayMsgArrive(_loc15_,_loc25_);
            }
         }
         _loc2_ = new RolePosData();
         _loc10_ = new Point();
         trace("skillId = " + _loc25_);
         trace(_loc27_);
         _loc20_ = 0;
         while(_loc20_ < _loc27_)
         {
            _loc12_ = ByteArrayUtils.readID(param1);
            _loc22_ = param1.readShort();
            _loc21_ = param1.readShort();
            _loc23_ = param1.readShort();
            _loc2_.x = ByteArrayUtils.readPos(param1);
            _loc2_.y = ByteArrayUtils.readPos(param1);
            _loc2_.h = ByteArrayUtils.readPos(param1);
            _loc10_.x = ByteArrayUtils.readHpMp(param1);
            _loc10_.y = ByteArrayUtils.readHpMp(param1);
            _loc26_ = ByteArrayUtils.readAction(param1);
            _loc13_ = param1.readByte();
            _loc17_ = param1.readUTF();
            _loc14_ = Math.floor(Number(_loc17_));
            _loc31_ = param1.readInt();
            _loc33_ = param1.readInt();
            _loc7_ = param1.readBoolean();
            if(_loc7_)
            {
               _loc2_.moveTime2 = param1.readInt();
            }
            _loc2_.checkHitBlock = param1.readBoolean();
            if(_loc2_.checkHitBlock)
            {
               _loc2_.checkHitBlockMove[0] = param1.readInt();
               _loc2_.checkHitBlockMove[1] = param1.readInt();
               _loc2_.checkHitBlockMove[2] = param1.readInt();
            }
            if(_loc12_ < 0)
            {
               _loc32_ = GameData.g_monsterList.getMonster(_loc12_);
               if(_loc32_)
               {
                  if(_loc12_ != _loc15_ && _loc32_.social != _loc9_.social)
                  {
                     _loc3_ += _loc10_.x;
                  }
                  _loc2_.x = _loc31_ - _loc32_.x;
                  _loc2_.y = _loc33_ - _loc32_.y;
                  AttackControl.getInstance().playerAttackMonster(_loc19_,_loc14_,_loc25_,_loc15_,_loc6_,_loc12_,_loc2_,_loc10_,_loc26_,_loc13_,_loc22_ - _loc2_.x,_loc21_ - _loc2_.y);
               }
            }
            else
            {
               _loc5_ = GameData.g_playerList.getPlayer(_loc12_);
               if(_loc5_)
               {
                  _loc2_.x = _loc31_ - _loc5_.x;
                  _loc2_.y = _loc33_ - _loc5_.y;
                  AttackControl.getInstance().playerAttackPlayer(_loc14_,_loc15_,_loc25_,_loc6_,_loc12_,_loc2_,_loc10_,_loc26_,_loc13_);
               }
            }
            _loc20_++;
         }
         if(_loc9_)
         {
            PassControl.getInstance().addRoleDamage(_loc9_,_loc3_);
         }
         var _loc28_:int = ByteArrayUtils.readNum(param1);
         _loc20_ = 0;
         while(_loc20_ < _loc28_)
         {
            _loc29_ = ByteArrayUtils.readID(param1);
            _loc18_ = param1.readByte();
            AttackControl.getInstance().noBefallAttack(_loc15_,_loc29_,_loc18_);
            _loc20_++;
         }
         if(_loc28_ > 0 && _loc15_ == GameData.g_id)
         {
            SkillActControl.getInstance().setMissMsgArrive(_loc15_,_loc25_);
         }
      }
      
      public static function monsterAttackMonster(param1:ByteArray) : void
      {
         var _loc19_:int = 0;
         var _loc2_:RolePosData = null;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc14_:Point = null;
         var _loc16_:int = 0;
         var _loc20_:int = 0;
         var _loc22_:int = 0;
         var _loc21_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc12_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc9_:int = ByteArrayUtils.readDir(param1);
         var _loc5_:RolePosData = new RolePosData();
         var _loc15_:Point = new Point();
         _loc15_.x = ByteArrayUtils.readHpMp(param1);
         _loc15_.y = ByteArrayUtils.readHpMp(param1);
         var _loc6_:int = param1.readInt();
         var _loc17_:int = ByteArrayUtils.readNum(param1);
         var _loc23_:MonsterData = GameData.g_monsterList.getMonster(_loc12_);
         if(_loc23_)
         {
            _loc23_.panelDir = _loc9_;
            _loc23_.HP = _loc15_.x;
            _loc23_.MP = _loc15_.y;
         }
         if(_loc17_ > 0)
         {
            SkillActControl.getInstance().setDamageDelayMsgArrive(_loc12_,_loc13_);
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc17_)
         {
            _loc19_ = ByteArrayUtils.readID(param1);
            _loc2_ = new RolePosData();
            _loc10_ = param1.readShort();
            _loc8_ = param1.readShort();
            _loc11_ = param1.readShort();
            _loc2_.x = ByteArrayUtils.readPos(param1);
            _loc2_.y = ByteArrayUtils.readPos(param1);
            _loc2_.h = ByteArrayUtils.readPos(param1);
            _loc14_ = new Point();
            _loc14_.x = ByteArrayUtils.readHpMp(param1);
            _loc14_.y = ByteArrayUtils.readHpMp(param1);
            if(_loc19_ != _loc12_)
            {
               _loc4_ += _loc14_.x;
            }
            _loc16_ = ByteArrayUtils.readAction(param1);
            _loc20_ = param1.readByte();
            _loc22_ = param1.readInt();
            AttackControl.getInstance().monsterAttackMonster(_loc6_,_loc22_,_loc13_,_loc12_,_loc9_,_loc19_,_loc2_,_loc14_,_loc16_,_loc20_,_loc10_ - _loc2_.x,_loc8_ - _loc2_.y);
            _loc7_++;
         }
         if(_loc23_ && _loc23_.social == GameData.me.social)
         {
            PassControl.getInstance().addRoleDamage(_loc23_,_loc4_);
         }
         var _loc18_:int = ByteArrayUtils.readNum(param1);
         _loc7_ = 0;
         while(_loc7_ < _loc18_)
         {
            _loc21_ = ByteArrayUtils.readID(param1);
            _loc3_ = param1.readByte();
            AttackControl.getInstance().noBefallAttack(_loc12_,_loc21_,_loc3_);
            _loc7_++;
         }
      }
      
      public static function throwFlyItem(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc10_:Number = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readByte();
         var _loc8_:Object = {};
         var _loc12_:Object = {};
         var _loc3_:int = param1.readByte();
         _loc8_.x = param1.readInt();
         _loc8_.y = param1.readInt();
         _loc8_.h = param1.readShort();
         _loc12_.x = param1.readInt();
         _loc12_.y = param1.readInt();
         if(int(_loc10_ / 10000) == 6003)
         {
            QuickKeyControl.getInstance().putStr("飞行器相对自己的位置：" + (_loc8_.x - GameData.me.x) + "," + (_loc8_.y - GameData.me.y));
         }
         var _loc5_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc11_:int = param1.readByte();
         RoleBulletControl.getInstance().addBullet(_loc4_,_loc10_,_loc2_,_loc8_,_loc6_,_loc3_,_loc5_,_loc12_,_loc9_,_loc7_,_loc11_);
      }
      
      public static function throwSubFlyItem(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:Number = NaN;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc7_:int = param1.readByte();
         var _loc9_:Object = {};
         _loc9_.x = param1.readInt();
         _loc9_.y = param1.readInt();
         _loc9_.h = param1.readShort();
         var _loc3_:int = param1.readShort();
         _loc8_ = 0;
         while(_loc8_ < _loc3_)
         {
            _loc5_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc4_ = param1.readByte();
            _loc6_ = param1.readInt();
            RoleBulletControl.getInstance().addBullet(_loc5_,_loc10_,_loc2_,_loc9_,_loc7_,_loc4_,_loc6_,null,0);
            _loc8_++;
         }
      }
      
      public static function flyItemHit(param1:ByteArray) : void
      {
         var _loc12_:int = 0;
         var _loc11_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc7_:int = 0;
         var _loc26_:int = 0;
         var _loc13_:Number = NaN;
         var _loc14_:int = 0;
         var _loc18_:int = 0;
         var _loc30_:int = 0;
         var _loc32_:int = 0;
         var _loc15_:IroleData = null;
         var _loc25_:IroleData = null;
         var _loc3_:int = 0;
         var _loc2_:ShootData = null;
         var _loc22_:int = 0;
         var _loc17_:String = null;
         var _loc6_:Boolean = false;
         var _loc29_:Array = null;
         var _loc19_:Boolean = false;
         _loc2_ = null;
         _loc22_ = 0;
         var _loc10_:ShootData = null;
         var _loc8_:int = param1.readInt();
         var _loc24_:int = param1.readShort();
         var _loc20_:int = param1.readInt();
         var _loc21_:uint = 0;
         var _loc28_:uint = uint(param1.readShort());
         _loc25_ = GameData.g_playerList.getPlayer(_loc8_);
         if(!_loc25_)
         {
            _loc25_ = GameData.g_monsterList.getMonster(_loc8_);
         }
         if(_loc28_ > 0)
         {
            SkillActControl.getInstance().setDamageShootDelayMsgArrive(_loc24_);
            _loc2_ = GameData.g_shootList.getShoot(_loc24_);
            if(_loc2_ && _loc2_.disappearGroup)
            {
               _loc22_ = 0;
               while(_loc22_ < _loc2_.disappearGroup.length)
               {
                  RoleBulletControl.getInstance().removeBulletByShootId(_loc8_,_loc2_.disappearGroup[_loc21_]);
                  _loc22_++;
               }
            }
         }
         var _loc27_:int = 0;
         var _loc16_:int = 0;
         while(_loc21_ < _loc28_)
         {
            _loc12_ = param1.readInt();
            _loc11_ = param1.readShort();
            _loc23_ = param1.readShort();
            _loc4_ = param1.readShort();
            _loc5_ = param1.readInt();
            if(_loc12_ != _loc8_)
            {
               _loc3_ += _loc5_;
            }
            _loc9_ = param1.readInt();
            _loc7_ = param1.readByte();
            _loc26_ = param1.readByte();
            _loc17_ = param1.readUTF();
            _loc13_ = Math.floor(Number(_loc17_));
            _loc30_ = param1.readInt();
            _loc32_ = param1.readInt();
            _loc27_ = param1.readInt();
            _loc16_ = param1.readInt();
            _loc6_ = param1.readBoolean();
            _loc29_ = [0,0,0,0];
            if(_loc6_)
            {
               _loc29_[0] = param1.readInt();
            }
            _loc19_ = param1.readBoolean();
            if(_loc19_)
            {
               _loc29_[1] = param1.readInt();
               _loc29_[2] = param1.readInt();
               _loc29_[3] = param1.readInt();
            }
            _loc15_ = HitTestCampManage.getRoleById(_loc12_);
            _loc2_ = GameData.g_shootList.getShoot(_loc24_);
            if(_loc2_ && _loc2_.disappearHitGroup)
            {
               _loc22_ = 0;
               while(_loc22_ < _loc2_.disappearHitGroup.length)
               {
                  RoleBulletControl.getInstance().removeBulletByShootId(_loc15_.id,_loc2_.disappearHitGroup[_loc21_]);
                  _loc22_++;
               }
            }
            if(_loc15_)
            {
               _loc11_ = _loc30_ - _loc15_.x;
            }
            if(_loc15_)
            {
               _loc23_ = _loc32_ - _loc15_.y;
            }
            if(_loc15_.id == GameData.me.id)
            {
               _loc10_ = GameData.g_shootList.getShoot(_loc24_);
               if(_loc10_)
               {
                  BattleUtils.createShootData(_loc10_.shootid,3,0);
               }
            }
            if(_loc20_ == 0)
            {
               AttackControl.getInstance().flyItemHit(_loc20_,_loc13_,_loc8_,_loc24_,_loc12_,_loc11_,_loc23_,_loc4_,_loc5_,_loc9_,_loc7_,_loc26_,_loc27_,_loc16_,_loc29_);
            }
            else if(_loc12_ < 0)
            {
               if(_loc20_ != 0 && _loc12_ == _loc20_)
               {
                  AttackControl.getInstance().flyItemHit(_loc20_,_loc13_,_loc8_,_loc24_,_loc12_,_loc11_,_loc23_,_loc4_,_loc5_,_loc9_,_loc7_,_loc26_,_loc27_,_loc16_,_loc29_);
               }
            }
            _loc21_++;
         }
         if(_loc25_ && _loc25_.social == GameData.me.social)
         {
            PassControl.getInstance().addRoleDamage(_loc25_,_loc3_);
         }
         _loc21_ = 0;
         var _loc31_:int = param1.readShort();
         while(_loc21_ < _loc31_)
         {
            _loc14_ = param1.readInt();
            _loc18_ = param1.readByte();
            AttackControl.getInstance().noHitAttack(_loc24_,_loc14_,_loc18_);
            _loc21_++;
         }
         if(_loc31_ > 0)
         {
            SkillActControl.getInstance().setShootMissMsgArrive(_loc24_);
         }
         RoleControl.getInstance().updateMeUI(GameData.me.id);
      }
      
      public static function flyItemDisappear(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         RoleBulletControl.getInstance().removeBullet(_loc3_,_loc2_);
      }
      
      public static function removeBuff(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:uint = param1.readUnsignedInt();
         var _loc5_:Array = [];
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc6_-- > 0)
         {
            _loc5_.push(ByteArrayUtilsForRead.readInt(param1));
         }
         var _loc2_:BuffData = DataSkillControl.getInstance().readBuffCFG(_loc3_);
         BuffControl.getInstance().removeBuff(_loc4_,_loc2_.group,_loc5_);
      }
      
      public static function playBringBuff(param1:ByteArray) : void
      {
         var _loc10_:uint = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:uint = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc2_:uint = uint(param1.readShort());
         var _loc15_:Boolean = _loc4_ == GameData.me.id;
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc10_ = param1.readUnsignedInt();
            _loc8_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc7_ = 0;
            while(_loc7_ < _loc9_)
            {
               _loc12_ = param1.readInt();
               _loc7_++;
            }
            _loc5_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc13_ = 0;
            _loc14_ = 1;
            BuffControl.getInstance().addBuff(_loc10_,_loc4_,_loc13_,_loc14_,_loc8_,_loc5_,_loc3_,_loc11_);
            _loc6_++;
         }
      }
      
      public static function updateBuff(param1:ByteArray) : void
      {
         var _loc2_:IroleData = null;
         var _loc6_:AbsBuff = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:uint = param1.readUnsignedInt();
         var _loc5_:int = param1.readInt();
         if(_loc4_ > 0)
         {
            _loc2_ = GameData.g_playerList.getPlayer(_loc4_);
         }
         else
         {
            _loc2_ = GameData.g_monsterList.getMonster(_loc4_);
         }
         if(_loc2_ && _loc2_.buffContainer != null)
         {
            _loc6_ = _loc2_.buffContainer.getBuffById(_loc3_);
         }
         if(_loc6_)
         {
            switch(_loc5_ - 1)
            {
               case 0:
                  _loc6_.data.time = param1.readInt();
            }
         }
      }
      
      public static function deathFakeRelive(param1:ByteArray) : void
      {
         var _loc5_:PlayerData = null;
         _loc5_ = null;
         var _loc4_:Array = null;
         var _loc3_:SkillData = null;
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readShort();
         if(_loc7_ == 1)
         {
            GameData.g_deathFakeRelive = true;
            return;
         }
         if(_loc7_ == 2)
         {
            if(_loc6_ == GameData.me.id)
            {
               GameData.g_deathFakeRelive = true;
            }
            _loc5_ = GameData.g_playerList.getPlayer(_loc6_);
            if(_loc5_)
            {
               _loc5_.isDead = true;
               if(_loc5_.actID != 13)
               {
                  _loc5_.actID = 0;
                  _loc5_.actID = 13;
               }
            }
            return;
         }
         var _loc2_:int = param1.readInt();
         var _loc8_:SkillData = GameData.g_skillAll.getSkill(_loc2_);
         if(_loc6_ > 0)
         {
            _loc5_ = GameData.g_playerList.getPlayer(_loc6_);
         }
         if(_loc5_ && _loc5_.isDead)
         {
            _loc5_.setDead = false;
            if(_loc8_)
            {
               _loc5_.actID = _loc8_.attackActions[0];
            }
         }
         if(_loc6_ == GameData.me.id)
         {
            GameData.g_deathFakeRelive = false;
            _loc4_ = GameData.g_skillList.getValues();
            for each(_loc3_ in _loc4_)
            {
               if(_loc3_.boxid != 4 && _loc3_.boxid != 9 && _loc3_.boxid != 14)
               {
                  _loc3_.coolTime = 0;
               }
            }
         }
      }
      
      public static function bioBuffEnd(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readShort();
         var _loc4_:int = param1.readByte();
         var _loc5_:int = param1.readInt();
         BuffControl.getInstance().disperseBuff(_loc3_,_loc2_);
         RoleControl.getInstance().updateRoleProperty(_loc3_,_loc4_,_loc5_);
      }
      
      public static function playDisappear(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc2_:uint = uint(param1.readShort());
         var _loc5_:uint = 0;
         while(_loc5_ < _loc2_)
         {
            _loc3_ = param1.readShort();
            BuffControl.getInstance().disperseBuff(_loc4_,_loc3_);
            _loc5_++;
         }
      }
      
      public static function updateBuffMeToMe(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc2_:uint = 0;
         var _loc7_:int = 0;
         var _loc5_:uint = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         _loc6_ = param1.readInt();
         _loc2_ = uint(param1.readShort());
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc5_ = param1.readUnsignedInt();
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc9_ = 0;
            while(_loc9_ < _loc4_)
            {
               _loc8_ = param1.readInt();
               _loc9_++;
            }
            if(_loc6_ == GameData.g_id)
            {
               BuffControl.getInstance().addBuff(_loc5_,_loc6_,0,1,_loc3_);
            }
            _loc7_++;
         }
         if(_loc6_ == GameData.g_id)
         {
            RoleControl.getInstance().updateMeUI(_loc6_);
         }
      }
      
      public static function switchBuffAllToMe(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:uint = 0;
         var _loc6_:int = 0;
         var _loc11_:uint = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:uint = uint(param1.readShort());
         var _loc5_:uint = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            _loc2_ = uint(param1.readShort());
            _loc6_ = 0;
            while(_loc6_ < _loc2_)
            {
               _loc11_ = param1.readUnsignedInt();
               _loc9_ = param1.readInt();
               _loc10_ = param1.readInt();
               _loc8_ = 0;
               while(_loc8_ < _loc10_)
               {
                  _loc12_ = param1.readInt();
                  _loc8_++;
               }
               _loc7_ = param1.readInt();
               _loc13_ = 0;
               _loc14_ = 1;
               if(_loc4_ != GameData.g_id)
               {
                  BuffControl.getInstance().addBuff(_loc11_,_loc4_,_loc13_,_loc14_,_loc9_,0,0,_loc7_);
               }
               _loc6_++;
            }
            if(_loc4_ == GameData.g_id)
            {
               RoleControl.getInstance().updateMeUI(_loc4_);
            }
            _loc5_++;
         }
      }
      
      public static function updateNoviceBuffToOther(param1:ByteArray) : void
      {
         var _loc5_:uint = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = param1.readInt();
         var _loc2_:uint = uint(param1.readShort());
         var _loc7_:uint = 0;
         while(_loc7_ < _loc2_)
         {
            _loc5_ = param1.readUnsignedInt();
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc9_ = 0;
            while(_loc9_ < _loc4_)
            {
               _loc10_ = param1.readInt();
               _loc9_++;
            }
            _loc8_ = param1.readInt();
            _loc11_ = 0;
            _loc12_ = 0;
            BuffControl.getInstance().addBuff(_loc5_,_loc6_,_loc11_,_loc12_,_loc3_,0,0,_loc8_);
            _loc7_++;
         }
      }
      
      public static function monsterAttackPrepare(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc7_:int = param1.readShort();
         var _loc9_:int = param1.readShort();
         var _loc8_:int = param1.readShort();
         var _loc10_:int = param1.readByte();
         var _loc2_:int = param1.readByte();
         var _loc4_:int = param1.readShort();
         var _loc6_:int = param1.readShort();
         SkillActOtherRoleControl.getInstance().monsterPrepareSkill(_loc3_,_loc5_,_loc10_,_loc7_,_loc9_,_loc2_,_loc4_,_loc6_);
      }
      
      public static function spawnMonsters(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:MonsterData = null;
         var _loc4_:IroleData = null;
         var _loc8_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc6_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc7_ = GameData.g_monsterList.getMonster(_loc6_);
            _loc4_ = HitTestCampManage.getRoleById(_loc3_);
            if(_loc4_)
            {
               _loc7_.social = _loc4_.social;
            }
            else
            {
               _loc7_.social = 0;
            }
            _loc7_.masterId = _loc3_;
            HitTestCampManage.addRole(_loc7_);
            SummonMonsterControl.receiveSummonMonster(_loc7_);
            _loc8_++;
         }
         MapSwitchControl.getInstance().doSomethingAfterRecieveMonsterList(Global.g_sceneMonsterCount);
      }
      
      public static function monsterAttackPlayer(param1:ByteArray) : void
      {
         var _loc32_:int = 0;
         var _loc31_:int = 0;
         var _loc33_:int = 0;
         var _loc19_:int = 0;
         var _loc17_:int = 0;
         var _loc4_:int = 0;
         var _loc16_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc34_:Number = NaN;
         var _loc8_:IroleData = null;
         var _loc36_:RolePosData = null;
         var _loc11_:int = 0;
         var _loc21_:Point = null;
         var _loc7_:int = 0;
         var _loc27_:int = 0;
         var _loc29_:int = 0;
         var _loc28_:int = 0;
         var _loc35_:int = 0;
         var _loc40_:int = 0;
         var _loc3_:int = 0;
         var _loc18_:int = 0;
         var _loc24_:int = param1.readInt();
         var _loc26_:int = param1.readInt();
         var _loc12_:int = param1.readShort();
         var _loc6_:int = param1.readByte();
         var _loc39_:int = param1.readShort();
         var _loc37_:int = param1.readShort();
         var _loc9_:int = param1.readShort();
         var _loc13_:String = param1.readUTF();
         var _loc2_:Number = Math.floor(Number(_loc13_));
         var _loc14_:RolePosData = new RolePosData();
         _loc14_.x = _loc39_;
         _loc14_.y = _loc37_;
         _loc14_.h = _loc9_;
         var _loc25_:Array = [];
         var _loc38_:MonsterData = GameData.g_monsterList.getMonster(_loc24_);
         if(_loc38_ == null || Boolean(_loc38_.isDead))
         {
            return;
         }
         if(_loc38_)
         {
            if(_loc38_.m_isMove == true)
            {
               _loc38_.m_isMove = false;
            }
            _loc38_.x = _loc39_;
            _loc38_.y = _loc37_;
            _loc38_.panelDir = _loc6_;
         }
         SkillActOtherRoleControl.getInstance().monsterCaseSkill(_loc26_,_loc24_);
         var _loc20_:int = 0;
         var _loc15_:int = param1.readShort();
         if(_loc15_ > 0)
         {
            SkillActControl.getInstance().setDamageDelayMsgArrive(_loc24_,_loc26_);
         }
         if(_loc38_ && _loc38_.clientAI)
         {
            if(_loc15_ == 0)
            {
               if(_loc38_.classID != 1001198)
               {
                  _loc38_.monsetAIData.aiState = MonsterAI.AI_IDEL_STATE;
               }
            }
         }
         while(_loc20_ < _loc15_)
         {
            _loc32_ = param1.readInt();
            _loc31_ = param1.readShort();
            _loc33_ = param1.readShort();
            _loc19_ = param1.readShort();
            _loc17_ = param1.readByte();
            _loc4_ = param1.readInt();
            _loc16_ = param1.readInt();
            _loc5_ = param1.readByte();
            _loc10_ = param1.readByte();
            _loc34_ = Number(param1.readUTF());
            _loc34_ = Math.floor(_loc34_);
            _loc8_ = HitTestCampManage.getRoleById(_loc32_);
            _loc35_ = param1.readInt();
            _loc40_ = param1.readInt();
            if(_loc8_)
            {
               _loc31_ = _loc35_ - _loc8_.x;
               _loc33_ = _loc40_ - _loc8_.y;
            }
            _loc25_.push([_loc32_,_loc31_,_loc33_,_loc19_,_loc17_,_loc4_,_loc16_,_loc5_,_loc10_,_loc34_,_loc35_ - _loc31_,_loc40_ - _loc33_]);
            _loc20_++;
         }
         if(_loc38_)
         {
            _loc38_.pos.x = _loc39_;
            _loc38_.pos.y = _loc37_;
            _loc38_.pos.h = _loc9_;
            _loc38_.HP = _loc2_;
         }
         var _loc22_:int = 0;
         while(_loc22_ < _loc15_)
         {
            _loc18_ = int(_loc25_[_loc22_][0]);
            if(_loc18_ >= 0)
            {
               _loc8_ = GameData.g_playerList.getPlayer(int(_loc25_[_loc22_][0]));
               if(!_loc8_)
               {
                  _loc22_++;
                  continue;
               }
               _loc36_ = new RolePosData();
               _loc36_.x = int(_loc25_[_loc22_][1]);
               _loc36_.y = int(_loc25_[_loc22_][2]);
               _loc36_.h = int(_loc25_[_loc22_][3]);
               _loc11_ = int(_loc25_[_loc22_][4]);
               if(_loc11_ == 1)
               {
                  _loc21_ = new Point(int(_loc25_[_loc22_][5]),int(_loc25_[_loc22_][6]));
                  if(_loc18_ != _loc24_)
                  {
                     _loc3_ += _loc21_.x;
                  }
                  _loc7_ = int(_loc25_[_loc22_][7]);
                  _loc27_ = int(_loc25_[_loc22_][8]);
                  AttackControl.getInstance().monsterAttackPlayer(_loc25_[_loc22_][9],_loc12_,_loc24_,_loc6_,_loc14_,_loc8_.id,_loc36_,_loc21_,_loc7_,_loc27_,_loc26_);
               }
            }
            else
            {
               _loc36_ = new RolePosData();
               _loc36_.x = int(_loc25_[_loc22_][1]);
               _loc36_.y = int(_loc25_[_loc22_][2]);
               _loc36_.h = int(_loc25_[_loc22_][3]);
               _loc11_ = int(_loc25_[_loc22_][4]);
               if(_loc11_ == 1)
               {
                  _loc21_ = new Point(int(_loc25_[_loc22_][5]),int(_loc25_[_loc22_][6]));
                  if(_loc18_ != _loc24_)
                  {
                     _loc3_ += _loc21_.x;
                  }
                  _loc7_ = int(_loc25_[_loc22_][7]);
                  _loc27_ = int(_loc25_[_loc22_][8]);
                  AttackControl.getInstance().monsterAttackMonster(0,int(_loc25_[_loc22_][9]),_loc26_,_loc24_,_loc6_,_loc18_,_loc36_,_loc21_,_loc7_,_loc27_,_loc25_[_loc22_][10],_loc25_[_loc22_][11]);
               }
            }
            _loc22_++;
         }
         if(_loc38_ && _loc38_.social == GameData.me.social)
         {
            PassControl.getInstance().addRoleDamage(_loc38_,_loc3_);
         }
         var _loc30_:int = param1.readShort();
         var _loc23_:int = 0;
         while(_loc23_ < _loc30_)
         {
            _loc29_ = param1.readInt();
            _loc28_ = param1.readByte();
            AttackControl.getInstance().noBefallAttack(_loc24_,_loc29_,_loc28_);
            _loc23_++;
         }
      }
      
      public static function sceneItemAttackPlayer(param1:ByteArray) : void
      {
         var _loc28_:int = 0;
         var _loc27_:int = 0;
         var _loc29_:int = 0;
         var _loc16_:int = 0;
         var _loc15_:int = 0;
         var _loc3_:int = 0;
         var _loc14_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc30_:int = 0;
         var _loc7_:PlayerData = null;
         var _loc32_:RolePosData = null;
         var _loc23_:int = 0;
         var _loc18_:Point = null;
         var _loc6_:int = 0;
         var _loc24_:int = 0;
         var _loc26_:int = 0;
         var _loc25_:int = 0;
         var _loc31_:int = 0;
         var _loc35_:int = 0;
         var _loc20_:int = param1.readInt();
         var _loc22_:int = param1.readInt();
         var _loc11_:int = param1.readShort();
         var _loc5_:int = param1.readByte();
         var _loc34_:int = param1.readShort();
         var _loc33_:int = param1.readShort();
         var _loc8_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc12_:RolePosData = new RolePosData();
         _loc12_.x = _loc34_;
         _loc12_.y = _loc33_;
         _loc12_.h = _loc8_;
         var _loc21_:Array = [];
         var _loc10_:SceneItemData = GameData.g_sceneItemDataList.getValue(_loc20_);
         SkillActOtherRoleControl.getInstance().sceneItemCaseSkill(_loc22_,_loc20_);
         var _loc17_:int = 0;
         var _loc13_:int = param1.readShort();
         while(_loc17_ < _loc13_)
         {
            _loc28_ = param1.readInt();
            _loc27_ = param1.readShort();
            _loc29_ = param1.readShort();
            _loc16_ = param1.readShort();
            _loc15_ = param1.readByte();
            _loc3_ = param1.readInt();
            _loc14_ = param1.readInt();
            _loc4_ = param1.readByte();
            _loc9_ = param1.readByte();
            _loc30_ = param1.readInt();
            _loc7_ = GameData.g_playerList.getPlayer(_loc28_);
            _loc31_ = param1.readInt();
            _loc35_ = param1.readInt();
            _loc27_ = _loc31_ - _loc7_.x;
            _loc29_ = _loc35_ - _loc7_.y;
            _loc21_.push([_loc28_,_loc27_,_loc29_,_loc16_,_loc15_,_loc3_,_loc14_,_loc4_,_loc9_,_loc30_]);
            _loc17_++;
         }
         var _loc19_:int = 0;
         while(_loc19_ < _loc13_)
         {
            _loc7_ = GameData.g_playerList.getPlayer(int(_loc21_[_loc19_][0]));
            _loc32_ = new RolePosData();
            _loc32_.x = int(_loc21_[_loc19_][1]);
            _loc32_.y = int(_loc21_[_loc19_][2]);
            _loc32_.h = int(_loc21_[_loc19_][3]);
            _loc23_ = int(_loc21_[_loc19_][4]);
            if(_loc23_ == 1)
            {
               _loc18_ = new Point(int(_loc21_[_loc19_][5]),int(_loc21_[_loc19_][6]));
               _loc6_ = int(_loc21_[_loc19_][7]);
               _loc24_ = int(_loc21_[_loc19_][8]);
               AttackControl.getInstance().monsterAttackPlayer(_loc21_[_loc19_][9],_loc11_,_loc20_,_loc5_,_loc12_,_loc7_.id,_loc32_,_loc18_,_loc6_,_loc24_,_loc22_);
            }
            _loc19_++;
         }
      }
      
      public static function onPlayerDead(param1:ByteArray) : void
      {
         var _loc3_:PlayerData = null;
         var _loc2_:int = param1.readInt();
         _loc3_ = GameData.g_playerList.getPlayer(_loc2_);
         if(_loc3_)
         {
            _loc3_.isDead = true;
            _loc3_.HP = 0;
            RoleInfoManager.updateRole(_loc3_);
         }
      }
      
      public static function onPlayerReLive(param1:ByteArray) : void
      {
         var _loc3_:PlayerData = null;
         var _loc2_:int = param1.readInt();
         _loc3_ = GameData.g_playerList.getPlayer(_loc2_);
         if(_loc3_)
         {
            _loc3_.isDead = false;
            _loc3_.addHurtTime = 0;
            RoleInfoManager.updateRole(_loc3_);
            if(_loc2_ == GameData.me.id)
            {
               if(PassControl.getInstance().cachePassData)
               {
                  PassControl.getInstance().cachePassData.reliveCount = PassControl.getInstance().cachePassData.reliveCount + 1;
               }
            }
         }
         GameData.g_deathFakeRelive = false;
      }
      
      public static function onDebugMove(param1:ByteArray) : void
      {
         var _loc2_:* = null;
         if(staticCFG.debugMode != 1)
         {
            return;
         }
      }
      
      public static function onDebugAI(param1:ByteArray) : void
      {
         var _loc4_:* = null;
      }
   }
}

