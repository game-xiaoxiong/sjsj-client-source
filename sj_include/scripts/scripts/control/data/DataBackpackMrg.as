package control.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   
   public class DataBackpackMrg
   {
      
      public static var m_backpackMap:Dictionary;
      
      public function DataBackpackMrg()
      {
         super();
      }
      
      public static function getAllItem() : Dictionary
      {
         return m_backpackMap;
      }
      
      public static function getCountByTypeAndSubType(param1:int, param2:int) : int
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         for each(_loc5_ in m_backpackMap)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc5_);
            if(_loc3_.type == param1 && _loc3_.itemId == param2)
            {
               _loc4_ += _loc3_.curHeapNum;
            }
         }
         return _loc4_;
      }
      
      public static function getItemNum(param1:int) : int
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         for each(_loc5_ in m_backpackMap)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc5_);
            if(Boolean(_loc2_) && _loc2_.itemId == param1)
            {
               _loc4_ += _loc2_.curHeapNum;
            }
         }
         return _loc4_;
      }
   }
}

