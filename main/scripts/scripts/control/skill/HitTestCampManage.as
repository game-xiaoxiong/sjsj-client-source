package control.skill
{
   import cfg.Global;
   import control.data.DataMonsterControl;
   import control.pass.PassControl;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.map.MonsterInfo;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import utils.HashMap;
   
   public class HitTestCampManage
   {
      
      private static var g_hasInitListener:Boolean;
      
      private static var g_arrEnemyRole:Array = [];
      
      private static var g_allCampMap:HashMap = new HashMap();
      
      public function HitTestCampManage()
      {
         super();
      }
      
      public static function getCampMap(param1:int) : HashMap
      {
         var _loc2_:HashMap = g_allCampMap.getValue(param1);
         if(_loc2_ == null)
         {
            _loc2_ = new HashMap();
            g_allCampMap.put(param1,_loc2_);
         }
         return _loc2_;
      }
      
      public static function addRole(param1:IroleData) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(!g_hasInitListener)
         {
            g_hasInitListener = true;
            Global.g_LocalEvents.addEventListener("ROLE_CHANGE_SOCIAL",onRoleChangeSocial);
         }
         removeRole(param1);
         var _loc2_:HashMap = getCampMap(param1.social);
         if(_loc2_.getValue(param1.id) == null)
         {
            _loc2_.put(param1.id,param1);
         }
      }
      
      private static function onRoleChangeSocial(param1:LocalEvent) : void
      {
         var _loc3_:int = int(param1.Parameter);
         var _loc2_:IroleData = getRoleById(_loc3_);
         if(_loc2_)
         {
            addRole(_loc2_);
         }
      }
      
      public static function getRoleById(param1:int) : IroleData
      {
         var _loc2_:IroleData = null;
         var _loc3_:HashMap = null;
         for each(_loc3_ in g_allCampMap.content)
         {
            _loc2_ = _loc3_.getValue(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function removeRole(param1:IroleData) : void
      {
         var _loc3_:HashMap = null;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = int(param1.id);
         for each(_loc3_ in g_allCampMap.content)
         {
            _loc3_.remove(_loc2_);
         }
      }
      
      public static function getCompanionMap(param1:int) : HashMap
      {
         return g_allCampMap.getValue(param1);
      }
      
      public static function getSelfContent(param1:int) : Dictionary
      {
         var _loc2_:Dictionary = new Dictionary();
         var _loc3_:IroleData = getRoleById(param1);
         if(_loc3_)
         {
            _loc2_[param1] = _loc3_;
         }
         return _loc2_;
      }
      
      public static function getEnemyMap(param1:int) : Array
      {
         var _loc4_:HashMap = null;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc3_:* = null;
         var _loc2_:int = 0;
         g_arrEnemyRole.length = 0;
         for(_loc6_ in g_allCampMap.content)
         {
            _loc5_ = int(_loc6_);
            if(_loc5_ != param1 && _loc5_ != 0)
            {
               _loc4_ = g_allCampMap.getValue(_loc6_);
               g_arrEnemyRole[_loc2_] = _loc4_;
               _loc2_++;
            }
         }
         return g_arrEnemyRole;
      }
      
      public static function getOneEnemy(param1:int, param2:Number, param3:Function) : int
      {
         var _loc5_:int = 0;
         var _loc6_:HashMap = null;
         var _loc8_:Number = NaN;
         for(var _loc7_:String in g_allCampMap.content)
         {
            if(int(_loc7_) != param1 && int(_loc7_) != 0)
            {
               _loc6_ = g_allCampMap.getValue(_loc7_);
               for each(var _loc4_:IroleData in _loc6_.content)
               {
                  _loc8_ = param3(param2,_loc4_);
                  if(param2 != _loc8_)
                  {
                     param2 = _loc8_;
                     _loc5_ = int(_loc4_.id);
                  }
               }
            }
         }
         return _loc5_;
      }
      
      public static function getNeutralMap() : HashMap
      {
         return getCampMap(0);
      }
      
      public static function isAllEnemyBeSkill() : Boolean
      {
         var _loc4_:HashMap = null;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc3_:* = null;
         var _loc1_:int = int(GameData.me.social);
         var _loc2_:int = 0;
         for(_loc6_ in g_allCampMap.content)
         {
            _loc5_ = int(_loc6_);
            if(_loc5_ != _loc1_ && _loc5_ != 0)
            {
               _loc4_ = g_allCampMap.getValue(_loc6_);
               if(_loc4_.size() > 0)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public static function isShowTransport() : Boolean
      {
         var _loc5_:HashMap = null;
         var _loc7_:String = null;
         var _loc6_:int = 0;
         var _loc1_:MonsterInfo = null;
         var _loc4_:IroleData = null;
         var _loc2_:int = int(GameData.me.social);
         var _loc3_:int = 0;
         if(!PassControl.getInstance().showBossArrow)
         {
            return false;
         }
         for(_loc7_ in g_allCampMap.content)
         {
            _loc6_ = int(_loc7_);
            if(_loc6_ != _loc2_ && _loc6_ != 0)
            {
               _loc5_ = g_allCampMap.getValue(_loc7_);
               if(_loc5_.size() > 0)
               {
                  for each(_loc4_ in _loc5_.content)
                  {
                     if(_loc4_ is MonsterData)
                     {
                        _loc1_ = DataMonsterControl.getInstance().getMonInfo(_loc4_.classID);
                        if(_loc1_.bossType == 3)
                        {
                           continue;
                        }
                     }
                     return false;
                  }
               }
            }
         }
         return true;
      }
      
      public static function allBossBeKilled() : Boolean
      {
         var _loc5_:HashMap = null;
         var _loc7_:String = null;
         var _loc6_:int = 0;
         var _loc1_:MonsterInfo = null;
         var _loc4_:IroleData = null;
         var _loc2_:int = int(GameData.me.social);
         var _loc3_:int = 0;
         g_arrEnemyRole.length = 0;
         for(_loc7_ in g_allCampMap.content)
         {
            _loc6_ = int(_loc7_);
            if(_loc6_ != _loc2_ && _loc6_ != 0)
            {
               _loc5_ = g_allCampMap.getValue(_loc7_);
               if(_loc5_.size() > 0)
               {
                  for each(_loc4_ in _loc5_.content)
                  {
                     if(_loc4_ is MonsterData)
                     {
                        _loc1_ = DataMonsterControl.getInstance().getMonInfo(_loc4_.classID);
                        if(_loc1_.bossType == 1)
                        {
                           return false;
                        }
                     }
                  }
               }
            }
         }
         return true;
      }
      
      public static function clear() : void
      {
         var _loc1_:HashMap = null;
         for each(_loc1_ in g_allCampMap.content)
         {
            _loc1_.clear();
         }
      }
   }
}

