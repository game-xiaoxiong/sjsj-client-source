package func.weddingSnow.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class WeddingExchangeConfigData
   {
      
      private static var g_instance:WeddingExchangeConfigData;
      
      private const XML_NAME:String = "propMoonCakeExchange";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_showDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function WeddingExchangeConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:WeddingExchangeConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propMoonCakeExchange");
         if(!_loc1_)
         {
            throw Error("兑换配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new WeddingExchangeConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : WeddingExchangeConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WeddingExchangeConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : WeddingExchangeConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as WeddingExchangeConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

