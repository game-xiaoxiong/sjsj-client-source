package ui.options.instance
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterInstanceMemberNormal implements IFilter
   {
      
      public function FilterInstanceMemberNormal()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[1]);
         if(!GameData.g_friendList.containsKey(param2.name))
         {
            _loc3_.push(param1[12]);
         }
         _loc3_.push(param1[16]);
         return _loc3_;
      }
   }
}

