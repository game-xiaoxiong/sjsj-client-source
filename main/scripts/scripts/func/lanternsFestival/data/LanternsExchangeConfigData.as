package func.lanternsFestival.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import ui.commonComponent.CommonExchangeItemData;
   
   public class LanternsExchangeConfigData
   {
      
      private static var instance:LanternsExchangeConfigData;
      
      private const XML_NAME:String = "propLanternsExchange";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function LanternsExchangeConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:LanternsExchangeConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propLanternsExchange");
         if(!_loc1_)
         {
            throw Error("灯谜兑换配置表不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new LanternsExchangeConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : LanternsExchangeConfigData
      {
         if(instance == null)
         {
            instance = new LanternsExchangeConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getItem(param1:int) : CommonExchangeItemData
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1].exchangeItemData as CommonExchangeItemData;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
      
      public function getDic() : Dictionary
      {
         return m_dic;
      }
   }
}

