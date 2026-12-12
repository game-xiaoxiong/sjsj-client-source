package control.player
{
   import animation.BaseTween;
   import animation.ITweenAnimation;
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.data.DataActionControl;
   import control.data.DataMonsterControl;
   import control.effect.EffectControl;
   import control.map.MapControl;
   import control.map.MapDialogControl;
   import control.pass.PassControl;
   import control.ridePet.RidePetControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.boss.BigBossControl;
   import data.boss.render.BigBossPart;
   import data.map.MonsterInfo;
   import debuge.DebugeManage;
   import event.GameEvent;
   import flash.events.Event;
   import render.IRenderItem;
   import render.role.Monster;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import utils.RoleViewList;
   
   public final class RoleMonsterControl
   {
      
      private static var g_instance:RoleMonsterControl;
      
      private var m_enemyDisplayList:RoleViewList;
      
      private var m_hideMonster:Boolean = false;
      
      private var m_restoreMonsterData:Array = [];
      
      private var m_restoreMonster:Array = [];
      
      public function RoleMonsterControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : RoleMonsterControl
      {
         if(g_instance == null)
         {
            g_instance = new RoleMonsterControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_enemyDisplayList = new RoleViewList();
      }
      
      public function onMonsterDead(param1:MonsterData) : void
      {
         trace("增加怪物死亡的受击动作");
         EffectControl.getInstance().addMonsterDeathEffect(param1);
         if(param1.actID == 13)
         {
            param1.actID = 1;
         }
         param1.actID = 13;
      }
      
      public function hideAllMonster() : void
      {
         var _loc3_:Monster = null;
         m_hideMonster = true;
         var _loc2_:Array = GameData.g_monsterList.map.keys();
         if(_loc2_.length == 0)
         {
            return;
         }
         for each(var _loc1_:int in _loc2_)
         {
            _loc3_ = getMonster(_loc1_) as Monster;
            if(_loc3_ != null)
            {
               _loc3_.visible = false;
            }
         }
      }
      
      public function showAllMonster() : void
      {
         var _loc3_:Monster = null;
         m_hideMonster = false;
         var _loc2_:Array = GameData.g_monsterList.map.keys();
         if(_loc2_.length == 0)
         {
            return;
         }
         for each(var _loc1_:int in _loc2_)
         {
            _loc3_ = getMonster(_loc1_) as Monster;
            if(_loc3_ != null)
            {
               _loc3_.visible = true;
            }
         }
      }
      
      public function allMonsterBeKilled() : Boolean
      {
         return HitTestCampManage.isShowTransport();
      }
      
      public function allBossBeKilled() : Boolean
      {
         return HitTestCampManage.allBossBeKilled();
      }
      
      public function appearMonster(param1:int) : void
      {
         var _loc2_:ITweenAnimation = null;
         var _loc3_:Monster = this.getMonster(param1) as Monster;
         if(!_loc3_)
         {
            PromptControl.getInstance().debugText("收到怪物出现协议，但怪物不存在");
            return;
         }
         _loc3_.sayAppear();
         if(_loc3_.monsterInfo.hasAppearAct == 1)
         {
            if(_loc3_.monsterInfo.appearTime)
            {
               _loc2_ = new BaseTween();
               _loc2_.tweenType = 1;
               _loc2_.start(_loc3_,"alpha",0,1,_loc3_.monsterInfo.appearTime[0],_loc3_.monsterInfo.appearTime[1]);
               TweenControl.getInstance().addTween(_loc2_);
               _loc2_.addEventListener("complete",onOneTweenAniComplete);
            }
            else
            {
               _loc3_.alpha = 1;
            }
            if(_loc3_.monsterInfo.noHurtTime > 0)
            {
               BuffControl.getInstance().addBuff(702,param1,1,1,_loc3_.monsterInfo.noHurtTime);
            }
            else
            {
               BuffControl.getInstance().removeBuff(param1,702);
            }
         }
         else
         {
            _loc3_.alpha = 1;
            BuffControl.getInstance().removeBuff(param1,702);
         }
      }
      
      private function onOneTweenAniComplete(param1:Event) : void
      {
         var _loc2_:ITweenAnimation = param1.target as ITweenAnimation;
         TweenControl.getInstance().removeTween(_loc2_);
         _loc2_.removeEventListener("complete",onOneTweenAniComplete);
         _loc2_.destroy();
      }
      
      public function addMonster(param1:MonsterData) : void
      {
         param1.desPos = param1.pos;
         if(param1.social == GameData.me.social)
         {
            PassControl.getInstance().addRoleDamage(param1,0);
         }
         var _loc2_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param1.classID);
         if(_loc2_)
         {
            param1.clientAI = _loc2_.clientAI;
            param1.monsetAIData = null;
            if(_loc2_.clientAI)
            {
               _loc2_.initSkillData();
               param1.monsetAIData = DataMonsterControl.getInstance().getMonAI(param1.classID);
            }
         }
         switch(int(_loc2_.monType) - 1)
         {
            case 0:
            case 1:
               addBoss(param1,_loc2_);
               break;
            default:
               addNormalMonster(param1);
         }
         if(param1.waterProof != 0)
         {
            RidePetControl.getInstance().checkAndAddRidePet(param1);
         }
      }
      
      public function addBoss(param1:MonsterData, param2:MonsterInfo) : void
      {
         if(GameData.g_monsterList.getMonster(param1.id))
         {
            return;
         }
         GameData.g_monsterList.addMonster(param1);
         HitTestCampManage.addRole(param1);
         var _loc3_:BigBossPart = BigBossControl.getInstance().getBossByMonster(param1,param2);
         Global.g_SceneManager.addChildToScene(_loc3_,3);
         staticCFG.pushSpriteList(_loc3_);
      }
      
      private function addNormalMonster(param1:MonsterData) : void
      {
         var _loc2_:Monster = null;
         GameData.g_monsterList.addMonster(param1);
         HitTestCampManage.addRole(param1);
         if(this.m_restoreMonster[param1.id])
         {
            _loc2_ = this.m_restoreMonster[param1.id];
            this.m_restoreMonster[param1.id] = null;
         }
         else
         {
            _loc2_ = new Monster(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         _loc2_.reset(param1);
         if(staticCFG.isPK3Compete || param1.classID == 420179 || param1.classID == 420180)
         {
            _loc2_.showHPBar = true;
         }
         else
         {
            _loc2_.showHPBar = false;
         }
         if(MapControl.getInstance().mapData)
         {
            _loc2_.resetShadow(MapControl.getInstance().mapData.shadowType);
         }
         m_enemyDisplayList.addRole(param1.id,_loc2_);
         Global.g_SceneManager.addChildToScene(_loc2_,3);
         staticCFG.pushSpriteList(_loc2_.self);
         if(m_hideMonster)
         {
            _loc2_.visible = false;
         }
         if(!DebugeManage.isDebugPanelVisible() && _loc2_.monsterInfo.hasAppearAct != 0)
         {
            _loc2_.alpha = 0;
            BuffControl.getInstance().addBuff(702,param1.id,0,0,1000000);
         }
         else
         {
            _loc2_.sayAppear();
         }
         RoleInfoManager.updateRole(param1);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("PASS_ADD_MONSTER",param1.id));
      }
      
      public function getMonster(param1:int) : IRenderItem
      {
         return m_enemyDisplayList.getRole(param1);
      }
      
      public function getMousterLength() : int
      {
         return m_enemyDisplayList.size;
      }
      
      public function removeMonster(param1:int) : Boolean
      {
         var _loc3_:MonsterInfo = null;
         var _loc2_:IroleData = GameData.g_monsterList.removeMonster(param1);
         HitTestCampManage.removeRole(_loc2_);
         if(_loc2_ && _loc2_.buffContainer)
         {
            _loc2_.buffContainer.destroy();
            _loc2_.buffContainer = null;
         }
         if(_loc2_ && !_loc2_.isDead && staticCFG.currentFightArea != 0)
         {
            if(_loc2_ is MonsterData)
            {
               _loc3_ = DataMonsterControl.getInstance().getMonInfo(MonsterData(_loc2_).classID);
               switch(int(_loc3_.monType) - 1)
               {
                  case 0:
                  case 1:
                     BigBossControl.getInstance().removeBossFromDisplayList(_loc2_ as MonsterData,_loc3_);
                     break;
                  default:
                     RoleMonsterControl.getInstance().onMonsterDead(_loc2_ as MonsterData);
               }
               _loc2_.isDead = true;
               _loc2_.HP = 0;
               RoleInfoManager.updateRole(_loc2_ as MonsterData);
               trace("怪物掉血而死2");
            }
         }
         MapControl.getInstance().resetSwitchEnable(false);
         if(_loc2_ && (_loc2_ as MonsterData).masterId != 0)
         {
            _loc3_ = DataMonsterControl.getInstance().getMonInfo(MonsterData(_loc2_).classID);
            switch(int(_loc3_.monType) - 1)
            {
               case 0:
               case 1:
                  if(BigBossControl.getInstance().removeBossFromDisplayList(_loc2_ as MonsterData,_loc3_))
                  {
                     onAllEnemyRemoved();
                  }
                  break;
               default:
                  removeMonsterFromDisplayList(_loc2_.id);
            }
         }
         trace("删除怪物:",param1);
         RidePetControl.getInstance().removeRidePetFromRole(_loc2_);
         return true;
      }
      
      public function removeMonsterFromDisplayList(param1:int) : void
      {
         var _loc2_:IRenderItem = m_enemyDisplayList.getRole(param1);
         if(_loc2_)
         {
            _loc2_.destroy();
            m_enemyDisplayList.removeRole(param1);
            staticCFG.popSpriteList(_loc2_.self);
            if(_loc2_.self.parent)
            {
               _loc2_.self.parent.removeChild(_loc2_.self);
            }
         }
         if(m_enemyDisplayList.size == 0)
         {
            onAllEnemyRemoved();
         }
      }
      
      public function enemyMove(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Monster = null;
         var _loc3_:MonsterData = GameData.g_monsterList.getMonster(param1[0]);
         if(!_loc3_ || Boolean(_loc3_.isDead))
         {
            return;
         }
         if(_loc3_ != null)
         {
            _loc2_ = int(_loc3_.aiID);
            _loc3_.desPos.x = param1[1];
            _loc3_.desPos.y = param1[2];
            _loc3_.speedX = param1[3] / 1000;
            _loc3_.speedY = param1[4] / 1000;
            _loc3_.dir = param1[5];
            _loc3_.panelDir = param1[6];
            _loc3_.actID = param1[7];
            _loc3_.aiID = param1[8];
            _loc3_.desPlayerID = param1[9];
            _loc3_.m_isMove = true;
            if(_loc3_.actID == 1 && _loc3_.speedZ != 0)
            {
               _loc3_.speedZ = 0;
               _loc3_.h = 0;
               _loc3_.curSkillID = 0;
            }
            if(_loc2_ != _loc3_.aiID)
            {
               if(_loc3_.aiID != 1)
               {
                  return;
               }
               _loc4_ = m_enemyDisplayList.getRole(_loc3_.id) as Monster;
               if(_loc4_)
               {
                  _loc4_.removeEffect(-9998);
                  _loc4_.addEffect(_loc3_.aiID,-9998,1,"ACT_monster_state",30);
               }
            }
         }
      }
      
      public function onAllEnemyRemoved() : void
      {
         MapDialogControl.getInstance().showMapDialogTwo();
      }
      
      public function resetAllRoleShadow(param1:int) : void
      {
         var _loc2_:Monster = null;
         for each(_loc2_ in m_enemyDisplayList.map.content)
         {
            _loc2_.resetShadow(param1);
         }
      }
      
      public function clearMonsterData() : void
      {
         GameData.g_monsterList.map.clear();
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         if(staticCFG.currentFightArea == 0)
         {
            for(_loc1_ in m_enemyDisplayList.map.content)
            {
               removeMonster(int(_loc1_));
               removeMonsterFromDisplayList(int(_loc1_));
            }
            this.clearAllRestore();
         }
         else
         {
            this.restoreAllMonster();
         }
         m_enemyDisplayList.map.clear();
         BigBossControl.getInstance().clear();
         clearMonsterData();
      }
      
      private function restoreAllMonster() : void
      {
         var _loc2_:int = 0;
         var _loc3_:IroleData = null;
         var _loc1_:IRenderItem = null;
         for(var _loc4_:String in m_enemyDisplayList.map.content)
         {
            _loc2_ = int(_loc4_);
            _loc3_ = GameData.g_monsterList.removeMonster(_loc2_);
            if(_loc3_)
            {
               HitTestCampManage.removeRole(_loc3_);
               if(!this.m_restoreMonsterData[_loc3_.id])
               {
                  this.m_restoreMonsterData[_loc3_.id] = _loc3_;
               }
               else
               {
                  PromptControl.getInstance().debugText("再次添加怪物:",_loc3_.id);
               }
            }
            _loc1_ = m_enemyDisplayList.getRole(_loc2_);
            if(_loc1_)
            {
               m_enemyDisplayList.removeRole(_loc2_);
               staticCFG.popSpriteList(_loc1_.self);
               if(_loc1_.self.parent)
               {
                  _loc1_.self.parent.removeChild(_loc1_.self);
               }
               m_restoreMonster[_loc2_] = _loc1_;
            }
            if(m_enemyDisplayList.size == 0)
            {
               onAllEnemyRemoved();
            }
         }
      }
      
      public function clearAllRestore() : void
      {
         for each(var _loc2_:MonsterData in m_restoreMonsterData)
         {
            if(_loc2_ && _loc2_.buffContainer)
            {
               _loc2_.buffContainer.destroy();
               _loc2_.buffContainer = null;
            }
         }
         m_restoreMonsterData = [];
         for each(var _loc1_:Monster in m_restoreMonster)
         {
            if(_loc1_)
            {
               _loc1_.destroy();
            }
         }
         m_restoreMonster = [];
      }
      
      public function getStoreData(param1:int) : MonsterData
      {
         var _loc2_:MonsterData = null;
         if(this.m_restoreMonsterData[param1])
         {
            _loc2_ = this.m_restoreMonsterData[param1];
            this.m_restoreMonsterData[param1] = null;
            return _loc2_;
         }
         return new MonsterData();
      }
   }
}

