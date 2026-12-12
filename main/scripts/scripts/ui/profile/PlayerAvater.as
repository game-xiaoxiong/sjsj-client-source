package ui.profile
{
   import control.data.DataMonsterControl;
   import control.data.DataSoulAvatarControl;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.map.MonsterInfo;
   
   public class PlayerAvater
   {
      
      public function PlayerAvater()
      {
         super();
      }
      
      public static function getAvater(param1:IroleData) : String
      {
         var _loc2_:String = null;
         if(!param1)
         {
            return null;
         }
         if(!(param1 is PlayerData))
         {
            return null;
         }
         if(param1.sex == 1)
         {
            _loc2_ = "SJ_Avatar_Rolemale";
         }
         else if(param1.sex == 0)
         {
            _loc2_ = "SJ_Avatar_RoleFemale";
         }
         return _loc2_;
      }
      
      public static function getSmallAvater(param1:IroleData) : String
      {
         var _loc3_:String = null;
         var _loc5_:MonsterData = null;
         var _loc4_:PlayerData = null;
         var _loc2_:MonsterInfo = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         if(!param1)
         {
            return null;
         }
         if(param1 is PlayerData)
         {
            _loc4_ = param1 as PlayerData;
            _loc7_ = int(_loc4_.avatarResId);
            _loc3_ = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc7_);
         }
         else if(param1 is MonsterData)
         {
            _loc5_ = param1 as MonsterData;
            _loc2_ = DataMonsterControl.getInstance().getMonInfo(_loc5_.classID);
            if(_loc2_ == null)
            {
               _loc3_ = "SJ_Common_ProxyIcon";
            }
            else
            {
               _loc6_ = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc2_.avatarResource);
               if(_loc6_ != "")
               {
                  _loc3_ = _loc6_;
               }
               else
               {
                  _loc3_ = "SJ_Common_ProxyIcon";
               }
            }
         }
         return _loc3_;
      }
   }
}

