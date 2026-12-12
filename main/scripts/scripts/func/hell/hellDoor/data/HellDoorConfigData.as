package func.hell.hellDoor.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class HellDoorConfigData
   {
      
      private static var g_instance:HellDoorConfigData;
      
      private const XML_NAME:String = "propHellDoor";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function HellDoorConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:HellDoorConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propHellDoor");
         if(!_loc1_)
         {
            throw Error("地狱之门配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new HellDoorConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : HellDoorConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new HellDoorConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : HellDoorConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as HellDoorConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

