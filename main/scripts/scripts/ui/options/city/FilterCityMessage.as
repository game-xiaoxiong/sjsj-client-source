package ui.options.city
{
   import data.IroleData;
   import flash.utils.Dictionary;
   import ui.options.IFilter;
   
   public class FilterCityMessage implements IFilter
   {
      
      public function FilterCityMessage()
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

