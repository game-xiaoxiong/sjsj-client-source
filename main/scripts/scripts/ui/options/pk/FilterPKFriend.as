package ui.options.pk
{
   import data.*;
   import flash.utils.*;
   import ui.options.*;
   
   public class FilterPKFriend implements IFilter
   {
      
      public function FilterPKFriend()
      {
         super();
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push(param1[16]);
         _loc3_.push(param1[13]);
         _loc3_.push(param1[8]);
         return _loc3_;
      }
   }
}

