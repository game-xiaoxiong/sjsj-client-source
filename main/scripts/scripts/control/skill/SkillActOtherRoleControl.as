package control.skill
{
   import control.data.DataMonsterControl;
   import control.data.DataSkillControl;
   import control.hurt.HurtActControl;
   import control.player.RoleMonsterControl;
   import control.player.RoleSceneEffectControl;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   import data.SceneItemData;
   import data.baseData.RolePosData;
   import data.boss.BigBossControl;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import flash.geom.Point;
   import render.IRenderItem;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   
   public class SkillActOtherRoleControl
   {
      
      private static var g_instance:SkillActOtherRoleControl;
      
      public function SkillActOtherRoleControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : SkillActOtherRoleControl
      {
         if(g_instance == null)
         {
            g_instance = new SkillActOtherRoleControl();
         }
         return g_instance;
      }
      
      public function playerReleaseSkill(param1:int, param2:int, param3:int, param4:RolePosData, param5:Point, param6:Point) : void
      {
         var _loc7_:SkillData = null;
         var _loc8_:PlayerData = GameData.g_playerList.getPlayer(param1);
         if(!_loc8_)
         {
            return;
         }
         _loc8_.noForceSysMove = false;
         if(_loc8_.buffContainer)
         {
            _loc8_.buffContainer.onCastSkill(param2);
         }
         _loc8_.HP = param5.x;
         _loc8_.MP = param5.y;
         if(_loc8_.id != GameData.me.id)
         {
            _loc8_.panelDir = param3;
            _loc8_.x = param4.x;
            _loc8_.y = param4.y;
            _loc8_.h = param4.h;
            _loc7_ = DataSkillControl.getInstance().readSimpleSkill(param2);
            _loc7_.newPos = param6;
            if(_loc7_.prepareTime > 0)
            {
               SkillActControl.getInstance().releasSkillFromServer(_loc7_,_loc8_);
            }
            else
            {
               SkillActControl.getInstance().actSkill(_loc7_,_loc8_);
            }
         }
         else
         {
            _loc8_.MP = param5.y;
         }
      }
      
      public function playerPrepareSkill(param1:int, param2:int) : void
      {
         var _loc3_:SkillData = null;
         var _loc4_:PlayerData = GameData.g_playerList.getPlayer(param1);
         if(!_loc4_)
         {
            return;
         }
         if(param1 != GameData.g_id)
         {
            _loc3_ = DataSkillControl.getInstance().readSimpleSkill(param2);
            SkillActControl.getInstance().actSkill(_loc3_,_loc4_);
         }
      }
      
      public function monsterPrepareSkill(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int) : void
      {
         var _loc10_:SkillData = null;
         var _loc9_:MonsterInfo = null;
         var _loc11_:MonsterData = GameData.g_monsterList.getMonster(param2);
         if(_loc11_ && _loc11_.isDead)
         {
            return;
         }
         if(_loc11_)
         {
            _loc9_ = DataMonsterControl.getInstance().getMonInfo(_loc11_.classID);
            _loc10_ = DataSkillControl.getInstance().readSimpleSkill(param1);
            if(_loc10_ == null)
            {
               PromptControl.getInstance().debugText("怪物技能配置缺失ID:" + param1,1);
               throw Error("怪物技能配置缺失ID:" + param1);
            }
            switch(int(_loc9_.monType) - 1)
            {
               case 0:
               case 1:
                  _loc10_.castByServer = true;
                  BigBossControl.getInstance().playBossSkill(_loc10_,_loc11_);
                  if(param6 == 1 && _loc10_.prevEffect != 0)
                  {
                     RoleSceneEffectControl.getInstance().addEffectItem(_loc10_.prevEffect,param7,param8);
                  }
                  break;
               default:
                  if(_loc10_.prepareTime > 0)
                  {
                     SkillActControl.getInstance().killSkillWhenJumpDownComplete(_loc11_);
                     if(_loc11_.m_isMove == true)
                     {
                        _loc11_.m_isMove = false;
                        LogManager.TraceMonsterXY(">>>>怪物IsMove:" + _loc11_.x + "," + _loc11_.y);
                     }
                     if(_loc11_.x != param4 || _loc11_.y != param5)
                     {
                        LogManager.TraceMonsterXY("---拉怪:" + _loc11_.x + "," + _loc11_.y);
                     }
                     _loc11_.x = param4;
                     _loc11_.y = param5;
                     _loc11_.panelDir = param3;
                     _loc11_.curSkillID = param1;
                     _loc11_.h = 0;
                     HurtActControl.getInstance().killHurtActByRoleID(_loc11_.id);
                     SkillActControl.getInstance().actSkill(_loc10_,_loc11_);
                     if(param6 == 1 && _loc10_.prevEffect != 0)
                     {
                        RoleSceneEffectControl.getInstance().addEffectItem(_loc10_.prevEffect,param7,param8);
                     }
                  }
            }
         }
      }
      
      public function monsterCaseSkill(param1:int, param2:int) : void
      {
         var _loc5_:IRenderItem = null;
         var _loc4_:SkillData = null;
         var _loc3_:MonsterInfo = null;
         var _loc6_:MonsterData = GameData.g_monsterList.getMonster(param2);
         if(_loc6_)
         {
            if(_loc6_.buffContainer)
            {
               _loc6_.buffContainer.onCastSkill(param1);
            }
            _loc3_ = DataMonsterControl.getInstance().getMonInfo(_loc6_.classID);
            _loc4_ = DataSkillControl.getInstance().readSimpleSkill(param1);
            if(_loc3_.clientAI)
            {
               _loc3_.updateSkillDataCoolTime(param1);
            }
            if(_loc6_.bahaviacTreeName != null && _loc6_.bahaviacTreeName != "")
            {
               _loc3_.updateSkillDataCoolTime(param1);
            }
            switch(int(_loc3_.monType) - 1)
            {
               case 0:
               case 1:
                  if(_loc4_.prepareTime > 0)
                  {
                     BigBossControl.getInstance().releaseSkillFromServer(_loc4_);
                  }
                  else
                  {
                     BigBossControl.getInstance().playBossSkill(_loc4_,_loc6_);
                  }
                  break;
               default:
                  if(_loc4_.prepareTime > 0)
                  {
                     SkillActControl.getInstance().releasSkillFromServer(_loc4_,_loc6_);
                  }
                  else
                  {
                     SkillActControl.getInstance().actSkill(_loc4_,_loc6_);
                  }
                  _loc5_ = RoleMonsterControl.getInstance().getMonster(param2);
                  if(_loc5_)
                  {
                     _loc5_.self.x = _loc6_.x;
                     _loc5_.self.y = _loc6_.y;
                  }
            }
         }
      }
      
      public function sceneItemCaseSkill(param1:int, param2:int) : void
      {
         var _loc4_:SkillData = null;
         var _loc3_:SceneItemData = GameData.g_sceneItemDataList.getValue(param2);
         if(_loc3_)
         {
            _loc4_ = DataSkillControl.getInstance().readSimpleSkill(param1);
            SkillActControl.getInstance().actSkill(_loc4_,_loc3_);
         }
      }
   }
}

