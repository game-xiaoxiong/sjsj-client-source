package control.skill
{
   import control.MessageControl;
   import control.player.RoleBulletControl;
   import control.player.RolePlayerControl;
   import control.player.me.SkillMeActControl;
   import control.skill.state.StateSkillComplete;
   import data.GameData;
   import data.IDisplayData;
   import data.IroleData;
   import data.PlayerData;
   import data.ShootData;
   import data.skill.SkillData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.protocol.fight.Send;
   import newFunc.thousandTower.ThousandTowerControl;
   import render.IRenderItem;
   import render.role.Player;
   import utils.HashMap;
   import utils.HitTestMath;
   
   public class SkillHitTestControl
   {
      
      private static var g_instance:SkillHitTestControl;
      
      public function SkillHitTestControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : SkillHitTestControl
      {
         if(g_instance == null)
         {
            g_instance = new SkillHitTestControl();
         }
         return g_instance;
      }
      
      public function skillHitTestNow(param1:IroleData, param2:SkillData) : void
      {
         var _loc4_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:HashMap = null;
         var _loc3_:IroleData = null;
         var _loc5_:Array = [];
         if(param1.id > 0)
         {
            if(param2.targetType == 4)
            {
               param2.targetType = 2;
            }
         }
         else if(param2.targetType == 4)
         {
            param2.targetType = 3;
         }
         if(param2.type != 5)
         {
            if(param2.targetType == 3 || param2.targetType == 5)
            {
               _loc6_ = HitTestCampManage.getEnemyMap(param1.social);
               for each(_loc7_ in _loc6_)
               {
                  _loc5_ = _loc5_.concat(testSkillHurtRoles(_loc7_.content,param1,param2));
               }
            }
            if(param2.targetType == 1 && param2.attackType != 2)
            {
               _loc5_ = _loc5_.concat(testSkillHurtRoles(HitTestCampManage.getSelfContent(param1.id),param1,param2));
            }
            if(param2.targetType == 2 || param2.targetType == 5)
            {
               _loc5_ = _loc5_.concat(testSkillHurtRoles(HitTestCampManage.getCompanionMap(param1.social).content,param1,param2));
            }
            _loc4_ = testSkillHurtRoles(HitTestCampManage.getNeutralMap().content,param1,param2);
            if(_loc5_ && _loc5_.length > 0 || _loc4_.length > 0)
            {
               if(param2.attackSyncPos)
               {
                  MessageControl.getInstance().sendMeMoveCMD();
               }
               MessageControl.getInstance().sendSkillHitTestNowMsg(_loc5_,_loc4_,param1,param2);
            }
         }
         if(_loc5_.length > 0)
         {
            _loc3_ = HitTestCampManage.getRoleById(_loc5_[0][0]);
         }
      }
      
      public function bulletHitTestNowFrame(param1:ShootData) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:IRenderItem = null;
         var _loc6_:ShootData = null;
         _loc2_ = null;
         _loc5_ = null;
         _loc6_ = null;
         var _loc4_:Boolean = false;
         if(param1.hitType == 3 || param1.hitType == 5)
         {
            _loc3_ = HitTestCampManage.getEnemyMap(param1.social);
            if(param1.destoryFlyItem > 0)
            {
               _loc2_ = RoleBulletControl.getInstance().getEnemyBullet(_loc3_);
               for each(_loc6_ in _loc2_)
               {
                  _loc5_ = RoleBulletControl.getInstance().getBullet(_loc6_.id);
                  if(_loc5_)
                  {
                     if(param1.destoryFlyItem == _loc6_.destoryFilyItemType)
                     {
                        if(HitTestMath.testBulletCubeHit(_loc5_,param1))
                        {
                           Send.sendFlyItemAttackFlyItem(param1,_loc6_);
                        }
                     }
                  }
               }
            }
         }
         if(param1.destoryFlyItem == 3 || param1.destoryFlyItem >= 100)
         {
            _loc2_ = GameData.g_shootList.getValues();
            _loc4_ = false;
            for each(_loc6_ in _loc2_)
            {
               _loc5_ = RoleBulletControl.getInstance().getBullet(_loc6_.id);
               if(!(_loc5_ && _loc5_.self.parent && _loc6_.lifecycle > 0))
               {
                  continue;
               }
               if(!(param1.destoryFlyItem == _loc6_.destoryFilyItemType && param1.sendPlayerID == GameData.me.id))
               {
                  continue;
               }
               if(param1.destoryFlyItem >= 100)
               {
                  _loc4_ = HitTestMath.testBulletCubeHit2(_loc6_,param1);
               }
               else
               {
                  _loc4_ = HitTestMath.testBulletCubeHit(_loc5_,param1);
               }
               if(!_loc4_)
               {
                  continue;
               }
               switch(int(param1.destoryFlyItem) - 101)
               {
                  case 0:
                  case 5:
                  case 7:
                  case 8:
                  case 9:
                     Send.sendFlyItemAttackFlyItem(param1,_loc6_,1);
                     break;
                  default:
                     Send.sendFlyItemAttackFlyItem(param1,_loc6_);
               }
            }
         }
      }
      
      public function bulletHitTestNow(param1:ShootData) : void
      {
         var _loc6_:Array = null;
         var _loc7_:HashMap = null;
         var _loc3_:ISkillAct = null;
         var _loc8_:StateSkillComplete = null;
         if(param1.throwSubItem > 0)
         {
            MessageControl.getInstance().sendBulletWakeUpSubFlyItem(param1);
            return;
         }
         var _loc4_:Array = [];
         var _loc2_:int = 0;
         if(ThousandTowerControl.getInstance().checkThousandTowerIsPop())
         {
            _loc2_ = 1;
         }
         if(param1.hitType == 3 || param1.hitType == 5)
         {
            _loc6_ = HitTestCampManage.getEnemyMap(param1.social);
            for each(_loc7_ in _loc6_)
            {
               _loc4_ = _loc4_.concat(testBulletHitRoles(_loc7_.content,param1));
            }
         }
         if(param1.hitType == 4 || param1.hitType == 2 || param1.hitType == 5)
         {
            _loc4_ = _loc4_.concat(testBulletHitRoles(HitTestCampManage.getCompanionMap(param1.social).content,param1,_loc2_));
         }
         if(param1.hitType == 1)
         {
            _loc4_ = _loc4_.concat(testBulletHitRoles(HitTestCampManage.getSelfContent(param1.sendPlayerID),param1));
         }
         var _loc5_:Array = testBulletHitRoles(HitTestCampManage.getNeutralMap().content,param1);
         if(_loc4_ && _loc4_.length > 0 || _loc5_.length > 0)
         {
            if(param1.disappearMoed == 1)
            {
               param1.hittedAnyTarget = true;
               param1.hitDelayTime = 110;
            }
            param1.attacked = true;
            if(param1.attackOne == 1)
            {
               if(_loc4_.length > 1)
               {
                  _loc4_.length = 1;
               }
               if(_loc5_.length > 1)
               {
                  _loc5_.length = 1;
               }
            }
            if(param1)
            {
               if(param1.hitCompleteSkillId > 0)
               {
                  _loc3_ = SkillActControl.getInstance().getActSkill(GameData.me.id);
                  if(_loc3_)
                  {
                     _loc8_ = _loc3_.stateComplete as StateSkillComplete;
                     if(_loc8_ && _loc8_.checkSkill(param1.hitCompleteSkillId))
                     {
                        _loc8_.stateComplete();
                     }
                  }
               }
               else if(param1.hitAutoCastSkillId > 0)
               {
                  _loc3_ = SkillActControl.getInstance().getActSkill(GameData.me.id);
                  if(_loc3_ && _loc3_.skillData.id == param1.hitAutoCastSkillId)
                  {
                     _loc3_.doKeyDown = true;
                  }
               }
               else if(param1.hitNextBuff && param1.hitNextBuff.length > 0)
               {
                  _loc3_ = SkillActControl.getInstance().getActSkill(GameData.me.id);
                  if(_loc3_ && _loc3_.skillData.id == param1.hitNextBuff[0])
                  {
                     if(checkhitRoleArrBuff(_loc4_,param1))
                     {
                        _loc3_.doKeyDown = true;
                        SkillMeActControl.getInstance().castCurMoveSkill(new Point(param1.x,param1.y - param1.rangeY / 2));
                     }
                  }
               }
            }
            MessageControl.getInstance().sendBulletHitTestNowMsg(_loc4_,_loc5_,param1);
         }
      }
      
      private function checkhitRoleArrBuff(param1:Array, param2:ShootData) : Boolean
      {
         var _loc3_:IroleData = null;
         var _loc4_:Boolean = false;
         i = 0;
         while(i < param1.length)
         {
            k = 0;
            while(k < param1[i].length)
            {
               if(param1[i][k] > 0)
               {
                  _loc3_ = GameData.g_playerList.getPlayer(param1[i][k]);
               }
               else
               {
                  _loc3_ = GameData.g_monsterList.getMonster(param1[i][k]);
               }
               _loc4_ = false;
               j = 1;
               while(j < param2.hitNextBuff.length)
               {
                  if(SkillMeActControl.getInstance().checkBuff(param2.hitNextBuff[j],_loc3_))
                  {
                     trace("存在哪个buff",param2.hitNextBuff[j]);
                     return true;
                  }
                  j = Number(j) + 1;
               }
               k = Number(k) + 1;
            }
            i = Number(i) + 1;
         }
         return false;
      }
      
      private function testBulletHitRoles(param1:Dictionary, param2:ShootData, param3:int = 0) : Array
      {
         var _loc5_:IDisplayData = null;
         var _loc4_:Array = [];
         for each(_loc5_ in param1)
         {
            if(!_loc5_.isDead)
            {
               if(!(_loc5_ is IroleData && (_loc5_ as IroleData).actID == 12 && !param2.canHurtGround))
               {
                  if(!(_loc5_ is IroleData && (_loc5_ as IroleData).buffContainer != null && Boolean((_loc5_ as IroleData).buffContainer.blockHurtAct(null)) && param3 != 1 && !param2.canAtkUpBuff))
                  {
                     if(!(_loc5_ is PlayerData && (RolePlayerControl.getInstance().getPlayer((_loc5_ as PlayerData).id) as Player && (RolePlayerControl.getInstance().getPlayer((_loc5_ as PlayerData).id) as Player).checkWstiffFrame()) && param3 != 1))
                     {
                        if(bulletHitTest(_loc5_,param2))
                        {
                           if(_loc5_ is IroleData)
                           {
                              _loc4_.push([_loc5_.id,_loc5_.x,_loc5_.y,_loc5_.h,_loc5_.xRange,_loc5_.yRange,(_loc5_ as IroleData).actID]);
                           }
                           else
                           {
                              _loc4_.push([_loc5_.id,_loc5_.x,_loc5_.y,_loc5_.h,_loc5_.xRange,_loc5_.yRange,1]);
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc4_;
      }
      
      public function bulletHitTest(param1:IDisplayData, param2:ShootData) : Boolean
      {
         switch(int(param2.hitTestMode))
         {
            case 0:
               break;
            case 1:
               return HitTestMath.testBulletCube(param1,param2);
         }
         return false;
      }
      
      private function testSkillHurtRoles(param1:Dictionary, param2:IroleData, param3:SkillData) : Array
      {
         var _loc5_:IDisplayData = null;
         var _loc4_:Array = [];
         for each(_loc5_ in param1)
         {
            if(!(_loc5_ is IroleData && _loc5_.id == GameData.g_id))
            {
               if(!(_loc5_ is IroleData && (_loc5_ as IroleData).actID == 12 && !param3.canHitGround))
               {
                  if(!(_loc5_ is IroleData && (_loc5_ as IroleData).buffContainer != null && Boolean((_loc5_ as IroleData).buffContainer.blockHurtAct(null))))
                  {
                     if(!(_loc5_ is PlayerData && (RolePlayerControl.getInstance().getPlayer((_loc5_ as PlayerData).id) as Player).checkWstiffFrame()))
                     {
                        if(!_loc5_.isDead && skillHitTest(param2,_loc5_,param3))
                        {
                           if(_loc5_ is IroleData)
                           {
                              _loc4_.push([_loc5_.id,_loc5_.x,_loc5_.y,_loc5_.h,_loc5_.xRange,_loc5_.yRange,(_loc5_ as IroleData).actID]);
                           }
                           else
                           {
                              _loc4_.push([_loc5_.id,_loc5_.x,_loc5_.y,_loc5_.h,_loc5_.xRange,_loc5_.yRange,1]);
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc4_;
      }
      
      public function skillHitTest(param1:IroleData, param2:IDisplayData, param3:SkillData) : Boolean
      {
         switch(int(param3.hitTestMethod))
         {
            case 0:
               break;
            case 1:
               return HitTestMath.testSkillCube(param1,param2,param3);
            case 2:
               return HitTestMath.testSkillCircle(param1,param2,param3);
         }
         return false;
      }
   }
}

