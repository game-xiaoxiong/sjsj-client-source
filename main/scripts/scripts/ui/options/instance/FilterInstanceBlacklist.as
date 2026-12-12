package ui.options.instance
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterInstanceBlacklist implements IFilter
   {
      
      public function FilterInstanceBlacklist()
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

