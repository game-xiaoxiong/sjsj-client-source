package func.catchAGhost.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class ExchangeConfigData
   {
      
      private static var g_instance:ExchangeConfigData;
      
      private const XML_NAME:String = "propCatchGhostExchange";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_areaDic:Dictionary = new Dictionary();
      
      private var m_typeDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function ExchangeConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:ExchangeConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propCatchGhostExchange");
         if(!_loc1_)
         {
            throw Error("捉鬼兑换配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new ExchangeConfigDataItem(_loc2_);
               pushDataItem(_loc3_);
               m_dic[_loc3_.exchangeId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : ExchangeConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new ExchangeConfigData();
         return g_instance;
      }
      
      public function pushDataItem(param1:ExchangeConfigDataItem) : void
      {
         var _loc2_:Array = null;
         _loc2_ = null;
         if(m_areaDic[param1.area] == null)
         {
            _loc2_ = [];
            _loc2_.push(param1);
            m_areaDic[param1.area] = _loc2_;
         }
         else
         {
            (m_areaDic[param1.area] as Array).push(param1);
         }
         if(m_typeDic[param1.type] == null)
         {
            _loc2_ = [];
            _loc2_.push(param1);
            m_typeDic[param1.type] = _loc2_;
         }
         else
         {
            (m_typeDic[param1.type] as Array).push(param1);
         }
      }
      
      public function getAreaArr(param1:int) : Array
      {
         return m_areaDic[param1] as Array;
      }
      
      public function getTypeArr(param1:int) : Array
      {
         return m_typeDic[param1] as Array;
      }
      
      public function getItem(param1:int) : ExchangeConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as ExchangeConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

