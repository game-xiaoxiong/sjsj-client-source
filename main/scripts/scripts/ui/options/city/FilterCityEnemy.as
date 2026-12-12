package ui.options.city
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterCityEnemy implements IFilter
   {
      
      public function FilterCityEnemy()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[1]);
         return _loc3_;
      }
   }
}

