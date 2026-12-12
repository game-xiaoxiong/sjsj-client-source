package ui.options.pk
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterPKOther implements IFilter
   {
      
      public function FilterPKOther()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[1]);
         if(!GameData.g_friendList.containsKey(param2.name) && !GameData.g_blackList.containsKey(param2.name))
         {
            _loc3_.push(param1[12]);
         }
         return _loc3_;
      }
   }
}

