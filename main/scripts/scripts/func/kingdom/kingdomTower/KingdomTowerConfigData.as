package func.kingdom.kingdomTower
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class KingdomTowerConfigData
   {
      
      private static var g_instance:KingdomTowerConfigData;
      
      private const XML_NAME:String = "propUnifyWorldEvent";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function KingdomTowerConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:KingdomTowerConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propUnifyWorldEvent");
         if(!_loc1_)
         {
            throw Error("propUnifyWorldEvent 配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new KingdomTowerConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : KingdomTowerConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomTowerConfigData();
         return g_instance;
      }
      
      public function getTodayEvent() : KingdomTowerConfigDataItem
      {
         var _loc2_:int = 0;
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         _loc2_ = 1;
         while(_loc2_ <= m_length)
         {
            if(_loc1_ <= getItem(_loc2_).todayEndTime)
            {
               return getItem(_loc2_);
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getItem(param1:int) : KingdomTowerConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as KingdomTowerConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
      
      public function getMaxArrow(param1:int) : int
      {
         return param1 * 100;
      }
   }
}

