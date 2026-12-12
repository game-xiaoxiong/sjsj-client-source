package control.player.me
{
   import control.player.RolePlayerControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.IDisplayData;
   import data.IroleData;
   import data.passData.PassData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import render.role.Player;
   
   public class SkillReleaseUtil
   {
      
      public function SkillReleaseUtil()
      {
         super();
      }
      
      public static function checkGroupSoulExtraSkill(param1:int, param2:Array, param3:PassData) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc6_:IDisplayData = null;
         var _loc7_:Player = null;
         var _loc5_:Dictionary = HitTestCampManage.getCompanionMap(1).content;
         for each(_loc6_ in _loc5_)
         {
            if(!_loc6_.isDead)
            {
               if(_loc6_ is IroleData)
               {
                  if(_loc6_.id > 0 && _loc6_.id != GameData.me.id)
                  {
                     _loc7_ = RolePlayerControl.getInstance().getPlayer(_loc6_.id) as Player;
                     if(param3.checkInArray(_loc7_.data.soulID,param2))
                     {
                        _loc4_ = checkPassSkillDis(_loc6_,param3.passSkillEvent[3][0]);
                        if(_loc4_)
                        {
                           break;
                        }
                     }
                  }
               }
            }
         }
         return _loc4_;
      }
      
      public static function checkTeamerDistance(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc5_:IDisplayData = null;
         var _loc6_:Player = null;
         var _loc4_:Dictionary = HitTestCampManage.getCompanionMap(1).content;
         var _loc3_:int = 0;
         for each(_loc5_ in _loc4_)
         {
            if(!_loc5_.isDead)
            {
               if(_loc5_ is IroleData)
               {
                  if(_loc5_.id > 0 && _loc5_.id != GameData.me.id)
                  {
                     _loc6_ = RolePlayerControl.getInstance().getPlayer(_loc5_.id) as Player;
                     _loc2_ = checkPassSkillDis(_loc5_,param1);
                     if(_loc2_)
                     {
                        _loc3_++;
                     }
                  }
               }
            }
         }
         return _loc3_ == 2;
      }
      
      public static function checkPassSkillDis(param1:IDisplayData, param2:int) : Boolean
      {
         var _loc3_:Point = new Point(GameData.me.x,GameData.me.y);
         var _loc4_:Point = new Point(param1.x,param1.y);
         var _loc6_:int = int(GameData.me.x);
         var _loc7_:int = int(GameData.me.y);
         var _loc5_:int = Point.distance(_loc3_,_loc4_);
         return Point.distance(_loc3_,_loc4_) <= param2;
      }
      
      public static function checkGroupSoulDis(param1:Array, param2:PassData) : Boolean
      {
         var _loc8_:IDisplayData = null;
         var _loc7_:IDisplayData = null;
         var _loc9_:Player = null;
         var _loc6_:Player = null;
         var _loc3_:Boolean = false;
         var _loc5_:Dictionary = HitTestCampManage.getCompanionMap(1).content;
         var _loc4_:int = 0;
         for each(_loc8_ in _loc5_)
         {
            if(!_loc8_.isDead)
            {
               if(_loc8_ is IroleData)
               {
                  if(_loc8_.id > 0)
                  {
                     _loc9_ = RolePlayerControl.getInstance().getPlayer(_loc8_.id) as Player;
                     if(param2.checkInArray(_loc9_.data.soulID,param1))
                     {
                        for each(_loc7_ in _loc5_)
                        {
                           if(_loc7_.id > 0 && _loc7_.id != _loc8_.id)
                           {
                              _loc6_ = RolePlayerControl.getInstance().getPlayer(_loc7_.id) as Player;
                              if(param2.checkInArray(_loc6_.data.soulID,param1))
                              {
                                 _loc3_ = checkDisplayDataDis(_loc8_,_loc7_,param2.passSkillEvent[3][0]);
                                 if(!_loc3_)
                                 {
                                    return false;
                                 }
                              }
                           }
                        }
                     }
                     _loc4_++;
                  }
               }
            }
         }
         return _loc4_ == param1.length;
      }
      
      public static function checkDisplayDataDis(param1:IDisplayData, param2:IDisplayData, param3:int) : Boolean
      {
         var _loc4_:Point = new Point(param1.x,param1.y);
         var _loc5_:Point = new Point(param2.x,param2.y);
         var _loc6_:int = Point.distance(_loc4_,_loc5_);
         return Point.distance(_loc4_,_loc5_) <= param3;
      }
      
      public static function checkExitNewYearAct() : Boolean
      {
         var _loc2_:IDisplayData = null;
         var _loc3_:Player = null;
         var _loc1_:Dictionary = HitTestCampManage.getCompanionMap(1).content;
         for each(_loc2_ in _loc1_)
         {
            if(!_loc2_.isDead)
            {
               if(_loc2_ is IroleData)
               {
                  if(_loc2_.id > 0 && _loc2_.id != GameData.me.id)
                  {
                     _loc3_ = RolePlayerControl.getInstance().getPlayer(_loc2_.id) as Player;
                     if(_loc3_.data.actID == 60)
                     {
                        if(checkPassSkillDis(_loc2_,200) && checkSoulInArray(_loc3_.data.soulID))
                        {
                           return true;
                        }
                     }
                  }
               }
            }
         }
         return false;
      }
      
      public static function checkSoulInArray(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [10029,10050,10184];
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc4_ = int(_loc3_[_loc2_]);
            if(param1 == _loc4_)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
   }
}

