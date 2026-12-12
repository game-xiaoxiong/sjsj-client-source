package data.passData
{
   import control.TimeManage;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import func.theRevenant.TheRevenantControl;
   
   public class PassFollowData
   {
      
      public var curSceneMonster:int;
      
      public var curSceneBoss:int;
      
      public var curKillMonster:int;
      
      public var allMonster:int;
      
      public var curKillBoss:int;
      
      public var allBoss:int;
      
      private var m_damageList:Dictionary;
      
      public var countDown:int;
      
      public var expendTime:int;
      
      public var enterTime:int;
      
      public var passPassTime:int;
      
      public var enterTimeThousandTower:int;
      
      public var deathNum:int;
      
      public var teamHitNum:int;
      
      public var delay_time:int;
      
      public var delay_end_time:int;
      
      public var indexSubScene:int;
      
      public var subSceneCount:int;
      
      public var expReward:int;
      
      public var teamExpReward:int;
      
      public var brothersExpReward:int;
      
      public var passData:PassData;
      
      private var m_passTotalTime:int;
      
      private var survivePassId:int = 181432;
      
      private var chixuePassId:int = 181441;
      
      public function PassFollowData()
      {
         super();
      }
      
      public function reset() : void
      {
         var _loc1_:DamageData = null;
         this.m_damageList = new Dictionary();
         var _loc3_:Array = GameData.g_playerList.values;
         for each(var _loc4_:PlayerData in _loc3_)
         {
            if(_loc4_.social == GameData.me.social)
            {
               _loc4_.dispatchEvent(new LocalEvent("HALLOWEEN_EXPLOIT_CHANGED"));
               _loc1_ = new DamageData();
               _loc1_.roleData = _loc4_;
               _loc1_.rid = _loc4_.id;
               _loc1_.name = _loc4_.name;
               m_damageList[_loc4_.id] = _loc1_;
            }
         }
         var _loc2_:Array = GameData.g_monsterList.map.values();
         for each(var _loc5_:MonsterData in _loc2_)
         {
            if(_loc5_.social == GameData.me.social)
            {
               _loc1_ = new DamageData();
               _loc1_.roleData = _loc5_;
               m_damageList[_loc5_.classID] = _loc1_;
            }
         }
         this.curKillMonster = 0;
         this.curKillBoss = 0;
         this.passPassTime = -1;
      }
      
      public function initData(param1:PassData) : void
      {
         passData = param1;
         enterTime = getTimer();
         enterTimeThousandTower = getTimer();
         countDown = param1.sceneTimes[0];
         m_passTotalTime = param1.dreamSpan * 60;
         if(survivePassId == passData.id)
         {
            m_passTotalTime = 42;
         }
         else if(chixuePassId == passData.id)
         {
            m_passTotalTime = 102;
         }
         else if(passData.id == 181791)
         {
            m_passTotalTime = TheRevenantControl.getInstance().m_passTotalTime;
         }
         subSceneCount = param1.sceneIds.length;
         indexSubScene = 1;
         delay_end_time = 0;
         delay_time = 0;
      }
      
      public function addPlayerDamage(param1:IroleData, param2:int) : void
      {
         var _loc4_:int = 0;
         if(!m_damageList)
         {
            this.reset();
         }
         if(passData && passData.id == 181852)
         {
            return;
         }
         if(param1 is MonsterData)
         {
            _loc4_ = int(MonsterData(param1).classID);
         }
         else
         {
            _loc4_ = int(param1.id);
         }
         var _loc3_:DamageData = m_damageList[_loc4_];
         if(!_loc3_)
         {
            _loc3_ = new DamageData();
            _loc3_.damage = param2;
            _loc3_.roleData = param1;
            m_damageList[_loc4_] = _loc3_;
         }
         else
         {
            _loc3_.damage += param2;
         }
      }
      
      public function addPlayerDamageDesperatePass(param1:IroleData, param2:int, param3:int) : void
      {
         var _loc5_:int = 0;
         if(!m_damageList)
         {
            this.reset();
         }
         if(param1 is MonsterData)
         {
            _loc5_ = int(MonsterData(param1).classID);
         }
         else
         {
            _loc5_ = int(param1.id);
         }
         var _loc4_:DamageData = m_damageList[_loc5_];
         if(!_loc4_)
         {
            _loc4_ = new DamageData();
            _loc4_.desperateDamage = param2;
            _loc4_.kill = param3;
            _loc4_.rid = _loc5_;
            _loc4_.name = param1.name;
            _loc4_.roleData = param1;
            m_damageList[_loc5_] = _loc4_;
         }
         else
         {
            _loc4_.desperateDamage = param2;
            _loc4_.kill = param3;
         }
      }
      
      public function getDamageRank() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         for each(var _loc1_:DamageData in m_damageList)
         {
            _loc2_ += _loc1_.damage;
            _loc3_.push(_loc1_);
         }
         _loc3_.sort(compare);
         _loc3_["total"] = _loc2_;
         return _loc3_;
      }
      
      public function getDesperateRankDamageRank() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         for each(var _loc1_:DamageData in m_damageList)
         {
            _loc2_ += _loc1_.desperateDamage;
            _loc3_.push(_loc1_);
         }
         _loc3_.sort(compare1);
         _loc3_["total"] = _loc2_;
         return _loc3_;
      }
      
      public function getRoleDamage(param1:int) : DamageData
      {
         return m_damageList[param1];
      }
      
      private function compare(param1:DamageData, param2:DamageData) : int
      {
         return param2.damage - param1.damage;
      }
      
      private function compare1(param1:DamageData, param2:DamageData) : int
      {
         return param2.desperateDamage - param1.desperateDamage;
      }
      
      public function nextSubScene() : void
      {
         indexSubScene = indexSubScene + 1;
      }
      
      public function getPassExpendTime() : int
      {
         var _loc1_:int = 0;
         if(passPassTime == -1)
         {
            _loc1_ = getTimer() - enterTime;
         }
         else
         {
            _loc1_ = passPassTime - enterTime;
         }
         return _loc1_;
      }
      
      public function getExpendTime(param1:Boolean = false) : String
      {
         var _loc2_:int = 0;
         if(passPassTime == -1)
         {
            _loc2_ = getTimer() - enterTime;
         }
         else
         {
            _loc2_ = passPassTime - enterTime;
         }
         if(param1)
         {
            return (_loc2_ / 1000).toString();
         }
         if(_loc2_ > 0)
         {
            return TimeManage.getInstance().getTime(_loc2_ / 1000);
         }
         return "0秒";
      }
      
      public function getSubSceneTime() : String
      {
         if(countDown == 0)
         {
            return "无";
         }
         var _loc1_:int = enterTime + countDown * 60 * 1000;
         return TimeManage.getInstance().getTime(getTimer() - _loc1_);
      }
      
      public function getRestTime() : int
      {
         return m_passTotalTime - (getTimer() - enterTime) / 1000;
      }
      
      public function resetEnterTime() : void
      {
         enterTime = getTimer();
         delay_end_time = 0;
         delay_time = 0;
         enterTimeThousandTower = getTimer();
      }
      
      public function set_delay_time(param1:int) : void
      {
         if(passData.id == survivePassId)
         {
            m_passTotalTime += param1;
            return;
         }
         delay_time += param1 * 1000;
         delay_end_time = getTimer() + delay_time;
         enterTimeThousandTower += param1 * 1000;
      }
      
      public function getThousandTowerPassRestTime() : int
      {
         if(delay_time > 0)
         {
            delay_time = delay_end_time - getTimer();
            if(delay_time < 0)
            {
               delay_time = 0;
               delay_end_time = 0;
            }
         }
         var _loc1_:int = 180 - (getTimer() - enterTimeThousandTower + delay_time) / 1000;
         if(_loc1_ < 0)
         {
            return 0;
         }
         return _loc1_;
      }
      
      public function getThousandTowerPassExpendTime() : int
      {
         var _loc1_:int = Math.ceil((getTimer() - enterTime) / 1000);
         if(_loc1_ < 0)
         {
            return 0;
         }
         return _loc1_;
      }
      
      public function getTitile() : String
      {
         if(passData == null)
         {
            return "";
         }
         return passData.getTitile();
      }
      
      public function getShowType() : int
      {
         if(passData)
         {
            return passData.hintShowType;
         }
         return 0;
      }
   }
}

