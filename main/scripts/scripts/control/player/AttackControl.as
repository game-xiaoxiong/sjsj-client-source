package control.player
{
   import control.MessageControl;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.buff.server.BuffDamageDelay;
   import control.data.DataMonsterControl;
   import control.data.DataSkillControl;
   import control.effect.EffectControl;
   import control.effect.HitEffectControl;
   import control.hurt.HurtActControl;
   import control.player.me.SkillMeActControl;
   import control.sceneAnimation.SceneAnimationControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.RoleData;
   import data.SceneItemData;
   import data.SceneItemStateData;
   import data.ShootData;
   import data.baseData.RolePosData;
   import data.boss.BigBossControl;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import debuge.DebugeManage;
   import flash.geom.Point;
   import render.IRenderItem;
   import render.effect.particle.EmiterBucket;
   import render.effect.particle.IEmiter;
   import render.role.Monster;
   import soundPlayer.EffectSoundControl;
   import ui.log.LogManager;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   
   public class AttackControl
   {
      
      private static var g_instance:AttackControl;
      
      public function AttackControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : AttackControl
      {
         if(g_instance == null)
         {
            g_instance = new AttackControl();
         }
         return g_instance;
      }
      
      public function playerAttackSceneItem(param1:SceneItemStateData, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:ShootData = null;
         var _loc11_:SkillData = null;
         var _loc10_:IEmiter = null;
         var _loc7_:int = 0;
         var _loc8_:SceneItemData = GameData.g_sceneItemDataList.getValue(param1.gid);
         var _loc12_:IRenderItem = RoleSceneItemControl.getInstance().getSceneItem(param1.gid);
         if(!_loc12_ || !_loc8_)
         {
            return;
         }
         VibrateControl.getInstance().addVibrateByCFGID(-1,_loc12_.self,1,0);
         var _loc9_:IroleData = HitTestCampManage.getRoleById(param5);
         if(_loc8_)
         {
            if(param4 == 2)
            {
               _loc6_ = GameData.g_shootList.getShoot(param2);
               if(_loc6_)
               {
                  _loc6_.hittedAnyTarget = true;
                  HitEffectControl.addHitEffect(_loc6_.hurtEffect,_loc8_,_loc9_);
               }
            }
            else
            {
               _loc11_ = GameData.g_skillAll.getSkill(param2);
               _loc7_ = int(_loc11_.hurtEffect);
               if(_loc9_ && _loc9_.id > 0 && _loc11_.getSkinHurtEffect((_loc9_ as PlayerData).skinItem) > 0)
               {
                  _loc7_ = int(_loc11_.getSkinHurtEffect((_loc9_ as PlayerData).skinItem));
               }
               HitEffectControl.addHitEffect(_loc11_.hurtEffect,_loc8_,_loc9_);
            }
            EffectSoundControl.getInstance().addNormalHit();
            if(param1.hp <= 0)
            {
               HitTestCampManage.removeRole(_loc8_);
               _loc10_ = new EmiterBucket(param3,_loc12_,_loc12_.self,4,3,-1,TweenControl.getInstance());
               TweenControl.getInstance().addTween(_loc10_);
               _loc12_.destroy();
               RoleSceneItemControl.getInstance().setItemBlockGrid(_loc8_,0);
               _loc8_.isDead = true;
               _loc8_.HP = 0;
            }
            else
            {
               RoleSceneItemControl.getInstance().updateSceneItemState(param1);
            }
         }
      }
      
      public function flyItemHit(param1:int, param2:Number, param3:int, param4:int, param5:int, param6:Number, param7:Number, param8:Number, param9:Number, param10:Number, param11:int, param12:int, param13:int = 0, param14:int = 0, param15:Array = null) : void
      {
         var _loc22_:IroleData = null;
         var _loc16_:HurtData = null;
         var _loc19_:Number = NaN;
         var _loc18_:MonsterInfo = null;
         var _loc20_:Monster = null;
         var _loc17_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:SkillData = null;
         var _loc21_:ShootData = GameData.g_shootList.getShoot(param4);
         if(!_loc21_)
         {
            return;
         }
         if(param5 > 0)
         {
            _loc22_ = GameData.g_playerList.getPlayer(param5);
         }
         else
         {
            _loc22_ = GameData.g_monsterList.getMonster(param5);
         }
         if(_loc22_)
         {
            _loc16_ = new HurtData();
            _loc16_.m_attackerDir = _loc21_.dir;
            _loc16_.m_crit = param12;
            _loc16_.activeType = param13;
            _loc16_.isRestraint = param14;
            _loc16_.m_hurterID = param5;
            _loc16_.m_hurterHP = param9;
            _loc16_.hurterXMove = param6;
            _loc16_.m_hurterYMove = param7;
            _loc16_.m_hurterHMove = param8;
            if(param15[0] > 0)
            {
               _loc16_.moveTime2 = param15[0];
            }
            if(param15[1] > 0 || param15[2] > 0 || param15[3] > 0)
            {
               _loc16_.checkHitBlock = true;
               _loc16_.checkHitBlockMove[0] = param15[1];
               _loc16_.checkHitBlockMove[1] = param15[2];
               _loc16_.checkHitBlockMove[2] = param15[3];
            }
            if(DebugeManage.isDebugPanelVisible())
            {
               if(_loc21_ && param2 > 0)
               {
                  _loc16_.hurterXMove = _loc21_.hurtMoveLens[0] * _loc21_.dir;
                  trace("服务器发过来的X轴距离是:",param6," 配置表实际上是:",_loc16_.hurterXMove);
                  _loc16_.m_hurterYMove = _loc21_.hurtMoveLens[1];
                  _loc16_.m_hurterHMove = _loc21_.hurtMoveLens[2];
               }
            }
            _loc16_.m_hurterMP = param10;
            _loc16_.m_hurterAction = param11;
            _loc16_.m_attackerID = param3;
            _loc16_.m_finalHP = param2;
            _loc16_.m_isAllDeadID = param1;
            _loc19_ = _loc22_.HP - param9;
            _loc21_.hittedAnyTarget = true;
            _loc21_.hitDelayTime = 0;
            if(_loc22_.buffContainer && _loc22_.buffContainer.lockHPAdd().y > 0)
            {
               _loc19_ = param2;
            }
            if(_loc19_ <= 0 && param2 > 0)
            {
               _loc19_ = param2;
            }
            if(_loc19_ <= 0)
            {
               _loc16_.m_hurterAction = 10;
               _loc22_.isDead = true;
            }
            _loc22_.HP = _loc19_;
            _loc22_.MP -= param10;
            if(param2 <= 0)
            {
               if(param5 < 0)
               {
                  switch(int((_loc18_ = DataMonsterControl.getInstance().getMonInfo(MonsterData(_loc22_).classID)).monType) - 1)
                  {
                     case 0:
                     case 1:
                        BigBossControl.getInstance().removeBossFromDisplayList(MonsterData(_loc22_),_loc18_);
                        break;
                     default:
                        EffectControl.getInstance().addMonsterDeathEffect(_loc22_);
                        _loc20_ = RoleMonsterControl.getInstance().getMonster(param5) as Monster;
                        if(_loc20_ != null)
                        {
                           _loc20_.onDeath();
                        }
                  }
               }
               BuffControl.getInstance().removeRoleBuffContainer(_loc22_);
            }
            else if(param5 < 0)
            {
               switch(int((_loc18_ = DataMonsterControl.getInstance().getMonInfo(MonsterData(_loc22_).classID)).monType) - 1)
               {
                  case 0:
                  case 1:
                     BigBossControl.getInstance().showAttacked(_loc18_.classId);
               }
            }
            if(param2 <= 0)
            {
               _loc16_.m_hurterAction = 10;
               HurtActControl.getInstance().addBulletHurtData(_loc16_,_loc22_,_loc21_);
            }
            else
            {
               if(_loc21_.hitTurnDir && _loc22_.id == GameData.me.id)
               {
                  _loc22_.panelDir = -_loc22_.panelDir;
                  MessageControl.getInstance().sendMeMoveCMD();
               }
               HurtActControl.getInstance().addBulletHurtData(_loc16_,_loc22_,_loc21_);
            }
            RoleControl.getInstance().updateOtherPlayerFace(_loc16_.m_hurterID,_loc16_.m_attackerID);
            if(GameData.me.id == param3)
            {
               _loc17_ = 0;
               while(_loc17_ < GameData.g_nextSkillShoot.length)
               {
                  _loc23_ = int(GameData.g_nextSkillShoot[_loc17_].length);
                  if(GameData.g_nextSkillShoot[_loc17_].indexOf(_loc21_.shootid) >= 0)
                  {
                     _loc24_ = DataSkillControl.getInstance().readSimpleSkill(GameData.g_nextSkillShoot[_loc17_][_loc23_ - 1]);
                     SkillMeActControl.getInstance().setSkillLockTimeNewFromOther(_loc24_);
                     GameData.g_nextSkillShoot.splice(_loc17_,1);
                     break;
                  }
                  _loc17_++;
               }
            }
         }
      }
      
      public function playerAttackPlayer(param1:Number, param2:int, param3:int, param4:int, param5:int, param6:RolePosData, param7:Point, param8:int, param9:int) : void
      {
         var _loc10_:HurtData = null;
         var _loc12_:int = 0;
         var _loc11_:PlayerData = GameData.g_playerList.getPlayer(param2);
         var _loc13_:PlayerData = GameData.g_playerList.getPlayer(param5);
         var _loc14_:SkillData = DataSkillControl.getInstance().readSimpleSkill(param3);
         if(_loc13_ && _loc14_)
         {
            _loc10_ = new HurtData();
            _loc10_.m_attackerDir = param4;
            _loc10_.m_attackerID = param2;
            _loc10_.m_crit = param9;
            _loc10_.m_skillID = param3;
            _loc10_.m_hurterID = param5;
            _loc10_.m_hurterAction = param8;
            _loc10_.m_hurterHP = param7.x;
            _loc10_.m_hurterMP = param7.y;
            _loc10_.hurterXMove = param6.x;
            _loc10_.m_hurterYMove = param6.y;
            _loc10_.m_hurterHMove = param6.h;
            if(param6.moveTime2 > 0)
            {
               _loc10_.moveTime2 = param6.moveTime2;
            }
            _loc10_.checkHitBlock = param6.checkHitBlock;
            _loc10_.checkHitBlockMove = param6.checkHitBlockMove;
            _loc10_.m_finalHP = param1;
            _loc12_ = _loc13_.HP - param7.x;
            if(_loc13_.buffContainer && _loc13_.buffContainer.lockHPAdd().y > 0)
            {
               _loc12_ = param1;
            }
            if(_loc12_ <= 0 && param1 > 0)
            {
               _loc12_ = param1;
            }
            if(_loc12_ <= 0)
            {
               _loc10_.m_hurterAction = 10;
               _loc13_.isDead = true;
            }
            _loc13_.HP = _loc12_;
            _loc13_.MP -= param7.y;
            if(param1 <= 0)
            {
               BuffControl.getInstance().removeRoleBuffContainer(_loc13_);
            }
            HurtActControl.getInstance().addHurtData(_loc10_,_loc14_,_loc13_,0);
            RoleControl.getInstance().updateOtherPlayerFace(_loc10_.m_hurterID,_loc10_.m_attackerID);
            if(GameData.me.id == param2 && _loc14_.nextSkillCtrlType == 3)
            {
               SkillMeActControl.getInstance().setSkillLockTimeNewFromOther(_loc14_);
            }
         }
      }
      
      public function monsterAttackPlayer(param1:Number, param2:int, param3:int, param4:int, param5:RolePosData, param6:int, param7:RolePosData, param8:Point, param9:int, param10:int, param11:int) : void
      {
         var _loc12_:HurtData = null;
         var _loc13_:Number = NaN;
         var _loc16_:MonsterData = GameData.g_monsterList.getMonster(param3);
         var _loc14_:PlayerData = GameData.g_playerList.getPlayer(param6);
         var _loc15_:SkillData = DataSkillControl.getInstance().readSimpleSkill(param11);
         if(_loc16_.isDead)
         {
            return;
         }
         if(_loc14_)
         {
            _loc12_ = new HurtData();
            _loc12_.m_attackerID = param3;
            _loc12_.m_attackerAction = param2;
            _loc12_.m_attackerDir = param4;
            _loc12_.m_skillID = param11;
            _loc12_.hurterXMove = param7.x;
            _loc12_.m_hurterYMove = param7.y;
            _loc12_.m_hurterHMove = param7.h;
            _loc12_.m_hurterHP = param8.x;
            _loc12_.m_hurterMP = param8.y;
            _loc12_.m_crit = param10;
            _loc12_.m_hurterID = param6;
            _loc12_.m_hurterAction = param9;
            _loc12_.m_finalHP = param1;
            _loc13_ = _loc14_.HP - param8.x;
            if(_loc13_ <= 0 && param1 > 0)
            {
               _loc13_ = param1;
            }
            if(_loc14_.buffContainer && _loc14_.buffContainer.lockHPAdd().y > 0)
            {
               _loc13_ = param1;
            }
            if(_loc13_ <= 0)
            {
               _loc12_.m_hurterAction = 10;
               _loc14_.isDead = true;
            }
            _loc14_.HP = _loc13_;
            _loc14_.MP -= param8.y;
            if(param1 <= 0)
            {
               BuffControl.getInstance().removeRoleBuffContainer(_loc14_);
            }
            HurtActControl.getInstance().addHurtData(_loc12_,_loc15_,_loc14_,0);
            RoleControl.getInstance().updateMeUI(_loc12_.m_hurterID);
            if(_loc12_.m_hurterID == GameData.me.id)
            {
               RoleControl.getInstance().updateOtherPlayerFace(_loc12_.m_attackerID,_loc12_.m_attackerID);
            }
            if(_loc12_.m_hurterHMove == 0)
            {
               if(_loc12_.m_hurterAction != -1)
               {
                  ActionControl.getInstance().forceRemoveJumpUpAndDown(_loc14_);
                  _loc14_.h = 0;
               }
            }
            SkillActControl.getInstance().setDamageDelayMsgArrive(param3,param11);
         }
      }
      
      public function playerAttackMonster(param1:int, param2:Number, param3:int, param4:int, param5:int, param6:int, param7:RolePosData, param8:Point, param9:int, param10:int, param11:int, param12:int) : void
      {
         var _loc18_:HurtData = null;
         var _loc17_:SkillData = null;
         var _loc14_:Array = null;
         var _loc26_:Array = null;
         var _loc22_:BuffDamageDelay = null;
         var _loc19_:int = 0;
         var _loc20_:MonsterInfo = null;
         var _loc21_:Monster = null;
         var _loc13_:Number = NaN;
         var _loc23_:SkillData = null;
         var _loc15_:Monster = null;
         var _loc16_:PlayerData = GameData.g_playerList.getPlayer(param4);
         var _loc25_:MonsterData = GameData.g_monsterList.getMonster(param6);
         var _loc24_:SkillData = DataSkillControl.getInstance().readSimpleSkill(param3);
         if(!_loc25_ || Boolean(_loc25_.isDead))
         {
            PromptControl.getInstance().debugText("playerAttackMonster中怪物不存在，怪物ID[" + param6 + "]");
            return;
         }
         if(!_loc16_)
         {
            return;
         }
         if(_loc25_ && _loc24_)
         {
            _loc17_ = null;
            if(_loc16_.buffContainer && _loc16_.buffContainer.damageDelay() && !DebugeManage.isDebugPanelVisible())
            {
               _loc17_ = _loc24_.clone();
               _loc14_ = _loc16_.buffContainer.getBuffByType(27);
               if(_loc14_.length > 0)
               {
                  _loc26_ = [];
                  _loc22_ = _loc14_[0] as BuffDamageDelay;
                  _loc19_ = 1;
                  while(_loc19_ < _loc22_.data.values.length)
                  {
                     _loc26_[_loc19_ - 1] = _loc22_.data.values[_loc19_];
                     _loc19_++;
                  }
                  _loc17_.damageDelay = _loc26_;
               }
               _loc24_ = _loc17_;
            }
            _loc20_ = DataMonsterControl.getInstance().getMonInfo(_loc25_.classID);
            if(_loc20_.monType == 0)
            {
               _loc25_.x = param11;
               _loc25_.y = param12;
               if(_loc25_.HP == _loc25_.maxHP)
               {
                  _loc21_ = RoleMonsterControl.getInstance().getMonster(param6) as Monster;
                  if(_loc21_ != null)
                  {
                     _loc21_.sayBeHit();
                  }
               }
            }
            else
            {
               BigBossControl.getInstance().showAttacked(_loc20_.classId);
            }
            _loc13_ = _loc25_.HP - param8.x;
            _loc25_.MP -= param8.y;
            _loc18_ = new HurtData();
            _loc18_.m_attackerDir = param5;
            _loc18_.m_attackerID = param4;
            _loc18_.m_crit = param10;
            _loc18_.m_skillID = param3;
            _loc18_.m_isAllDeadID = param1;
            _loc18_.m_hurterID = param6;
            _loc18_.m_hurterAction = param9;
            _loc18_.m_hurterHP = param8.x;
            _loc18_.m_hurterMP = param8.y;
            if(DebugeManage.isDebugPanelVisible())
            {
               _loc23_ = GameData.g_skillList.getSkill(param3);
               if(_loc23_ && param2 > 0)
               {
                  _loc18_.hurterXMove = _loc23_.hurtMoveLens[0] * _loc16_.panelDir;
                  _loc18_.m_hurterYMove = _loc23_.hurtMoveLens[1];
                  _loc18_.m_hurterHMove = _loc23_.hurtMoveLens[2];
               }
               else
               {
                  _loc18_.hurterXMove = param7.x;
                  _loc18_.m_hurterYMove = param7.y;
                  _loc18_.m_hurterHMove = param7.h;
               }
            }
            else
            {
               _loc18_.hurterXMove = param7.x;
               _loc18_.m_hurterYMove = param7.y;
               _loc18_.m_hurterHMove = param7.h;
               if(param7.moveTime2 > 0)
               {
                  _loc18_.moveTime2 = param7.moveTime2;
               }
               _loc18_.checkHitBlock = param7.checkHitBlock;
               _loc18_.checkHitBlockMove = param7.checkHitBlockMove;
            }
            _loc18_.m_finalHP = param2;
            if(_loc25_.buffContainer && _loc25_.buffContainer.lockHPAdd().y > 0)
            {
               _loc13_ = param2;
            }
            if(_loc25_.HP <= 0 && param2 > 0)
            {
               _loc13_ = param2;
            }
            _loc13_ = param2;
            if(_loc13_ <= 0)
            {
               trace("玩家攻击怪物,导致怪物死亡");
               _loc18_.m_hurterAction = 10;
               _loc25_.isDead = true;
            }
            _loc25_.HP = _loc13_;
            _loc25_.MP -= param8.y;
            if(param2 <= 0)
            {
               switch(int(_loc20_.monType) - 1)
               {
                  case 0:
                  case 1:
                     BigBossControl.getInstance().removeBossFromDisplayList(_loc25_,_loc20_);
                     break;
                  default:
                     _loc15_ = RoleMonsterControl.getInstance().getMonster(param6) as Monster;
                     if(_loc15_ != null)
                     {
                        _loc15_.onDeath();
                     }
               }
            }
            HurtActControl.getInstance().addHurtData(_loc18_,_loc24_,_loc25_,0);
            RoleControl.getInstance().updateOtherPlayerFace(_loc18_.m_hurterID,_loc18_.m_attackerID);
            if(GameData.me.id == param4 && _loc24_.nextSkillCtrlType == 3)
            {
               SkillMeActControl.getInstance().setSkillLockTimeNewFromOther(_loc24_);
            }
         }
      }
      
      public function monsterAttackMonster(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:RolePosData, param8:Point, param9:int, param10:int, param11:int, param12:int) : void
      {
         var _loc13_:HurtData = null;
         var _loc21_:SkillData = null;
         var _loc16_:Array = null;
         var _loc23_:Array = null;
         var _loc19_:BuffDamageDelay = null;
         var _loc14_:int = 0;
         var _loc18_:Monster = null;
         var _loc17_:Monster = null;
         var _loc15_:MonsterData = GameData.g_monsterList.getMonster(param4);
         var _loc22_:MonsterData = GameData.g_monsterList.getMonster(param6);
         var _loc20_:SkillData = DataSkillControl.getInstance().readSimpleSkill(param3);
         if(_loc22_.isDead)
         {
            return;
         }
         if(!_loc15_)
         {
            return;
         }
         if(_loc22_ && _loc20_)
         {
            _loc21_ = null;
            if(_loc15_.buffContainer && _loc15_.buffContainer.damageDelay() && !DebugeManage.isDebugPanelVisible())
            {
               _loc21_ = _loc20_.clone();
               _loc16_ = _loc15_.buffContainer.getBuffByType(27);
               if(_loc16_.length > 0)
               {
                  _loc23_ = [];
                  _loc19_ = _loc16_[0] as BuffDamageDelay;
                  _loc14_ = 1;
                  while(_loc14_ < _loc19_.data.values.length)
                  {
                     _loc23_[_loc14_ - 1] = _loc19_.data.values[_loc14_];
                     _loc14_++;
                  }
                  _loc21_.damageDelay = _loc23_;
               }
               _loc20_ = _loc21_;
            }
            _loc22_.x = param11;
            _loc22_.y = param12;
            if(_loc22_.HP == _loc22_.maxHP)
            {
               _loc18_ = RoleMonsterControl.getInstance().getMonster(param6) as Monster;
               if(_loc18_ != null)
               {
                  _loc18_.sayBeHit();
               }
            }
            _loc22_.HP -= param8.x;
            _loc22_.MP -= param8.y;
            _loc13_ = new HurtData();
            _loc13_.m_attackerDir = param5;
            _loc13_.m_attackerID = param4;
            _loc13_.m_crit = param10;
            _loc13_.m_skillID = param3;
            _loc13_.m_isAllDeadID = param1;
            _loc13_.m_hurterID = param6;
            _loc13_.m_hurterAction = param9;
            _loc13_.m_hurterHP = param8.x;
            _loc13_.m_hurterMP = param8.y;
            _loc13_.hurterXMove = param7.x;
            _loc13_.m_hurterYMove = param7.y;
            _loc13_.m_hurterHMove = param7.h;
            _loc13_.m_finalHP = param2;
            if(_loc22_.buffContainer && _loc22_.buffContainer.lockHPAdd().y > 0)
            {
               _loc22_.HP = param2;
            }
            if(_loc22_.HP <= 0 && param2 > 0)
            {
               _loc22_.HP = param2;
            }
            if(_loc22_.HP <= 0)
            {
               _loc13_.m_hurterAction = 10;
            }
            if(param2 <= 0)
            {
               _loc17_ = RoleMonsterControl.getInstance().getMonster(param6) as Monster;
               if(_loc17_ != null)
               {
                  _loc17_.onDeath();
               }
            }
            HurtActControl.getInstance().addHurtData(_loc13_,_loc20_,_loc22_,0);
            RoleControl.getInstance().updateOtherPlayerFace(_loc13_.m_hurterID,_loc13_.m_attackerID);
         }
      }
      
      public function killAllMonster(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:IroleData = null;
         SceneAnimationControl.getInstance().addSlowDown();
         for each(_loc4_ in GameData.g_monsterList.map.content)
         {
            if(_loc4_.id != param3)
            {
               this.killMonsterFly(param1,_loc4_);
            }
         }
         RoleMonsterControl.getInstance().clearMonsterData();
      }
      
      public function killMonsterFly(param1:int, param2:IroleData) : void
      {
         var _loc3_:HurtData = new HurtData();
         _loc3_.m_attackerDir = param2.panelDir * -1;
         _loc3_.m_attackerID = param1;
         _loc3_.m_hurterID = param2.id;
         _loc3_.m_hurterHP = 0;
         _loc3_.m_hurterMP = 0;
         _loc3_.hurterXMove = 200 * param2.panelDir * -1;
         _loc3_.m_hurterYMove = 0;
         _loc3_.m_hurterHMove = 150;
         _loc3_.m_finalHP = 0;
         _loc3_.m_hurterAction = 10;
         param2.HP = 0;
         BuffControl.getInstance().removeRoleBuffContainer(param2);
         HurtActControl.getInstance().addHurtData(_loc3_,null,param2,0);
      }
      
      public function killPlayerFly(param1:int, param2:IroleData, param3:int = -1) : void
      {
         var _loc4_:HurtData = new HurtData();
         _loc4_.m_attackerDir = param2.panelDir * -1;
         _loc4_.m_attackerID = param1;
         _loc4_.m_hurterID = param2.id;
         _loc4_.m_hurterHP = 0;
         _loc4_.m_hurterMP = 0;
         if(param3 == -1)
         {
            _loc4_.hurterXMove = 200 * param2.panelDir * -1;
         }
         else
         {
            _loc4_.hurterXMove = param3 - param2.x;
         }
         _loc4_.m_hurterYMove = 0;
         _loc4_.m_hurterHMove = 150;
         _loc4_.m_hurterAction = 10;
         param2.HP = 0;
         BuffControl.getInstance().removeRoleBuffContainer(param2);
         HurtActControl.getInstance().addHurtData(_loc4_,null,param2,0);
      }
      
      public function noBefallAttack(param1:int, param2:int, param3:int) : void
      {
         var _loc9_:int = 0;
         var _loc7_:IroleData = null;
         var _loc6_:int = param1;
         var _loc5_:int = param2;
         var _loc4_:int = param3;
         var _loc8_:Point = new Point();
         try
         {
            if(_loc5_ > 0)
            {
               _loc7_ = GameData.g_playerList.getPlayer(_loc5_);
            }
            else
            {
               _loc7_ = GameData.g_monsterList.getMonster(_loc5_);
            }
         }
         catch(err:Error)
         {
            LogManager.logTrace("打击对象！");
         }
         switch(_loc4_)
         {
            case -13:
               HitEffectControl.addHitEffect(1,_loc7_);
               break;
            case -9:
               HitEffectControl.addHitEffect(14,_loc7_);
         }
         if(_loc6_ == GameData.g_id)
         {
         }
      }
      
      public function attackFaill(param1:int, param2:int) : void
      {
         if(GameData.g_id == param1)
         {
            LogManager.logGameTip(param2);
         }
      }
      
      public function noHitAttack(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:RoleData = null;
         try
         {
            if(param2 > 0)
            {
               _loc4_ = GameData.g_playerList.getPlayer(param2);
            }
            else
            {
               _loc4_ = GameData.g_monsterList.getMonster(param2);
            }
         }
         catch(err:Error)
         {
            LogManager.logTrace("打击对象！");
         }
         if(_loc4_ == null)
         {
            return;
         }
         switch(param3 - -13)
         {
            case 0:
               HitEffectControl.addHitEffect(1,_loc4_);
               break;
            case 4:
               HitEffectControl.addHitEffect(14,_loc4_);
         }
      }
      
      public function playerEpiphqny(param1:int, param2:Point) : void
      {
         var _loc3_:PlayerData = GameData.g_playerList.getPlayer(param1);
         _loc3_.HP = param2.x;
         _loc3_.MP = param2.y;
         _loc3_.actID = 1;
         var _loc4_:IRenderItem = RolePlayerControl.getInstance().getPlayer(param1);
         if(_loc4_)
         {
            _loc4_.addEffect(15,-9,1,"ACT_movie");
         }
         RoleInfoManager.updateRole(_loc3_,_loc3_.id == GameData.g_id);
      }
   }
}

