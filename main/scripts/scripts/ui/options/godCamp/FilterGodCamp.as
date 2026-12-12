package ui.options.godCamp
{
   import data.GameData;
   import data.IroleData;
   import flash.utils.Dictionary;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampFuncCfg;
   import ui.options.IFilter;
   
   public class FilterGodCamp implements IFilter
   {
      
      public function FilterGodCamp()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[1]);
         _loc3_.push(param1[16]);
         if(!GameData.g_friendList.containsKey(param2.name))
         {
            _loc3_.push(param1[12]);
         }
         _loc3_.push(param1[27]);
         _loc3_.push(param1[28]);
         var _loc4_:int = GodCampControl.getInstance().godCampFuncData.myMemberData.memberType;
         if(GodCampFuncCfg.checkHaveRight(_loc4_ - 1,6,param2.id))
         {
            _loc3_.push(param1[101]);
         }
         if(GodCampFuncCfg.checkHaveRight(_loc4_ - 1,12,param2.id))
         {
            _loc3_.push(param1[102]);
         }
         return _loc3_;
      }
   }
}

