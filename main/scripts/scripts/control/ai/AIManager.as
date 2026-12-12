package control.ai
{
   import data.GameData;
   import data.MonsterData;
   import data.PetData;
   import data.PlayerData;
   import data.RoleData;
   import data.map.MonsterAI;
   import flash.geom.Point;
   import net.protocol.game.Send;
   
   public class AIManager
   {
      
      public static const MONSTER_MODE_PASSIVE:int = 0;
      
      public static const MONSTER_MODE_ATTACK_1:int = 1;
      
      public static const MONSTER_MODE_ATTACK_2:int = 2;
      
      public static const MONSTER_MODE_DYING:int = 3;
      
      private static const MONSTER_MOVE_SYS_TIME:int = 200;
      
      public static const ROLE_MONSTER_DISTANCE:int = 100;
      
      private static var m_frameTime:int = 0;
      
      public function AIManager()
      {
         super();
      }
      
      public static function checkDistance(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         var _loc6_:int = Point.distance(new Point(param1,param2),new Point(param3,param4));
         return _loc6_ <= param5;
      }
      
      public static function monsterStandAi(param1:MonsterData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PlayerData = GameData.g_playerList.getPlayer(param1.desPlayerID);
         if(_loc3_)
         {
            _loc2_ = param1.x - _loc3_.x > 0 ? -1 : 1;
         }
      }
      
      public static function monsterWalkAI(param1:MonsterData, param2:Number) : void
      {
         var _loc7_:PlayerData = null;
         var _loc8_:int = 0;
         var _loc4_:int = param1.desPos.x - param1.x > 0 ? 1 : -1;
         var _loc3_:int = param1.desPos.y - param1.y > 0 ? 1 : -1;
         var _loc5_:Number = 3;
         var _loc6_:Number = 2;
         var _loc9_:Boolean = true;
         if(param1.aiID == 1 || param1.aiID == 2)
         {
            _loc7_ = GameData.g_playerList.getPlayer(param1.desPlayerID);
            if(_loc7_)
            {
               if(param1.clientAI)
               {
                  if(int(param1.x) != param1.desPos.x)
                  {
                     _loc8_ = int(param1.x) - param1.desPos.x > 0 ? -1 : 1;
                  }
               }
               else
               {
                  _loc8_ = param1.x - _loc7_.x > 0 ? -1 : 1;
               }
               _loc8_ = param1.x - _loc7_.x > 0 ? -1 : 1;
               param1.panelDir = _loc8_;
            }
         }
         else if(param1.aiID == 3)
         {
            param1.panelDir = param1.x - param1.desPos.x > 0 ? -1 : 1;
         }
         if(Math.abs(param1.x - param1.desPos.x) < _loc5_)
         {
            param1.x = param1.desPos.x;
         }
         else
         {
            param1.x += param1.speedX * param2 * _loc4_;
            _loc9_ = false;
         }
         if(Math.abs(param1.y - param1.desPos.y) < _loc6_)
         {
            param1.y = param1.desPos.y;
         }
         else
         {
            param1.y += param1.speedY * param2 * _loc3_;
            _loc9_ = false;
         }
         if(Math.abs(param1.h - param1.desPos.h) < _loc6_)
         {
            param1.h = param1.desPos.h;
         }
         else
         {
            param1.h += param1.speedZ * param2;
         }
         if(_loc9_)
         {
            param1.m_isMove = false;
         }
         if(_loc9_ && (param1.actID == 2 || param1.actID == 3))
         {
            param1.actID = 1;
            if(param1.clientAI)
            {
               Send.monsterMove(param1.id,int(param1.x),int(param1.y),int(param1.h),param1.dir,param1.panelDir,param1.actID);
               param1.monsetAIData.aiState = MonsterAI.AI_IDEL_STATE;
            }
         }
         if(param1.clientAI)
         {
            m_frameTime += param2;
            if(m_frameTime >= 200)
            {
               Send.monsterMove(param1.id,int(param1.x),int(param1.y),int(param1.h),param1.dir,param1.panelDir,param1.actID);
               m_frameTime = 0;
            }
         }
      }
      
      public static function checkAttackDis(param1:MonsterData, param2:RoleData) : Boolean
      {
         var _loc3_:int = Point.distance(new Point(param1.x,param1.y),new Point(param2.x,param2.y));
         return _loc3_ <= 100;
      }
      
      public static function petMoveAI(param1:PetData, param2:Number) : void
      {
         var _loc9_:PlayerData = null;
         var _loc6_:int = param1.desPos.x - param1.x > 0 ? 1 : -1;
         var _loc5_:int = param1.desPos.y - param1.y > 0 ? 1 : -1;
         var _loc7_:Number = 0;
         var _loc8_:Number = 0;
         var _loc10_:Boolean = true;
         var _loc4_:Number = 0.0003;
         var _loc3_:Number = 0.0002;
         if(param1.aiStatus == 1)
         {
            _loc4_ = 0.00022;
            _loc3_ = 0.00013;
         }
         if(param1.aiStatus == 3)
         {
            _loc4_ = 0.0001;
            _loc3_ = 0.00005;
         }
         param1.panelDir = _loc6_;
         if(param1.master is PlayerData)
         {
            _loc9_ = param1.master as PlayerData;
         }
         if(Math.abs(param1.x - param1.desPos.x) > 0)
         {
            if(Math.abs(param1.x - param1.desPos.x) <= Math.abs(param1.speedX * param2 * _loc6_ * _loc4_ + 0.5))
            {
               param1.x = param1.desPos.x;
            }
            else
            {
               param1.x = int(param1.x + param1.speedX * param2 * _loc6_ * _loc4_ + 0.5);
               _loc10_ = false;
            }
         }
         if(Math.abs(param1.y - param1.desPos.y) > 0)
         {
            if(Math.abs(param1.y - param1.desPos.y) <= Math.abs(param1.speedY * param2 * _loc5_ * _loc3_))
            {
               param1.y = param1.desPos.y;
            }
            else
            {
               param1.y += param1.speedY * param2 * _loc5_ * _loc3_;
               _loc10_ = false;
            }
         }
         if(_loc10_ && (param1.actID == 2 || param1.actID == 3))
         {
            if(_loc9_.actID == 2 || _loc9_.actID == 3 || _loc9_.jumpSpeedX != 0)
            {
               param1.aiStatus = 1;
            }
            else
            {
               param1.aiStatus = 3;
            }
         }
      }
      
      public static function monsterHurtAI(param1:MonsterData, param2:Number) : void
      {
      }
   }
}

