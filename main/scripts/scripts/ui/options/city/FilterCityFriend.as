package ui.options.city
{
   import data.GameData;
   import data.IroleData;
   import data.friendData.FriendRoleData;
   import flash.utils.Dictionary;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampFuncCfg;
   import ui.masterApprentice.MasterApprenticeControl;
   import ui.options.IFilter;
   
   public class FilterCityFriend implements IFilter
   {
      
      public function FilterCityFriend()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Array = [];
         _loc3_.push(param1[1]);
         _loc3_.push(param1[16]);
         _loc3_.push(param1[8]);
         _loc3_.push(param1[27]);
         _loc3_.push(param1[28]);
         _loc3_.push(param1[34]);
         var _loc4_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         if(GodCampFuncCfg.checkHaveRight(_loc4_.myMemberData.memberType - 1,2) && GodCampControl.getInstance().checkMemberFull() == false)
         {
            _loc3_.push(param1[103]);
         }
         if(MasterApprenticeControl.getInstance().canDoApprentice())
         {
            _loc3_.push(param1[30]);
         }
         if(MasterApprenticeControl.getInstance().canDoMaster())
         {
            _loc3_.push(param1[31]);
         }
         if(MasterApprenticeControl.getInstance().canRemoveMasterApprentice(param2.id))
         {
            _loc3_.push(param1[32]);
         }
         if(MasterApprenticeControl.getInstance().canForceRemoveMasterApprentice(param2.id))
         {
            _loc3_.push(param1[33]);
         }
         var _loc6_:FriendRoleData = GameData.g_friendList.getValue(param2.name);
         if(_loc6_)
         {
            switch((_loc5_ = int(_loc6_.relation)) - 3)
            {
               case 0:
               case 1:
               case 2:
                  _loc3_.push(param1[39]);
                  break;
               default:
                  if(_loc6_.intimacy >= 100)
                  {
                     _loc3_.push(param1[35]);
                  }
                  if(_loc6_.masterOrApprentice == 0 || _loc6_.masterOrApprentice >= 1 && _loc6_.masterOrApprentice <= 2 && _loc6_.isNotGraduation != 1)
                  {
                     _loc3_.push(param1[13]);
                  }
            }
         }
         _loc3_.push(param1[40]);
         _loc3_.push(param1[18]);
         return _loc3_;
      }
   }
}

