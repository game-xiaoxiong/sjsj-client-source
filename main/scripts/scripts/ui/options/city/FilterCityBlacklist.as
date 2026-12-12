package ui.options.city
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterCityBlacklist implements IFilter
   {
      
      public function FilterCityBlacklist()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[1]);
         _loc3_.push(param1[16]);
         _loc3_.push(param1[12]);
         _loc3_.push(param1[15]);
         return _loc3_;
      }
   }
}

