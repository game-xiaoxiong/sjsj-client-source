package ui.options.pk
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterPKBlacklist implements IFilter
   {
      
      public function FilterPKBlacklist()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[15]);
         return _loc3_;
      }
   }
}

