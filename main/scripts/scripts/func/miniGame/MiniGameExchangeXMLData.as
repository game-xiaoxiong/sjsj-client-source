package func.miniGame
{
   import cfg.Global;
   
   public class MiniGameExchangeXMLData
   {
      
      private static var g_instance:MiniGameExchangeXMLData;
      
      private var m_exchangeObj:Object;
      
      private var m_exchangeArr:Array;
      
      private var m_itemCount:int;
      
      public function MiniGameExchangeXMLData()
      {
         super();
         if(g_instance)
         {
            throw "单例";
         }
         initData();
      }
      
      public static function getInstance() : MiniGameExchangeXMLData
      {
         if(!g_instance)
         {
            g_instance = new MiniGameExchangeXMLData();
         }
         return g_instance;
      }
      
      public function get ItemCount() : int
      {
         return m_itemCount;
      }
      
      private function initData() : void
      {
         var _loc2_:Object = null;
         var _loc1_:OneExchangeAttribute = null;
         m_exchangeObj = Global.g_ResourcesManager.getResXMLObject("miniGameExchange");
         if(!m_exchangeObj)
         {
            throw new Error("miniGameExchange 配置不存在");
         }
         m_exchangeArr = [];
         for each(_loc2_ in m_exchangeObj)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = new OneExchangeAttribute(_loc2_);
               m_exchangeArr[_loc1_.index] = _loc1_;
            }
         }
         m_itemCount = m_exchangeArr.length - 1;
      }
      
      public function getExchangeAttributeDataById(param1:int) : OneExchangeAttribute
      {
         var _loc3_:Object = null;
         var _loc2_:OneExchangeAttribute = null;
         if(!m_exchangeArr[param1])
         {
            _loc3_ = m_exchangeArr[param1];
            if(_loc3_)
            {
               _loc2_ = new OneExchangeAttribute(_loc3_);
               m_exchangeArr[param1] = _loc2_;
            }
         }
         return m_exchangeArr[param1];
      }
   }
}

