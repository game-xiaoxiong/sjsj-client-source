package func.kingdom.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class KingdomWallConfigData
   {
      
      private static var g_instance:KingdomWallConfigData;
      
      private const XML_NAME:String = "propUnifyWall";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function KingdomWallConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:KingdomWallConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propUnifyWall");
         if(!_loc1_)
         {
            throw Error("城墙防御配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new KingdomWallConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : KingdomWallConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomWallConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : KingdomWallConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as KingdomWallConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

