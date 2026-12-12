package control.ai
{
   import control.data.DataMonsterControl;
   import control.data.DataSkillControl;
   import control.skill.SkillHitTestControl;
   import data.GameData;
   import data.MonsterData;
   import data.ShootData;
   import data.map.MonsterAI;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import net.protocol.game.Send;
   import utils.HitTestMath;
   
   public class MonsterSkillAIManager
   {
      
      public static var m_lastReleaseSkillId:int;
      
      public function MonsterSkillAIManager()
      {
         super();
      }
      
      public static function monsterSkillAI(param1:MonsterData) : void
      {
      }
      
      public static function checkAttack(param1:MonsterData) : SkillData
      {
         var _loc2_:MonsterInfo = null;
         if(GameData.me.HP > 0)
         {
            if(param1.curSkillID == 0)
            {
               if(param1.actID == 2 || param1.actID == 3 || param1.actID == 1)
               {
                  _loc2_ = DataMonsterControl.getInstance().getMonInfo(param1.classID);
                  if(_loc2_)
                  {
                     if(GameData.me.actID != 12)
                     {
                        if(!(GameData.me.buffContainer != null && Boolean(GameData.me.buffContainer.blockHurtAct(null))))
                        {
                           return checkCastSkill(_loc2_,param1);
                        }
                     }
                  }
               }
            }
         }
         return null;
      }
      
      public static function checkCastSkill(param1:MonsterInfo, param2:MonsterData) : SkillData
      {
         var _loc3_:SkillData = null;
         var _loc5_:SkillData = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         if(param2.monsetAIData.aiState == MonsterAI.AI_ATTACK_STATE)
         {
            if(!param2.monsetAIData.currComboSkillList)
            {
               _loc4_ = Math.random() * 2;
               if(_loc4_ >= param2.monsetAIData.comboSkillList.length)
               {
                  _loc4_ = 0;
               }
               param2.monsetAIData.currComboSkillList = param2.monsetAIData.comboSkillList[_loc4_];
               param2.monsetAIData.comboSkillIndex = 0;
            }
            _loc6_ = _loc7_ = int(param2.monsetAIData.comboSkillIndex);
            while(_loc6_ < param2.monsetAIData.currComboSkillList.length)
            {
               param2.monsetAIData.comboSkillIndex++;
               _loc3_ = GameData.g_skillAll.getSkill(param2.monsetAIData.currComboSkillList[_loc6_]);
               trace("id = " + param2.monsetAIData.currComboSkillList[_loc6_]);
               if(_loc3_)
               {
                  if(_loc3_.coolTime == 0)
                  {
                     _loc5_ = _loc3_;
                     if(param2.monsetAIData.comboSkillIndex == param2.monsetAIData.currComboSkillList.length - 1)
                     {
                        param2.monsetAIData.lastComboSkillId = _loc3_.id;
                     }
                     break;
                  }
               }
               _loc6_++;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < param2.monsetAIData.priorSkillList.length)
            {
               _loc3_ = GameData.g_skillAll.getSkill(param2.monsetAIData.priorSkillList[_loc6_]);
               if(_loc3_)
               {
                  if(_loc3_.coolTime == 0 && checkSkillAttackRoles(_loc3_,param2))
                  {
                     _loc5_ = _loc3_;
                     param2.monsetAIData.aiState = MonsterAI.AI_ATTACK_STATE;
                     break;
                  }
               }
               _loc6_++;
            }
         }
         if(_loc5_)
         {
            param2.curSkillID = _loc5_.id;
         }
         return _loc5_;
      }
      
      private static function checkSkillAttackRoles(param1:SkillData, param2:MonsterData) : Boolean
      {
         return checkSkillHitRoles(param2,param1) || checkBulletHitRoles(param2,param1);
      }
      
      private static function checkSkillHitRoles(param1:MonsterData, param2:SkillData) : Boolean
      {
         return SkillHitTestControl.getInstance().skillHitTest(param1,GameData.me,param2);
      }
      
      private static function checkBulletHitRoles(param1:MonsterData, param2:SkillData) : Boolean
      {
         var _loc6_:int = 0;
         var _loc4_:ShootData = null;
         var _loc5_:int = 0;
         var _loc7_:Object = null;
         var _loc3_:Array = param2.skillItemid;
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc6_ = int(_loc3_[_loc5_]);
               _loc7_ = {};
               _loc7_.x = 0;
               _loc7_.y = 0;
               _loc7_.z = 0;
               _loc4_ = DataSkillControl.getInstance().getShootSkillData(0,_loc6_,param1.id,_loc7_,param1.panelDir,0);
               if(_loc4_)
               {
                  _loc4_.x = param1.x + _loc4_.placeX * param1.panelDir;
                  _loc4_.y = param1.y - _loc4_.placeY;
                  _loc4_.h = param1.h + _loc4_.placeZ;
                  if(HitTestMath.checkAIBulletCube(GameData.me,_loc4_))
                  {
                     return true;
                  }
               }
               _loc5_++;
            }
         }
         return false;
      }
      
      public static function releaseSkill(param1:SkillData, param2:MonsterData) : void
      {
         if(param1.type == 6)
         {
            MonsterActionControl.getInstance().startJumpUp(param2);
         }
         else
         {
            Send.monsterCastSkill(param2.id,param1.id,int(param2.x),int(param2.y),param2.panelDir,int(param2.x),int(param2.y));
         }
      }
      
      public static function doCastSkill(param1:MonsterData) : void
      {
         var _loc2_:SkillData = null;
         var _loc3_:SkillData = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc5_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param1.classID);
         if(_loc5_)
         {
            if(m_lastReleaseSkillId > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc5_.skillDataList.length)
               {
                  _loc2_ = _loc5_.skillDataList[_loc4_];
                  if(_loc2_)
                  {
                     if(_loc2_.coolTime == 0 && _loc2_.prevSkill && _loc2_.prevSkill.length > 0 && _loc2_.prevSkill[0] == m_lastReleaseSkillId)
                     {
                        _loc3_ = _loc2_;
                        break;
                     }
                  }
                  _loc4_++;
               }
            }
            if(!_loc3_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc5_.skillDataList.length)
               {
                  _loc2_ = _loc5_.skillDataList[_loc4_];
                  if(_loc2_)
                  {
                     if(_loc2_.coolTime == 0)
                     {
                        _loc3_ = _loc2_;
                        break;
                     }
                  }
                  _loc4_++;
               }
            }
            if(!_loc3_)
            {
               m_lastReleaseSkillId = 0;
            }
            else
            {
               m_lastReleaseSkillId = _loc3_.id;
               trace("monster doCastSkillId = " + _loc3_.id);
               if(_loc3_.type == 6)
               {
                  MonsterActionControl.getInstance().startJumpUp(param1);
               }
               else
               {
                  Send.monsterCastSkill(param1.id,_loc3_.id,int(param1.x),int(param1.y),param1.panelDir,int(param1.x),int(param1.y));
               }
            }
         }
      }
   }
}

