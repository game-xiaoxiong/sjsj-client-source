package data.boss
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import control.vibrate.VibrateControl;
   import data.IroleData;
   import data.MonsterData;
   import data.boss.config.BigBossPartInfo;
   import data.boss.config.BigBossSkill;
   import data.boss.render.BigBoss;
   import data.boss.render.BigBossPart;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import event.BigBossEvent;
   import utils.HashMap;
   
   public class BigBossControl implements IResetResource
   {
      
      private static var g_instance:BigBossControl;
      
      private var m_bossList:Array;
      
      private var m_bossPartList:HashMap;
      
      private var m_deathPartList:HashMap;
      
      private var m_isLoading:Boolean;
      
      private var m_resList:Array;
      
      public function BigBossControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : BigBossControl
      {
         if(!g_instance)
         {
            g_instance = new BigBossControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_bossList = [];
         m_bossPartList = new HashMap();
         m_deathPartList = new HashMap();
         m_resList = [];
      }
      
      public function getBossByMonster(param1:MonsterData, param2:MonsterInfo) : BigBossPart
      {
         var _loc3_:BigBoss = null;
         var _loc5_:BigBossPart = m_bossPartList.getValue(param2.classId);
         var _loc4_:BigBossPartInfo = BossConfig.getInstance().getMonInfo(param2.classId);
         if(!_loc5_)
         {
            _loc5_ = new BigBossPart();
            m_bossPartList.put(param2.classId,_loc5_);
            m_resList.push(_loc4_);
            if(!m_isLoading)
            {
               m_isLoading = true;
               this.loadSwf(_loc4_.flaName);
            }
            _loc3_ = getBoss(param2.classId);
            _loc3_.addBossPart(param2.classId,_loc5_);
         }
         _loc5_.setPartInfo(_loc4_,param1);
         return _loc5_;
      }
      
      public function showAttacked(param1:int) : void
      {
         var _loc2_:BigBossPart = m_bossPartList.getValue(param1);
         if(_loc2_)
         {
            _loc2_.showAttacked();
         }
      }
      
      private function getBoss(param1:int) : BigBoss
      {
         var _loc3_:BigBossPartInfo = BossConfig.getInstance().getMonInfo(param1);
         var _loc4_:int = _loc3_.commandMon;
         var _loc2_:BigBoss = m_bossList[_loc4_];
         if(!_loc2_)
         {
            _loc2_ = new BigBoss(_loc4_);
            _loc2_.addEventListener("BossDead",onBossDead);
            m_bossList[_loc4_] = _loc2_;
         }
         return _loc2_;
      }
      
      private function onBossDead(param1:BigBossEvent) : void
      {
         var _loc2_:BigBoss = param1.target as BigBoss;
         _loc2_.destroy();
         delete m_bossList[_loc2_.commandMon];
      }
      
      public function removeBossFromDisplayList(param1:MonsterData, param2:MonsterInfo) : Boolean
      {
         var _loc3_:BigBossPartInfo = null;
         var _loc4_:BigBoss = null;
         var _loc5_:BigBossPart = m_bossPartList.getValue(param2.classId);
         if(_loc5_)
         {
            m_bossPartList.remove(param2.classId);
            _loc3_ = BossConfig.getInstance().getMonInfo(param2.classId);
            _loc4_ = getBoss(param2.classId);
            _loc4_.removeBossPart(param2.classId);
            if(_loc3_.deadAction > 0)
            {
               if(_loc3_.commandMon == _loc3_.monId)
               {
                  _loc5_.playAction(_loc3_.deadAction,4);
                  m_deathPartList.put(param2.classId,_loc5_);
               }
               else
               {
                  _loc5_.playAction(_loc3_.deadAction,3);
                  _loc5_.addEventListener("BossPartDead",onBossPartDead);
               }
            }
            else
            {
               removeBossFromStage(_loc5_);
            }
         }
         if(m_bossPartList.size() == 0)
         {
            return true;
         }
         return false;
      }
      
      private function onBossPartDead(param1:BigBossEvent) : void
      {
         var _loc2_:BigBossPart = param1.target as BigBossPart;
         this.removeBossFromStage(_loc2_);
      }
      
      private function removeBossFromStage(param1:BigBossPart) : void
      {
         param1.destroy();
         staticCFG.popSpriteList(param1);
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      public function clear() : void
      {
         var _loc1_:BigBoss = null;
         if(m_bossPartList.size() > 0)
         {
            m_bossPartList.eachValue(removeBossFromStage);
            m_bossPartList.clear();
         }
         if(m_deathPartList.size() > 0)
         {
            m_deathPartList.eachValue(removeBossFromStage);
            m_deathPartList.clear();
         }
         for each(_loc1_ in m_bossList)
         {
            _loc1_.destroy();
         }
         m_bossList = [];
      }
      
      private function actVibrate(param1:IroleData, param2:SkillData) : void
      {
         if(param2.quiverID != 0)
         {
            VibrateControl.getInstance().addVibrateByCFGID(param1.id,Global.g_SceneManager,param2.quiverID,param2.quiverTime);
         }
      }
      
      public function playBossSkill(param1:SkillData, param2:MonsterData) : void
      {
         var _loc4_:BigBossSkill = BossConfig.getInstance().getSkillInfo(param1.id);
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:BigBoss = getBoss(_loc4_.monId);
         _loc3_.playBossSkill(param1.id,param1.castByServer);
         this.actVibrate(param2,param1);
      }
      
      public function releaseSkillFromServer(param1:SkillData) : void
      {
         var _loc3_:BigBossSkill = BossConfig.getInstance().getSkillInfo(param1.id);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:BigBoss = getBoss(_loc3_.monId);
         _loc2_.releaseSkillFromServer(param1.id);
      }
      
      private function loadSwf(param1:String) : void
      {
         if(param1 == null || param1.length == 0)
         {
            resetResource(null);
            return;
         }
         Global.g_ResourcesManager.loadingSwf(param1,this);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         var _loc3_:BigBossPartInfo = m_resList.shift();
         var _loc2_:BigBossPart = m_bossPartList.getValue(_loc3_.monId);
         if(_loc2_)
         {
            _loc2_.regetBitmapData();
         }
         if(m_resList.length > 0)
         {
            this.loadSwf(m_resList[0].flaName);
         }
         else
         {
            m_isLoading = false;
         }
      }
   }
}

