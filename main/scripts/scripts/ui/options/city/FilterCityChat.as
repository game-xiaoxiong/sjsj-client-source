package ui.options.city
{
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.IroleData;
   import flash.utils.Dictionary;
   import ui.options.IFilter;
   
   public class FilterCityChat implements IFilter
   {
      
      public function FilterCityChat()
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
         _loc3_.push(param1[8]);
         _loc3_.push(param1[27]);
         _loc3_.push(param1[28]);
         _loc3_.push(param1[29]);
         _loc3_.push(param1[34]);
         _loc3_.push(param1[30]);
         _loc3_.push(param1[31]);
         if(ChatMessageControl.getInstance().checkFilterChatMessage(param2.id))
         {
            _loc3_.push(param1[42]);
         }
         else
         {
            _loc3_.push(param1[41]);
         }
         if(!GameData.g_blackList.containsKey(param2.name))
         {
            _loc3_.push(param1[18]);
         }
         return _loc3_;
      }
   }
}

