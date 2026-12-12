package func.hell.hellMap.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class HellMapLevelConfigData
   {
      
      private static var g_instance:HellMapLevelConfigData;
      
      private const XML_NAME:String = "propHellMapReputation";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function HellMapLevelConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:HellMapLevelConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propHellMapReputation");
         if(!_loc1_)
         {
            throw Error("冥界功勋配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new HellMapLevelConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : HellMapLevelConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new HellMapLevelConfigData();
         return g_instance;
      }
      
      public function getTitleByReputation(param1:int) : String
      {
         for each(var _loc2_:HellMapLevelConfigDataItem in m_dic)
         {
            if(param1 >= _loc2_.reputationStart && param1 < _loc2_.reputationEnd)
            {
               return _loc2_.titleName;
            }
         }
         return "";
      }
      
      public function getItemByReputation(param1:int) : HellMapLevelConfigDataItem
      {
         for each(var _loc2_:HellMapLevelConfigDataItem in m_dic)
         {
            if(param1 >= _loc2_.reputationStart && param1 < _loc2_.reputationEnd)
            {
               return _loc2_;
            }
         }
         return getItem(HellMapLevelConfigData.getInstance().m_length);
      }
      
      public function getItem(param1:int) : HellMapLevelConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as HellMapLevelConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

