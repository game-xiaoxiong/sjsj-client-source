package control.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class DataEquipmentControl extends DataPropControl
   {
      
      private static var g_instance:DataEquipmentControl;
      
      public function DataEquipmentControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("error!!");
         }
         init();
      }
      
      public static function getInstance() : DataEquipmentControl
      {
         if(!g_instance)
         {
            g_instance = new DataEquipmentControl();
         }
         return g_instance;
      }
      
      public function getPropByItemId(param1:int) : PropBaseData
      {
         var _loc2_:String = null;
         var _loc3_:PropBaseData = null;
         for each(_loc2_ in m_dic)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc2_);
            if(Boolean(_loc3_) && _loc3_.itemId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

