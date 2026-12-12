package control.skill
{
   import control.KeyControl;
   import control.ai.MonsterActionControl;
   import control.ai.MonsterSkillAIManager;
   import control.data.DataMonsterControl;
   import control.map.MapGridControl;
   import control.map.astar.FindPathControl;
   import control.player.MoveAllPlayerControl;
   import control.player.me.SkillMeActControl;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.baseData.RolePosData;
   import data.map.MonsterInfo;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.protocol.game.Send;
   import utils.HashMap;
   
   public class SkillBehaviac
   {
      
      public static var mon_lastSkillId:int = 0;
      
      public static var mon_nextRunTime:int = 0;
      
      public static var mon_runCount:int = 0;
      
      public static var mon_curbehaviacActiveId:int = 0;
      
      private var nextX:int = 0;
      
      private var nextY:int = 0;
      
      private var lastKey:int = 0;
      
      public function SkillBehaviac()
      {
         super();
      }
      
      public static function onHandlerStringFunction(param1:String) : int
      {
         var _loc7_:MonsterData = null;
         var _loc2_:* = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         _loc2_ = undefined;
         if(param1 == null)
         {
            return undefined;
         }
         var _loc4_:Array = param1.split(":");
         var _loc5_:int = int(_loc4_[0]);
         var _loc6_:String = _loc4_[1];
         var _loc3_:Array = [];
         if(_loc4_[2] != null)
         {
            _loc3_ = _loc4_[2].split("|");
         }
         if(_loc5_ == 1)
         {
            return 0;
         }
         _loc7_ = GameData.g_monsterList.getMonster(_loc5_);
         if(mon_curbehaviacActiveId != _loc5_)
         {
            mon_curbehaviacActiveId = _loc5_;
            Send.monsterMove(_loc7_.id,int(_loc7_.x),int(_loc7_.y),int(_loc7_.h),_loc7_.dir,_loc7_.panelDir,_loc7_.actID,1);
         }
         switch(_loc6_)
         {
            case "castSkill":
               return monOnCastSkillFun(_loc7_,_loc3_);
            case "checkCastSkill":
               return monOnCheckCastSkill(_loc7_,_loc3_);
            case "jumpRun":
               return monOnJumpRun(_loc7_,_loc3_);
            case "findTarget":
               return monOnFindTargetFun(_loc7_,_loc3_);
            case "rangeHasTarget":
               return monOnRangeHasTarget(_loc7_,_loc3_);
            case "setNextUpdate":
               return monOnSetNextUpdate(_loc7_,_loc3_);
            case "setTarget":
               return monOnSetTarget(_loc7_,_loc3_);
            case "targetState":
               return monOnTargetState(_loc7_,_loc3_);
            case "hasBuff":
               return monOnTargetHasBuff(_loc7_,_loc3_);
            case "checkAttr":
               return monOnCheckAttr(_loc7_,_loc3_);
            default:
               return 0;
         }
      }
      
      private static function monOnJumpRun(param1:MonsterData, param2:Array) : int
      {
         var _loc14_:RolePosData = null;
         var _loc15_:int = 0;
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         _loc14_ = null;
         _loc14_ = null;
         _loc15_ = 0;
         _loc11_ = 0;
         _loc9_ = 0;
         _loc12_ = 0;
         _loc14_ = null;
         var _loc6_:int = int(param2[0]);
         if(param1.actID == 8 || param1.actID == 9 || param1.actID == 10 || param1.actID == 11 || param1.actID == 12)
         {
            return 0;
         }
         var _loc5_:int = 2;
         var _loc8_:int = 1;
         var _loc7_:Array = [200,20];
         var _loc10_:IroleData = onFindTargetBySocialAndType(_loc5_,_loc8_,param1);
         if(_loc10_ == null)
         {
            return 0;
         }
         if(param1.actID == 6)
         {
            MonsterActionControl.getInstance().startJumpDown(param1);
            return 2;
         }
         if(param1.h != 0)
         {
            return 2;
         }
         if(_loc6_ == 1)
         {
            if(Math.abs(_loc10_.x - param1.x) <= _loc7_[0] && Math.abs(_loc10_.y - param1.y) <= _loc7_[1])
            {
               _loc14_ = new RolePosData();
               _loc14_.x = param1.x;
               _loc14_.y = param1.y;
               param1.desPos = _loc14_;
               param1.jumpSpeedX = 0;
               return 1;
            }
            _loc15_ = _loc10_.x - param1.x > 0 ? 1 : -1;
            _loc11_ = _loc10_.x + _loc7_[0] * _loc15_;
            _loc9_ = _loc10_.y - param1.y > 0 ? 1 : -1;
            _loc12_ = _loc10_.y - Math.floor(_loc7_[1] * _loc9_ * Math.random()) / 2;
            param1.panelDir = _loc15_;
            _loc14_ = new RolePosData();
            _loc14_.x = _loc11_;
            _loc14_.y = _loc12_;
            param1.desPos = _loc14_;
            param1.actID = 2;
            if(Math.random() < 0.5)
            {
               param1.jumpSpeedX = param1.speedX * param1.panelDir;
               MonsterActionControl.getInstance().startJumpUp(param1);
            }
            return 2;
         }
         if(Math.abs(_loc10_.x - param1.x) > _loc7_[0] && Math.abs(_loc10_.y - param1.y) > _loc7_[1])
         {
            _loc14_ = new RolePosData();
            _loc14_.x = param1.x;
            _loc14_.y = param1.y;
            param1.desPos = _loc14_;
            param1.jumpSpeedX = 0;
            return 1;
         }
         _loc15_ = _loc10_.x - param1.x > 0 ? -1 : 1;
         _loc11_ = _loc10_.x + _loc7_[0] * _loc15_;
         _loc9_ = _loc10_.y - param1.y > 0 ? -1 : 1;
         _loc12_ = _loc10_.y - _loc7_[1];
         var _loc4_:Point = new Point(param1.x,param1.y);
         var _loc3_:Point = new Point(_loc11_,_loc12_);
         var _loc13_:Point = MapGridControl.getInstance().checkMoveEndValue(_loc4_,_loc15_,_loc3_);
         _loc11_ = _loc13_.x;
         _loc12_ = _loc13_.y;
         if(Math.abs(param1.x - _loc11_) < 100 && Math.abs(param1.y - _loc12_) < 50)
         {
            return 1;
         }
         _loc14_ = new RolePosData();
         param1.panelDir = _loc15_;
         _loc14_.x = param1.x;
         _loc14_.y = param1.y;
         if(Math.abs(_loc10_.x - param1.x) < _loc7_[0])
         {
            _loc14_.x = _loc11_;
         }
         if(Math.abs(_loc10_.y - param1.y) < _loc7_[1])
         {
            _loc14_.y = _loc12_;
         }
         param1.desPos = _loc14_;
         param1.actID = 2;
         if(Math.random() < 0.5 && Math.abs(param1.x - _loc11_) > 200)
         {
            param1.jumpSpeedX = param1.speedX * param1.panelDir;
            MonsterActionControl.getInstance().startJumpUp(param1);
         }
         return 2;
      }
      
      private static function getDistance(param1:IroleData, param2:IroleData) : Number
      {
         return Math.sqrt(Math.pow(param1.x - param2.x,2) + Math.pow(param1.y - param2.y,2));
      }
      
      private static function onFindTargetByDis(param1:Array, param2:int, param3:IroleData) : IroleData
      {
         var _loc4_:IroleData = null;
         var _loc7_:Dictionary = null;
         var _loc9_:Number = NaN;
         var _loc6_:Number = 999999;
         var _loc8_:Number = -1;
         for each(roleMap in param1)
         {
            _loc7_ = roleMap.content;
            for each(var _loc5_:IroleData in _loc7_)
            {
               if(!_loc5_.isDead)
               {
                  _loc9_ = getDistance(_loc5_,param3);
                  if(_loc9_ < _loc6_ && param2 == 1)
                  {
                     _loc4_ = _loc5_;
                     _loc6_ = _loc9_;
                  }
                  if(_loc9_ > _loc8_ && param2 == 2)
                  {
                     _loc4_ = _loc5_;
                     _loc8_ = _loc9_;
                  }
               }
            }
         }
         return _loc4_;
      }
      
      private static function onFindTargetByHp(param1:Array, param2:int, param3:IroleData) : IroleData
      {
         var _loc4_:IroleData = null;
         var _loc7_:Dictionary = null;
         var _loc9_:Number = NaN;
         var _loc6_:Number = 99999999999;
         var _loc8_:Number = -1;
         for each(roleMap in param1)
         {
            _loc7_ = roleMap.content;
            for each(var _loc5_:IroleData in _loc7_)
            {
               if(!_loc5_.isDead)
               {
                  _loc9_ = Number(_loc5_.HP);
                  if(_loc9_ < _loc6_ && param2 == 3)
                  {
                     _loc4_ = _loc5_;
                     _loc6_ = _loc9_;
                  }
                  if(_loc9_ > _loc8_ && param2 == 4)
                  {
                     _loc4_ = _loc5_;
                     _loc8_ = _loc9_;
                  }
               }
            }
         }
         return _loc4_;
      }
      
      private static function onFindTargetBySocialAndType(param1:int, param2:int, param3:MonsterData) : IroleData
      {
         var _loc6_:IroleData = null;
         var _loc5_:HashMap = null;
         var _loc4_:Array = [];
         if(param1 == 1)
         {
            _loc5_ = HitTestCampManage.getCompanionMap(param3.social);
            if(_loc5_)
            {
               _loc4_[0] = _loc5_;
            }
         }
         else if(param1 == 2)
         {
            _loc4_ = HitTestCampManage.getEnemyMap(param3.social);
         }
         else if(param1 == 3)
         {
            return param3;
         }
         switch(param2 - 1)
         {
            case 0:
               _loc6_ = onFindTargetByDis(_loc4_,param2,param3);
               break;
            case 1:
               _loc6_ = onFindTargetByDis(_loc4_,param2,param3);
               break;
            case 2:
               _loc6_ = onFindTargetByHp(_loc4_,param2,param3);
               break;
            case 3:
               _loc6_ = onFindTargetByHp(_loc4_,param2,param3);
               break;
            default:
               return undefined;
         }
         return _loc6_;
      }
      
      private static function monOnSetTarget(param1:MonsterData, param2:Array) : int
      {
         var _loc4_:* = null;
         var _loc3_:int = int(param2[0]);
         var _loc5_:int = int(param2[1]);
         param1.beClientAITarget = 0;
         var _loc6_:IroleData = onFindTargetBySocialAndType(_loc3_,_loc5_,param1);
         if(_loc6_ == null)
         {
            return 0;
         }
         param1.beClientAITarget = _loc6_.id;
         return 1;
      }
      
      private static function monOnTargetState(param1:MonsterData, param2:Array) : int
      {
         var _loc3_:IroleData = null;
         if(param1.beClientAITarget > 0)
         {
            _loc3_ = GameData.g_playerList.getPlayer(param1.beClientAITarget);
         }
         else
         {
            if(param1.beClientAITarget >= 0)
            {
               return 0;
            }
            _loc3_ = GameData.g_monsterList.getMonster(m_data.effectRoleID);
         }
         if(_loc3_ == null)
         {
            return 0;
         }
         var _loc4_:int;
         switch((_loc4_ = int(param2[0])) - 1)
         {
            case 0:
               if(_loc3_.h != 0)
               {
                  return 1;
               }
               break;
            case 1:
               if(param1.actID == 12)
               {
                  return 1;
               }
               break;
            default:
               return 0;
         }
         return 0;
      }
      
      private static function monOnTargetHasBuff(param1:MonsterData, param2:Array) : int
      {
         var _loc3_:IroleData = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         if(param1.beClientAITarget > 0)
         {
            _loc3_ = GameData.g_playerList.getPlayer(param1.beClientAITarget);
         }
         else
         {
            if(param1.beClientAITarget >= 0)
            {
               return 0;
            }
            _loc3_ = GameData.g_monsterList.getMonster(m_data.effectRoleID);
         }
         if(param2[0] != null)
         {
            _loc4_ = param2[0].split(",");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               if(SkillMeActControl.getInstance().checkBuff(_loc4_[_loc5_],_loc3_))
               {
                  return 1;
               }
               _loc5_++;
            }
         }
         return 0;
      }
      
      private static function getTargetAttr(param1:MonsterData, param2:int) : int
      {
         switch(param2 - 1)
         {
            case 0:
               return param1.HP;
            case 1:
               return param1.HP / param1.maxHP;
            default:
               return -1;
         }
      }
      
      private static function monOnCheckAttr(param1:MonsterData, param2:Array) : int
      {
         var _loc4_:int = int(param2[0]);
         var _loc3_:String = param2[1];
         var _loc5_:int = int(param2[2]);
         var _loc6_:Boolean = false;
         var _loc7_:int = getTargetAttr(GameData.me,_loc4_);
         if(_loc7_ < 0)
         {
            return 0;
         }
         switch(_loc3_)
         {
            case ">":
               _loc6_ = _loc7_ > _loc5_;
               break;
            case ">=":
               _loc6_ = _loc7_ >= _loc5_;
               break;
            case "=":
               _loc6_ = _loc7_ == _loc5_;
               break;
            case "<":
               _loc6_ = _loc7_ < _loc5_;
               break;
            case "<=":
               _loc6_ = _loc7_ <= _loc5_;
         }
         return _loc6_ ? 1 : 0;
      }
      
      private static function monOnSetNextUpdate(param1:MonsterData, param2:Array) : int
      {
         var _loc3_:int = int(param2[0]);
         if(mon_nextRunTime > 0)
         {
            mon_nextRunTime -= MoveAllPlayerControl.getInstance().mon_behaviacTreeTime;
            if(mon_nextRunTime <= 0)
            {
               mon_nextRunTime = 0;
               return 1;
            }
            return 2;
         }
         mon_nextRunTime = _loc3_;
         return 2;
      }
      
      private static function monOnFindTargetFun(param1:MonsterData, param2:Array) : int
      {
         var _loc7_:RolePosData = null;
         _loc7_ = null;
         if(param1.actID == 8 || param1.actID == 9 || param1.actID == 10 || param1.actID == 11 || param1.actID == 12)
         {
            return 0;
         }
         var _loc3_:Array = [];
         var _loc4_:int = int(param2[0]);
         var _loc9_:int = int(param2[1]);
         var _loc8_:Array = [300,20];
         if(param2[2] != null)
         {
            _loc8_ = param2[2].split(",");
         }
         var _loc11_:IroleData = onFindTargetBySocialAndType(_loc4_,_loc9_,param1);
         if(_loc11_ == null)
         {
            return 0;
         }
         if(Math.abs(_loc11_.x - param1.x) <= _loc8_[0] && Math.abs(_loc11_.y - param1.y) <= _loc8_[1])
         {
            _loc7_ = new RolePosData();
            _loc7_.x = param1.x;
            _loc7_.y = param1.y;
            param1.desPos = _loc7_;
            param1.actID = 1;
            return 1;
         }
         var _loc12_:int = _loc11_.x - param1.x > 0 ? 1 : -1;
         var _loc5_:int = _loc11_.x + _loc8_[0] * _loc12_;
         var _loc10_:int = _loc11_.y - param1.y > 0 ? 1 : -1;
         var _loc6_:int = _loc11_.y - Math.floor(_loc8_[1] * _loc10_ * Math.random()) / 2;
         param1.panelDir = _loc12_;
         _loc7_ = new RolePosData();
         _loc7_.x = _loc5_;
         _loc7_.y = _loc6_;
         param1.desPos = _loc7_;
         param1.actID = 2;
         return 2;
      }
      
      private static function monOnRangeHasTarget(param1:MonsterData, param2:Array) : int
      {
         var _loc4_:Array = null;
         var _loc7_:* = null;
         var _loc10_:HashMap = null;
         var _loc5_:Dictionary = null;
         var _loc11_:* = undefined;
         _loc5_ = null;
         _loc11_ = undefined;
         var _loc6_:int = int(param2[0]);
         var _loc9_:int = int(param2[1]);
         var _loc8_:int = int(param2[2]);
         if(_loc6_ == 1)
         {
            _loc10_ = HitTestCampManage.getCompanionMap(param1.social);
            _loc5_ = _loc10_.content;
            for each(var _loc3_:IroleData in _loc5_)
            {
               if(!_loc3_.isDead && Math.abs(param1.x - _loc3_.x) <= _loc9_ && Math.abs(param1.y - _loc3_.y) <= _loc8_)
               {
                  _loc11_ = _loc3_.x - param1.x > 0 ? 1 : -1;
                  param1.panelDir = _loc11_;
                  return 1;
               }
            }
         }
         else if(_loc6_ == 2)
         {
            _loc4_ = HitTestCampManage.getEnemyMap(param1.social);
            for each(roleMap in _loc4_)
            {
               _loc5_ = roleMap.content;
               for each(_loc3_ in _loc5_)
               {
                  if(!_loc3_.isDead && Math.abs(param1.x - _loc3_.x) <= _loc9_ && Math.abs(param1.y - _loc3_.y) <= _loc8_)
                  {
                     _loc11_ = _loc3_.x - param1.x > 0 ? 1 : -1;
                     param1.panelDir = _loc11_;
                     return 1;
                  }
               }
            }
         }
         return 0;
      }
      
      private static function monOnCastSkillFun(param1:MonsterData, param2:Array) : int
      {
         var _loc4_:ISkillAct = null;
         if(param1.actID == 8 || param1.actID == 9 || param1.actID == 10 || param1.actID == 11 || param1.actID == 12)
         {
            return 0;
         }
         var _loc3_:int = int(param2[0]);
         if(_loc3_ > 0 && mon_lastSkillId == _loc3_)
         {
            _loc4_ = SkillActControl.getInstance().getActSkill(param1.id);
            if(_loc4_)
            {
               return 2;
            }
            mon_lastSkillId = 0;
            return 1;
         }
         var _loc5_:* = GameData.g_skillAll.getSkill(_loc3_);
         if(_loc5_)
         {
            param1.actID = 1;
            Send.monsterMove(param1.id,int(param1.x),int(param1.y),int(param1.h),param1.dir,param1.panelDir,param1.actID);
            MonsterSkillAIManager.releaseSkill(_loc5_,param1);
         }
         mon_lastSkillId = _loc3_;
         return 2;
      }
      
      private static function monOnCheckCastSkill(param1:MonsterData, param2:Array) : int
      {
         var _loc3_:int = 0;
         var _loc5_:MonsterInfo = null;
         var _loc4_:int = 0;
         if(param1.actID == 1 || param1.actID == 2 || param1.actID == 3)
         {
            if(param1.curSkillID != 0)
            {
               return 0;
            }
            _loc3_ = int(param2[0]);
            _loc5_ = DataMonsterControl.getInstance().getMonInfo(param1.classID);
            if(_loc5_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc5_.skillDataList.length)
               {
                  _skillData = _loc5_.skillDataList[_loc4_];
                  if(_skillData && _skillData.id == _loc3_)
                  {
                     if(_skillData.coolTime == 0)
                     {
                        return 1;
                     }
                  }
                  _loc4_++;
               }
            }
         }
         return 0;
      }
      
      private static function onCheckKeyCode(param1:Array) : int
      {
         var _loc3_:int = int(param1[0]);
         var _loc4_:Array = SkillMeActControl.getInstance().getSkillArrByKeyCode(_loc3_);
         var _loc2_:Boolean = false;
         if(_loc4_ && _loc4_.length)
         {
            _loc2_ = Boolean(SkillMeActControl.getInstance().checkCastKeyDownSkill(_loc4_,_loc3_));
         }
         return _loc2_ ? 1 : 0;
      }
      
      private static function onCastKeySkillFun(param1:Array) : void
      {
         GameData.me.desPos = null;
         GameData.me.findPath = null;
         var _loc2_:int = int(param1[0]);
         KeyControl.doKeyDown(_loc2_);
         KeyControl.doKeyUp(_loc2_);
      }
      
      private static function onCastSkillFun(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
      }
      
      private static function onCheckCastSkill(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
      }
      
      private static function getPlayerAttr(param1:PlayerData, param2:int) : int
      {
         switch(param2 - 1)
         {
            case 0:
               return param1.HP;
            case 1:
               return param1.MP;
            default:
               return -1;
         }
      }
      
      private static function onCheckAttr(param1:Array) : int
      {
         var _loc3_:int = int(param1[0]);
         var _loc2_:String = param1[1];
         var _loc4_:int = int(param1[2]);
         var _loc5_:Boolean = false;
         var _loc6_:int = getPlayerAttr(GameData.me,_loc3_);
         if(_loc6_ < 0)
         {
            return 0;
         }
         switch(_loc2_)
         {
            case ">":
               _loc5_ = _loc6_ > _loc4_;
               break;
            case ">=":
               _loc5_ = _loc6_ >= _loc4_;
               break;
            case "=":
               _loc5_ = _loc6_ == _loc4_;
               break;
            case "<":
               _loc5_ = _loc6_ < _loc4_;
               break;
            case "<=":
               _loc5_ = _loc6_ <= _loc4_;
         }
         return _loc5_ ? 1 : 0;
      }
      
      private static function onRunFun(param1:Array) : void
      {
         if(nextX == 0)
         {
            return;
         }
         var _loc2_:int = Point.distance(new Point(nextX,nextY),new Point(GameData.me.x,GameData.me.y));
         if(_loc2_ <= 100)
         {
            return;
         }
         var _loc4_:int = int(param1[0]);
         var _loc3_:RolePosData = new RolePosData();
         _loc3_.x = nextX;
         _loc3_.y = nextY;
         GameData.me.desPos = _loc3_;
         GameData.me.findPath = FindPathControl.getInstance().findPath(_loc3_.x,_loc3_.y);
      }
      
      private static function onFindTargetFun(param1:Array) : int
      {
         var _loc2_:* = null;
         if(GameData.me.curSkillID != 0)
         {
            return 0;
         }
         var _loc3_:int = int(param1[0]);
         var _loc6_:int = int(param1[1]);
         var _loc4_:Array = [100,20];
         if(param1[2] != null)
         {
            _loc4_ = param1[2].split(",");
         }
         var _loc8_:IroleData = onFindTargetBySocialAndType(_loc3_,_loc6_,monsterData);
         if(_loc8_ == null)
         {
            return undefined;
         }
         KeyControl.doKeyUp(KeyControl.gMoveUpCode);
         KeyControl.doKeyUp(KeyControl.gMoveDownCode);
         KeyControl.doKeyUp(KeyControl.gMoveLeftCode);
         KeyControl.doKeyUp(KeyControl.gMoveRightCode);
         if(Math.abs(_loc8_.x - GameData.me.x) <= _loc4_[0] && Math.abs(_loc8_.y - GameData.me.y) <= _loc4_[1])
         {
            return 1;
         }
         var _loc7_:int = _loc8_.x > GameData.me.x ? KeyControl.gMoveRightCode : KeyControl.gMoveLeftCode;
         if(Math.abs(_loc8_.x - GameData.me.x) <= _loc4_[0])
         {
            _loc7_ = 0;
         }
         var _loc5_:int = _loc8_.y > GameData.me.y ? KeyControl.gMoveDownCode : KeyControl.gMoveUpCode;
         if(Math.abs(_loc8_.y - GameData.me.y) <= _loc4_[1])
         {
            _loc5_ = 0;
         }
         if(_loc7_ > 0)
         {
            KeyControl.doKeyDown(_loc7_);
         }
         if(_loc5_ > 0)
         {
            KeyControl.doKeyDown(_loc5_);
         }
         MoveAllPlayerControl.getInstance().m_behaviacTreeTime = 100;
         return 2;
      }
      
      private static function onRangeHasTarget(param1:Array) : int
      {
         var _loc3_:Array = null;
         var _loc6_:* = null;
         var _loc4_:Dictionary = null;
         var _loc10_:* = undefined;
         _loc4_ = null;
         _loc10_ = undefined;
         var _loc9_:Array = [];
         var _loc5_:int = int(param1[0]);
         var _loc8_:int = int(param1[1]);
         var _loc7_:int = int(param1[2]);
         if(_loc5_ == 1)
         {
            _loc3_ = HitTestCampManage.getEnemyMap(-1);
            for each(roleMap in _loc3_)
            {
               _loc4_ = roleMap.content;
               for each(var _loc2_:IroleData in _loc4_)
               {
                  if(!_loc2_.isDead && _loc2_.social == GameData.me.social && Math.abs(GameData.me.x - _loc2_.x) <= _loc8_ && Math.abs(GameData.me.y - _loc2_.y) <= _loc7_)
                  {
                     _loc10_ = _loc2_.x - GameData.me.x > 0 ? 1 : -1;
                     GameData.me.panelDir = _loc10_;
                     KeyControl.doKeyUp(KeyControl.gMoveUpCode);
                     KeyControl.doKeyUp(KeyControl.gMoveDownCode);
                     KeyControl.doKeyUp(KeyControl.gMoveLeftCode);
                     KeyControl.doKeyUp(KeyControl.gMoveRightCode);
                     return 1;
                  }
               }
            }
         }
         else if(_loc5_ == 2)
         {
            _loc3_ = HitTestCampManage.getEnemyMap(GameData.me.social);
            for each(roleMap in _loc3_)
            {
               _loc4_ = roleMap.content;
               for each(_loc2_ in _loc4_)
               {
                  if(!_loc2_.isDead && Math.abs(GameData.me.x - _loc2_.x) <= _loc8_ && Math.abs(GameData.me.y - _loc2_.y) <= _loc7_)
                  {
                     _loc10_ = _loc2_.x - GameData.me.x > 0 ? 1 : -1;
                     GameData.me.panelDir = _loc10_;
                     KeyControl.doKeyUp(KeyControl.gMoveUpCode);
                     KeyControl.doKeyUp(KeyControl.gMoveDownCode);
                     KeyControl.doKeyUp(KeyControl.gMoveLeftCode);
                     KeyControl.doKeyUp(KeyControl.gMoveRightCode);
                     return 1;
                  }
               }
            }
         }
         return 0;
      }
      
      private static function onSetNextUpdate(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
         MoveAllPlayerControl.getInstance().m_curbehaviacTreeTime = _loc2_;
         MoveAllPlayerControl.getInstance().m_behaviacTreeTime = _loc2_;
      }
   }
}

