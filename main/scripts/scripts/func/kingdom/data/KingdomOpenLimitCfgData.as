package func.kingdom.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class KingdomOpenLimitCfgData
   {
      
      private static var g_instance:KingdomOpenLimitCfgData;
      
      private const XML_NAME:String = "propUnifyBuildingOpen";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function KingdomOpenLimitCfgData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:KingdomOpenLimitCfgDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propUnifyBuildingOpen");
         if(!_loc1_)
         {
            throw Error("城池建筑开放配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new KingdomOpenLimitCfgDataItem(_loc2_);
               m_dic[_loc3_.buildingId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : KingdomOpenLimitCfgData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomOpenLimitCfgData();
         return g_instance;
      }
      
      public function getItem(param1:int) : KingdomOpenLimitCfgDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as KingdomOpenLimitCfgDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

