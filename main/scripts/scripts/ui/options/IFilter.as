package ui.options
{
   import data.IroleData;
   import flash.utils.Dictionary;
   
   public interface IFilter
   {
      
      function getFilterItems(param1:Dictionary, param2:IroleData) : Array;
   }
}

