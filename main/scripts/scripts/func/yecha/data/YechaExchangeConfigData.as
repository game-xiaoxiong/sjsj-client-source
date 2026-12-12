package func.yecha.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class YechaExchangeConfigData
   {
      
      private static var g_instance:YechaExchangeConfigData;
      
      private const XML_NAME:String = "propYechaExchange";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      private var m_showDic:Dictionary = new Dictionary();
      
      public function YechaExchangeConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:YechaExchangeConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propYechaExchange");
         if(!_loc1_)
         {
            throw Error("夜叉兑换配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new YechaExchangeConfigDataItem(_loc2_);
               m_dic[_loc3_.exchangeId] = _loc3_;
               m_showDic[_loc3_.showIndex] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : YechaExchangeConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new YechaExchangeConfigData();
         return g_instance;
      }
      
      public function getShowItem(param1:int) : YechaExchangeConfigDataItem
      {
         return m_showDic[param1];
      }
      
      public function getItem(param1:int) : YechaExchangeConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as YechaExchangeConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

